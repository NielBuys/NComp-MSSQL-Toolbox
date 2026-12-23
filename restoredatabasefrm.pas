unit RestoreDatabaseFrm;

{$mode ObjFPC}{$H+}

{ Restores a database from a backup: a SQL Server backup file (.bak), which the server reads itself
  with RESTORE DATABASE, or a MySQL dump (.sql), whose statements this app reads and runs.

  The form has a connection of its own: RESTORE cannot run inside a transaction, which SQLdb always
  starts on the shared connections, and a restore must not run from within the database it
  replaces. }

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, ComCtrls,
  ExtCtrls, Grids, DB, sqldb, mssqlconn, dblib, mysql80conn, mysql80dyn,
  SQLDumpUnit;

type

  { Runs the restore, so the window keeps painting and can show progress. }

  TRestoreThread = class(TThread)
  private
    FRestoreError: String;
    FAfterError: String;
  public
    constructor Create;
    property RestoreError: String read FRestoreError;
    property AfterError: String read FAfterError;
  end;

  { TMSSQLRestoreThread }

  TMSSQLRestoreThread = class(TRestoreThread)
  private
    FConnection: TMSSQLConnection;
    FRestoreSQL: String;
    FAfterSQL: String;
  protected
    procedure Execute; override;
  public
    constructor Create(AConnection: TMSSQLConnection; const ARestoreSQL, AAfterSQL: String);
  end;

  { TMySQLRestoreThread }

  TMySQLRestoreThread = class(TRestoreThread)
  private
    FConnection: TMySQL80Connection;
    FFileName: String;
    FTarget: String;
    FReplace: Boolean;
    procedure RunStatement(const AStatement: RawByteString);
    procedure PrepareTarget;
    procedure RunDump;
  protected
    procedure Execute; override;
  public
    constructor Create(AConnection: TMySQL80Connection; const AFileName, ATarget: String;
      AReplace: Boolean);
  end;

  { TRestoreDatabaseForm }

  TRestoreDatabaseForm = class(TForm)
    BackupFileEdt: TEdit;
    BackupFileHintLbl: TLabel;
    BackupFileLbl: TLabel;
    BackupSetCombo: TComboBox;
    BackupSetLbl: TLabel;
    BrowseBtn: TButton;
    CloseBtn: TButton;
    CloseConnectionsCheck: TCheckBox;
    FilesGrid: TStringGrid;
    FilesLbl: TLabel;
    LogMemo: TMemo;
    OpenDialog1: TOpenDialog;
    OverwriteCheck: TCheckBox;
    ProgressBar1: TProgressBar;
    ProgressTimer: TTimer;
    ReadBackupBtn: TButton;
    RestoreBtn: TButton;
    TargetCombo: TComboBox;
    TargetLbl: TLabel;
    procedure BackupFileEdtChange(Sender: TObject);
    procedure BackupSetComboSelect(Sender: TObject);
    procedure BrowseBtnClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ProgressTimerTimer(Sender: TObject);
    procedure ReadBackupBtnClick(Sender: TObject);
    procedure RestoreBtnClick(Sender: TObject);
    procedure TargetComboEditingDone(Sender: TObject);
  private
    FConnection: TSQLConnection;
    FTransaction: TSQLTransaction;
    FIsMySQL: Boolean;
    FDumpCutOff: Boolean;       { the dump's closing line is missing }
    FThread: TRestoreThread;
    FRestoreStarted: Boolean;
    FSetNames: TStringList;     { database name per backup set; Objects = position in the file }
    FLoadedFile: String;        { the file FSetNames was read from }
    FPathsTarget: String;       { the database name the paths in FilesGrid were made for }
    FTargetName: String;        { the database being restored }
    function OpenQuery(const ASQL: String): TSQLQuery;
    function ScalarString(const ASQL: String): String;
    function DatabaseExists(const AName: String): Boolean;
    function DefaultFolder(const AProperty: String; AFileID: Integer): String;
    procedure ClearBackupInfo;
    procedure LoadDatabaseNames;
    procedure LoadBackupSets;
    procedure LoadDump;
    procedure ShowMySQLLayout;
    function QuoteText(const AText: String): String;
    function DatabaseCondition(const AName: String): String;
    function IsSystemDatabase(const AName: String): Boolean;
    function MSSQLRestoreThread(const ATarget: String; AExists: Boolean): TRestoreThread;
    procedure LoadBackupFiles;
    procedure SuggestPaths;
    procedure SetBusy(ABusy: Boolean);
    procedure RestoreFinished(Sender: TObject);
  public
    destructor Destroy; override;
    procedure ConnectLike(ASource: TSQLConnection);
    function IsDatabaseOnline(const AName: String): Boolean;
    { True once a restore ran: the shared connections were closed for it. }
    property RestoreStarted: Boolean read FRestoreStarted;
  end;

function QuoteSQLName(const AName: String): String;
function QuoteSQLText(const AText: String): String;
function QuoteMySQLName(const AName: String): String;
function QuoteMySQLText(const AText: String): String;

var
  RestoreDatabaseForm: TRestoreDatabaseForm;

implementation
  uses DBUnit;

{$R *.lfm}

const
  COL_LOGICAL = 0;
  COL_TYPE = 1;
  COL_PATH = 2;

  MSG_PERCENT_PROCESSED = 3211;
  MSG_DATABASE_CHANGED = 5701;
  MSG_LANGUAGE_CHANGED = 5703;

var
  { Filled by RestoreMsgHandler on the restore thread. The text is only read after it ended. }
  RestorePercent: LongInt;
  RestoreMessages: String;
  PreviousMsgHandler: DBMSGHANDLE_PROC;

function QuoteSQLName(const AName: String): String;
begin
  Result := '[' + StringReplace(AName, ']', ']]', [rfReplaceAll]) + ']';
end;

function QuoteSQLText(const AText: String): String;
begin
  Result := 'N''' + StringReplace(AText, '''', '''''', [rfReplaceAll]) + '''';
end;

function QuoteMySQLName(const AName: String): String;
begin
  Result := '`' + StringReplace(AName, '`', '``', [rfReplaceAll]) + '`';
end;

function QuoteMySQLText(const AText: String): String;
begin
  Result := '''' + StringReplace(StringReplace(AText, '\', '\\', [rfReplaceAll]),
    '''', '''''', [rfReplaceAll]) + '''';
end;

{ The first whole number in a message; its place depends on the server's language. }
function FirstNumber(const AText: String): Integer;
var
  i: Integer;
  Digits: String;
begin
  Digits := '';
  for i := 1 to Length(AText) do
    if AText[i] in ['0'..'9'] then
      Digits := Digits + AText[i]
    else if Digits <> '' then
      Break;
  Result := StrToIntDef(Digits, 0);
end;

{ SQL Server reports restore progress as messages, which SQLdb does not pass on. This handler sits
  in front of SQLdb's own while a restore runs. }
function RestoreMsgHandler(dbproc: PDBPROCESS; msgno: DBINT; msgstate, severity: INT;
  msgtext, srvname, procname: PAnsiChar; line: DBUSMALLINT): INT; cdecl;
begin
  if msgno = MSG_PERCENT_PROCESSED then
    InterlockedExchange(RestorePercent, FirstNumber(msgtext))
  else if (msgno <> MSG_DATABASE_CHANGED) and (msgno <> MSG_LANGUAGE_CHANGED) then
    RestoreMessages := RestoreMessages + msgtext + LineEnding;
  if Assigned(PreviousMsgHandler) then
    Result := PreviousMsgHandler(dbproc, msgno, msgstate, severity, msgtext, srvname, procname, line)
  else
    Result := 0;
end;

{ TRestoreThread }

constructor TRestoreThread.Create;
begin
  inherited Create(True);
  FreeOnTerminate := True;
end;

{ TMSSQLRestoreThread }

constructor TMSSQLRestoreThread.Create(AConnection: TMSSQLConnection;
  const ARestoreSQL, AAfterSQL: String);
begin
  inherited Create;
  FConnection := AConnection;
  FRestoreSQL := ARestoreSQL;
  FAfterSQL := AAfterSQL;
end;

procedure TMSSQLRestoreThread.Execute;
begin
  PreviousMsgHandler := dbmsghandle(@RestoreMsgHandler);
  try
    try
      FConnection.ExecuteDirect(FRestoreSQL);
    except
      on E: Exception do
        FRestoreError := E.Message;
    end;
    { Also after a failure: the old database may still be there, in single-user mode. }
    if FAfterSQL <> '' then
    try
      FConnection.ExecuteDirect(FAfterSQL);
    except
      on E: Exception do
        FAfterError := E.Message;
    end;
  finally
    dbmsghandle(PreviousMsgHandler);
  end;
end;

{ TMySQLRestoreThread }

constructor TMySQLRestoreThread.Create(AConnection: TMySQL80Connection;
  const AFileName, ATarget: String; AReplace: Boolean);
begin
  inherited Create;
  FConnection := AConnection;
  FFileName := AFileName;
  FTarget := ATarget;
  FReplace := AReplace;
end;

{ Goes to the client library directly: a dump can hold binary data, which SQLdb would cut off at
  the first zero byte. }
procedure TMySQLRestoreThread.RunStatement(const AStatement: RawByteString);
var
  MySQL: PMYSQL;
  Status: Integer;
begin
  MySQL := PMYSQL(FConnection.Handle);
  if mysql_real_query(MySQL, PAnsiChar(AStatement), Length(AStatement)) <> 0 then
    raise Exception.Create(StrPas(mysql_error(MySQL)));
  { Results are of no use here, but must be read before the next statement can run. }
  repeat
    mysql_free_result(mysql_store_result(MySQL));
    if mysql_errno(MySQL) <> 0 then
      raise Exception.Create(StrPas(mysql_error(MySQL)));
    Status := mysql_next_result(MySQL);
    if Status > 0 then
      raise Exception.Create(StrPas(mysql_error(MySQL)));
  until Status <> 0;
end;

{ Makes an empty database to restore to. }
procedure TMySQLRestoreThread.PrepareTarget;
var
  Options: String;
  Q: TSQLQuery;
begin
  Options := '';
  if FReplace then
  begin
    Q := TSQLQuery.Create(nil);
    try
      Q.DataBase := FConnection;
      Q.Transaction := FConnection.Transaction;
      Q.ParamCheck := False;
      Q.SQL.Text := 'SELECT @@character_set_database, @@collation_database';
      RunStatement('USE ' + QuoteMySQLName(FTarget));
      Q.Open;
      Options := ' CHARACTER SET ' + Q.Fields[0].AsString + ' COLLATE ' + Q.Fields[1].AsString;
    finally
      Q.Free;
    end;
    { Do not wait for hours (the default) if someone is using a table. }
    RunStatement('SET SESSION lock_wait_timeout = 30');
    RunStatement('DROP DATABASE ' + QuoteMySQLName(FTarget));
  end;
  RunStatement('CREATE DATABASE ' + QuoteMySQLName(FTarget) + Options);
  RunStatement('USE ' + QuoteMySQLName(FTarget));
end;

procedure TMySQLRestoreThread.RunDump;
var
  Reader: TSQLDumpReader;
  Statement: RawByteString;
  Name: String;
  Count: Int64;
begin
  Count := 0;
  Reader := TSQLDumpReader.Create(FFileName);
  try
    while Reader.Next(Statement) do
    begin
      { Everything goes into the chosen database, whatever the dump calls it. }
      case DumpStatementKind(Statement, Name) of
        dsUseDatabase, dsCreateDatabase, dsDropDatabase:
          Continue;
        dsAlterDatabase:
          Statement := RetargetAlterDatabase(Statement, QuoteMySQLName(FTarget));
      end;
      try
        RunStatement(Statement);
      except
        on E: Exception do
          raise Exception.CreateFmt('Line %d of the file: %s' + LineEnding + 'Statement: %s',
            [Reader.StatementLine, E.Message, Copy(Statement, 1, 200)]);
      end;
      Inc(Count);
      if Reader.Size > 0 then
        InterlockedExchange(RestorePercent, Reader.Position * 100 div Reader.Size);
    end;
    { A dump made with --no-autocommit can leave work open. }
    RunStatement('COMMIT');
    RestoreMessages := Format('%d statements run.', [Count]);
  finally
    Reader.Free;
  end;
end;

procedure TMySQLRestoreThread.Execute;
begin
  try
    { The client library wants a connection to be opened on the thread that uses it. }
    FConnection.Close(True);
    FConnection.Open;
    PrepareTarget;
    RunDump;
  except
    on E: Exception do
      FRestoreError := E.Message;
  end;
  { Drops the settings the dump made for its session. }
  try
    FConnection.Close(True);
  except
    { The connection is opened again when it is needed. }
  end;
end;

{ TRestoreDatabaseForm }

procedure TRestoreDatabaseForm.FormCreate(Sender: TObject);
begin
  FSetNames := TStringList.Create;
  FTransaction := TSQLTransaction.Create(Self);
  ClearBackupInfo;
end;

{ Not sooner: until now the window can still be resized to suit the screen. }
procedure TRestoreDatabaseForm.FormShow(Sender: TObject);
begin
  if FIsMySQL and BackupSetCombo.Visible then
    ShowMySQLLayout;
end;

destructor TRestoreDatabaseForm.Destroy;
begin
  { Forced, so that a connection the server has dropped does not stop the window closing. }
  if Assigned(FConnection) then
    FConnection.Close(True);
  FreeAndNil(FSetNames);
  inherited Destroy;
end;

procedure TRestoreDatabaseForm.ConnectLike(ASource: TSQLConnection);
begin
  FIsMySQL := ASource is TMySQL80Connection;
  if FIsMySQL then
  begin
    FConnection := TMySQL80Connection.Create(Self);
    TMySQL80Connection(FConnection).Port := TMySQL80Connection(ASource).Port;
    FConnection.DatabaseName := 'information_schema';
    { What mysqldump writes. Dumps normally say so themselves too. }
    FConnection.CharSet := 'utf8mb4';
  end
  else
  begin
    FConnection := TMSSQLConnection.Create(Self);
    FConnection.DatabaseName := 'master';
    { RESTORE is not allowed inside a transaction. }
    FConnection.Params.Values['AUTOCOMMIT'] := 'True';
  end;
  FConnection.HostName := ASource.HostName;
  FConnection.UserName := ASource.UserName;
  FConnection.Password := ASource.Password;
  FConnection.Transaction := FTransaction;
  FTransaction.DataBase := FConnection;
  FConnection.Open;
  Caption := 'Restore Database - ' + ASource.HostName;
  LoadDatabaseNames;
end;

{ A dump has one backup in it and no files to place, so close the gaps those leave. }
procedure TRestoreDatabaseForm.ShowMySQLLayout;
var
  Bottom: Integer;
begin
  BackupFileHintLbl.Caption := 'A dump (.sql) made by mysqldump or a similar tool. It is read on this computer.';
  OpenDialog1.Filter := 'MySQL dump|*.sql|All Files|*';
  TargetLbl.Top := BackupSetLbl.Top;
  TargetCombo.Top := BackupSetCombo.Top;
  OverwriteCheck.Top := TargetCombo.Top + CloseConnectionsCheck.Top - OverwriteCheck.Top +
    TargetCombo.Height div 2;
  BackupSetLbl.Visible := False;
  BackupSetCombo.Visible := False;
  CloseConnectionsCheck.Visible := False;
  FilesLbl.Visible := False;
  FilesGrid.Visible := False;
  Bottom := LogMemo.Top + LogMemo.Height;
  LogMemo.Top := OverwriteCheck.Top + 2 * OverwriteCheck.Height;
  LogMemo.Height := Bottom - LogMemo.Top;
  LogMemo.Anchors := [akTop, akLeft, akRight, akBottom];
end;

function TRestoreDatabaseForm.QuoteText(const AText: String): String;
begin
  if FIsMySQL then
    Result := QuoteMySQLText(AText)
  else
    Result := QuoteSQLText(AText);
end;

{ Picks one database from the server's list. The server compares, because its settings decide
  whether two names are the same. }
function TRestoreDatabaseForm.DatabaseCondition(const AName: String): String;
begin
  if FIsMySQL then
    Result := 'information_schema.SCHEMATA WHERE IF(@@lower_case_table_names = 0,' +
      ' BINARY SCHEMA_NAME = BINARY ' + QuoteText(AName) +
      ', LOWER(SCHEMA_NAME) = LOWER(' + QuoteText(AName) + '))'
  else
    Result := 'sys.databases WHERE name = ' + QuoteText(AName);
end;

function TRestoreDatabaseForm.IsSystemDatabase(const AName: String): Boolean;
begin
  case LowerCase(AName) of
    'master', 'model', 'msdb', 'tempdb':
      Result := not FIsMySQL;
    'mysql', 'information_schema', 'performance_schema', 'sys':
      Result := FIsMySQL;
  else
    Result := False;
  end;
end;

function TRestoreDatabaseForm.OpenQuery(const ASQL: String): TSQLQuery;
begin
  { MySQL keeps answering from when the transaction started, so begin a new one. }
  if FTransaction.Active then
    FTransaction.Commit;
  Result := TSQLQuery.Create(nil);
  try
    Result.DataBase := FConnection;
    Result.Transaction := FTransaction;
    Result.PacketRecords := -1;
    { File paths hold colons, which must not be taken for parameters. }
    Result.ParamCheck := False;
    Result.ParseSQL := False;
    Result.ReadOnly := True;
    Result.SQL.Text := ASQL;
    Result.Open;
  except
    Result.Free;
    raise;
  end;
end;

function TRestoreDatabaseForm.ScalarString(const ASQL: String): String;
var
  Q: TSQLQuery;
begin
  Q := OpenQuery(ASQL);
  try
    if Q.EOF then
      Result := ''
    else
      Result := Q.Fields[0].AsString;
  finally
    Q.Free;
  end;
end;

function TRestoreDatabaseForm.DatabaseExists(const AName: String): Boolean;
begin
  Result := ScalarString('SELECT COUNT(*) FROM ' + DatabaseCondition(AName)) <> '0';
end;

function TRestoreDatabaseForm.IsDatabaseOnline(const AName: String): Boolean;
begin
  try
    if FIsMySQL then
      Result := DatabaseExists(AName)
    else
      Result := ScalarString('SELECT COUNT(*) FROM ' + DatabaseCondition(AName) +
        ' AND state = 0') <> '0';
  except
    Result := False;
  end;
end;

{ The server's default folder for new files, with a trailing separator. Servers before 2012 do not
  report it, so fall back on where master keeps the same kind of file. }
function TRestoreDatabaseForm.DefaultFolder(const AProperty: String; AFileID: Integer): String;
var
  i: Integer;
begin
  Result := Trim(ScalarString('SELECT CAST(SERVERPROPERTY(' + QuoteSQLText(AProperty) +
    ') AS nvarchar(260))'));
  if Result = '' then
  begin
    Result := ScalarString('SELECT physical_name FROM sys.master_files WHERE database_id = 1' +
      ' AND file_id = ' + IntToStr(AFileID));
    i := Length(Result);
    while (i > 0) and not (Result[i] in ['\', '/']) do
      Dec(i);
    Result := Copy(Result, 1, i);
  end
  else if not (Result[Length(Result)] in ['\', '/']) then
  begin
    { The server's separator, not this computer's: either can be Windows or Linux. }
    if Pos('/', Result) = 1 then
      Result := Result + '/'
    else
      Result := Result + '\';
  end;
end;

procedure TRestoreDatabaseForm.LoadDatabaseNames;
var
  Q: TSQLQuery;
  Current: String;
begin
  Current := TargetCombo.Text;
  if FIsMySQL then
    Q := OpenQuery('SELECT SCHEMA_NAME FROM information_schema.SCHEMATA ORDER BY SCHEMA_NAME')
  else
    Q := OpenQuery('SELECT name FROM sys.databases ORDER BY name');
  try
    TargetCombo.Items.Clear;
    while not Q.EOF do
    begin
      if not IsSystemDatabase(Q.Fields[0].AsString) then
        TargetCombo.Items.Add(Q.Fields[0].AsString);
      Q.Next;
    end;
  finally
    Q.Free;
  end;
  TargetCombo.Text := Current;
end;

procedure TRestoreDatabaseForm.ClearBackupInfo;
begin
  FLoadedFile := '';
  FPathsTarget := '';
  FSetNames.Clear;
  BackupSetCombo.Items.Clear;
  FilesGrid.RowCount := 1;
  RestoreBtn.Enabled := False;
end;

procedure TRestoreDatabaseForm.BackupFileEdtChange(Sender: TObject);
begin
  if (FThread = nil) and (FLoadedFile <> '') then
    ClearBackupInfo;
end;

procedure TRestoreDatabaseForm.BrowseBtnClick(Sender: TObject);
begin
  if OpenDialog1.Execute then
  begin
    BackupFileEdt.Text := OpenDialog1.FileName;
    ReadBackupBtnClick(ReadBackupBtn);
  end;
end;

procedure TRestoreDatabaseForm.ReadBackupBtnClick(Sender: TObject);
begin
  if FThread <> nil then
    Exit;
  ClearBackupInfo;
  if Trim(BackupFileEdt.Text) = '' then
  begin
    ShowMessage('Choose a backup file first.');
    Exit;
  end;
  Screen.Cursor := crHourGlass;
  try
    try
      if FIsMySQL then
        LoadDump
      else
        LoadBackupSets;
    except
      on E: Exception do
      begin
        ClearBackupInfo;
        MessageDlg('Restore Database', 'The backup file could not be read.' +
          LineEnding + LineEnding + E.Message, mtError, [mbOK], 0);
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

{ One file can hold several backups. Only full ones can be restored by themselves. }
procedure TRestoreDatabaseForm.LoadBackupSets;
var
  Q: TSQLQuery;
  FileName, BackupDB: String;
begin
  FileName := Trim(BackupFileEdt.Text);
  Q := OpenQuery('RESTORE HEADERONLY FROM DISK = ' + QuoteSQLText(FileName));
  try
    while not Q.EOF do
    begin
      if Q.FieldByName('BackupType').AsInteger = 1 then
      begin
        BackupDB := Q.FieldByName('DatabaseName').AsString;
        FSetNames.AddObject(BackupDB, TObject(PtrInt(Q.FieldByName('Position').AsInteger)));
        BackupSetCombo.Items.Add(Format('%d: %s, %s', [Q.FieldByName('Position').AsInteger,
          BackupDB, FormatDateTime('yyyy-mm-dd hh:nn', Q.FieldByName('BackupFinishDate').AsDateTime)]));
      end;
      Q.Next;
    end;
  finally
    Q.Free;
  end;
  if FSetNames.Count = 0 then
  begin
    ShowMessage('This file has no full database backup in it. Differential and log backups ' +
      'cannot be restored on their own.');
    Exit;
  end;
  FLoadedFile := FileName;
  { The newest backup is the last one in the file. }
  BackupSetCombo.ItemIndex := BackupSetCombo.Items.Count - 1;
  LoadBackupFiles;
end;

{ Looks through the whole dump first, so a file that cannot be restored does no harm. }
procedure TRestoreDatabaseForm.LoadDump;
var
  FileName, DBName: String;
  Info: TSQLDumpInfo;
begin
  FileName := Trim(BackupFileEdt.Text);
  Info := ScanSQLDump(FileName);
  if Info.StatementCount = 0 then
  begin
    ShowMessage('This file has no SQL statements in it.');
    Exit;
  end;
  if Info.DatabaseCount > 1 then
  begin
    ShowMessage('This dump holds more than one database. Make a dump of only the database you ' +
      'want to restore.');
    Exit;
  end;
  FLoadedFile := FileName;
  FDumpCutOff := Info.LooksCutOff;
  DBName := Info.DatabaseName;
  if DBName = '' then
    DBName := ChangeFileExt(ExtractFileName(FileName), '');
  TargetCombo.Text := DBName;
  FPathsTarget := DBName;
  OverwriteCheck.Checked := False;
  LogMemo.Lines.Text := Format('%d statements in the file.', [Info.StatementCount]);
  if FDumpCutOff then
    LogMemo.Lines.Add('Warning: the dump looks incomplete. Its closing "Dump completed" line is missing.');
  RestoreBtn.Enabled := True;
end;

procedure TRestoreDatabaseForm.BackupSetComboSelect(Sender: TObject);
begin
  if (FLoadedFile = '') or (BackupSetCombo.ItemIndex < 0) then
    Exit;
  try
    LoadBackupFiles;
  except
    on E: Exception do
    begin
      ClearBackupInfo;
      MessageDlg('Restore Database', E.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TRestoreDatabaseForm.LoadBackupFiles;
var
  Q: TSQLQuery;
  Row: Integer;
begin
  RestoreBtn.Enabled := False;
  FilesGrid.RowCount := 1;
  Q := OpenQuery('RESTORE FILELISTONLY FROM DISK = ' + QuoteSQLText(FLoadedFile) +
    ' WITH FILE = ' + IntToStr(PtrInt(FSetNames.Objects[BackupSetCombo.ItemIndex])));
  try
    while not Q.EOF do
    begin
      Row := FilesGrid.RowCount;
      FilesGrid.RowCount := Row + 1;
      FilesGrid.Cells[COL_LOGICAL, Row] := Q.FieldByName('LogicalName').AsString;
      FilesGrid.Cells[COL_TYPE, Row] := Trim(Q.FieldByName('Type').AsString);
      FilesGrid.Objects[COL_LOGICAL, Row] := TObject(PtrInt(Q.FieldByName('FileId').AsInteger));
      Q.Next;
    end;
  finally
    Q.Free;
  end;
  TargetCombo.Text := FSetNames[BackupSetCombo.ItemIndex];
  SuggestPaths;
  RestoreBtn.Enabled := FilesGrid.RowCount > 1;
end;

{ Fills in where each file goes: over the files of the database being replaced, or into the
  server's default folders under the new database's name. }
procedure TRestoreDatabaseForm.SuggestPaths;
var
  Q: TSQLQuery;
  Target, SafeName, Logical, FileType, DataFolder, LogFolder, Path: String;
  Row, i, FileID: Integer;
  HasLog: Boolean;

  function Safe(const AName: String): String;
  var
    c: Integer;
  begin
    Result := AName;
    for c := 1 to Length(Result) do
      if Result[c] in ['<', '>', ':', '"', '/', '\', '|', '?', '*', #0..#31] then
        Result[c] := '_';
  end;

begin
  Target := Trim(TargetCombo.Text);
  if (Target = '') or (FilesGrid.RowCount <= 1) then
    Exit;
  SafeName := Safe(Target);
  DataFolder := DefaultFolder('InstanceDefaultDataPath', 1);
  LogFolder := DefaultFolder('InstanceDefaultLogPath', 2);
  HasLog := False;
  for Row := 1 to FilesGrid.RowCount - 1 do
  begin
    Logical := Safe(FilesGrid.Cells[COL_LOGICAL, Row]);
    FileType := FilesGrid.Cells[COL_TYPE, Row];
    FileID := PtrInt(FilesGrid.Objects[COL_LOGICAL, Row]);
    if FileType = 'L' then
    begin
      if HasLog then
        Path := LogFolder + SafeName + '_' + Logical + '.ldf'
      else
        Path := LogFolder + SafeName + '_log.ldf';
      HasLog := True;
    end
    else if FileType = 'D' then
    begin
      if FileID = 1 then
        Path := DataFolder + SafeName + '.mdf'
      else
        Path := DataFolder + SafeName + '_' + Logical + '.ndf';
    end
    else
      { FILESTREAM and memory-optimised data live in a folder. }
      Path := DataFolder + SafeName + '_' + Logical;
    FilesGrid.Cells[COL_PATH, Row] := Path;
  end;

  Q := OpenQuery('SELECT f.file_id, CASE f.type WHEN 0 THEN ''D'' WHEN 1 THEN ''L''' +
    ' WHEN 2 THEN ''S'' ELSE ''F'' END, f.physical_name FROM sys.master_files f' +
    ' JOIN sys.databases d ON d.database_id = f.database_id WHERE d.name = ' +
    QuoteSQLText(Target));
  try
    while not Q.EOF do
    begin
      for i := 1 to FilesGrid.RowCount - 1 do
        if (PtrInt(FilesGrid.Objects[COL_LOGICAL, i]) = Q.Fields[0].AsInteger) and
           (FilesGrid.Cells[COL_TYPE, i] = Trim(Q.Fields[1].AsString)) then
          FilesGrid.Cells[COL_PATH, i] := Q.Fields[2].AsString;
      Q.Next;
    end;
  finally
    Q.Free;
  end;
  FPathsTarget := Target;
end;

procedure TRestoreDatabaseForm.TargetComboEditingDone(Sender: TObject);
begin
  { Keep paths the user typed unless the database name really changed. }
  if (FThread <> nil) or (FLoadedFile = '') or (Trim(TargetCombo.Text) = FPathsTarget) then
    Exit;
  { A tick given for one database must not carry over to another. }
  OverwriteCheck.Checked := False;
  CloseConnectionsCheck.Checked := False;
  if FIsMySQL then
  begin
    FPathsTarget := Trim(TargetCombo.Text);
    Exit;
  end;
  try
    SuggestPaths;
  except
    on E: Exception do
      MessageDlg('Restore Database', E.Message, mtError, [mbOK], 0);
  end;
end;

procedure TRestoreDatabaseForm.RestoreBtnClick(Sender: TObject);
var
  Target, Question: String;
  Exists: Boolean;
  Row: Integer;
  Thread: TRestoreThread;
begin
  if (FThread <> nil) or (FLoadedFile = '') then
    Exit;
  FilesGrid.EditorMode := False;
  TargetComboEditingDone(TargetCombo);

  Target := Trim(TargetCombo.Text);
  if Target = '' then
  begin
    ShowMessage('Fill in the name of the database to restore to.');
    Exit;
  end;
  if IsSystemDatabase(Target) then
  begin
    ShowMessage('System databases cannot be restored here.');
    Exit;
  end;
  for Row := 1 to FilesGrid.RowCount - 1 do
    if Trim(FilesGrid.Cells[COL_PATH, Row]) = '' then
    begin
      ShowMessage('Fill in where to restore the file "' + FilesGrid.Cells[COL_LOGICAL, Row] + '".');
      Exit;
    end;

  try
    Exists := DatabaseExists(Target);
  except
    on E: Exception do
    begin
      MessageDlg('Restore Database', E.Message, mtError, [mbOK], 0);
      Exit;
    end;
  end;
  if Exists then
  begin
    if not OverwriteCheck.Checked then
    begin
      ShowMessage('The database "' + Target + '" already exists. Tick "Overwrite the existing ' +
        'database" to replace it, or type another name to restore a copy.');
      Exit;
    end;
  end;
  Question := '';
  if FIsMySQL and FDumpCutOff then
    Question := 'The dump looks incomplete, so the restored database may miss data.' +
      LineEnding + LineEnding;
  if Exists then
    Question := Question + 'Replace the database "' + Target + '" on ' +
      FConnection.HostName + ' with this backup?' + LineEnding + LineEnding +
      'Everything in the database now will be lost. This cannot be undone.'
  else if Question <> '' then
    Question := Question + 'Restore it anyway?';
  if (Question <> '') and (MessageDlg('Restore Database', Question, mtWarning,
      [mbYes, mbNo], 0, mbNo) <> mrYes) then
    Exit;

  if FIsMySQL then
    Thread := TMySQLRestoreThread.Create(TMySQL80Connection(FConnection), FLoadedFile, Target, Exists)
  else
    Thread := MSSQLRestoreThread(Target, Exists);

  { This app's own connections may be using the database. The main form opens them again. }
  FRestoreStarted := True;
  CurrentFromConnection.Close(True);
  CurrentToConnection.Close(True);

  FTargetName := Target;
  RestorePercent := 0;
  RestoreMessages := '';
  LogMemo.Lines.Text := 'Restoring "' + Target + '"...';
  SetBusy(True);
  FThread := Thread;
  FThread.OnTerminate := @RestoreFinished;
  FThread.Start;
end;

function TRestoreDatabaseForm.MSSQLRestoreThread(const ATarget: String;
  AExists: Boolean): TRestoreThread;
var
  RestoreSQL, AfterSQL: String;
  Row: Integer;
begin
  RestoreSQL := 'RESTORE DATABASE ' + QuoteSQLName(ATarget) + ' FROM DISK = ' +
    QuoteSQLText(FLoadedFile) + ' WITH FILE = ' +
    IntToStr(PtrInt(FSetNames.Objects[BackupSetCombo.ItemIndex]));
  for Row := 1 to FilesGrid.RowCount - 1 do
    RestoreSQL := RestoreSQL + ', MOVE ' + QuoteSQLText(FilesGrid.Cells[COL_LOGICAL, Row]) +
      ' TO ' + QuoteSQLText(Trim(FilesGrid.Cells[COL_PATH, Row]));
  { REPLACE also skips checks that protect other files, so only use it when asked to overwrite. }
  if AExists then
    RestoreSQL := RestoreSQL + ', REPLACE';
  RestoreSQL := RestoreSQL + ', STATS = 5';

  AfterSQL := '';
  if AExists and CloseConnectionsCheck.Checked and IsDatabaseOnline(ATarget) then
  begin
    { In one batch, to leave others as little time as possible to connect again. }
    RestoreSQL := 'ALTER DATABASE ' + QuoteSQLName(ATarget) +
      ' SET SINGLE_USER WITH ROLLBACK IMMEDIATE;' + LineEnding +
      'IF @@ERROR = 0 ' + RestoreSQL;
    AfterSQL := 'IF EXISTS (SELECT 1 FROM sys.databases WHERE state = 0 AND user_access <> 0' +
      ' AND name = ' + QuoteSQLText(ATarget) + ') ALTER DATABASE ' + QuoteSQLName(ATarget) +
      ' SET MULTI_USER';
  end;

  Result := TMSSQLRestoreThread.Create(TMSSQLConnection(FConnection), RestoreSQL, AfterSQL);
end;

procedure TRestoreDatabaseForm.SetBusy(ABusy: Boolean);
begin
  BackupFileEdt.Enabled := not ABusy;
  BrowseBtn.Enabled := not ABusy;
  ReadBackupBtn.Enabled := not ABusy;
  BackupSetCombo.Enabled := not ABusy;
  TargetCombo.Enabled := not ABusy;
  OverwriteCheck.Enabled := not ABusy;
  CloseConnectionsCheck.Enabled := not ABusy;
  FilesGrid.Enabled := not ABusy;
  RestoreBtn.Enabled := not ABusy;
  CloseBtn.Enabled := not ABusy;
  ProgressBar1.Position := 0;
  ProgressTimer.Enabled := ABusy;
end;

procedure TRestoreDatabaseForm.ProgressTimerTimer(Sender: TObject);
begin
  ProgressBar1.Position := RestorePercent;
end;

{ Runs on the main thread, once the restore thread is done. }
procedure TRestoreDatabaseForm.RestoreFinished(Sender: TObject);
var
  Error, AfterError: String;
begin
  Error := TRestoreThread(Sender).RestoreError;
  AfterError := TRestoreThread(Sender).AfterError;
  FThread := nil;
  SetBusy(False);
  if Trim(RestoreMessages) <> '' then
    LogMemo.Lines.Add(Trim(RestoreMessages));
  OverwriteCheck.Checked := False;
  CloseConnectionsCheck.Checked := False;

  if Error = '' then
  begin
    ProgressBar1.Position := 100;
    LogMemo.Lines.Add('Restore finished.');
  end
  else
  begin
    if Trim(RestoreMessages) = '' then
      LogMemo.Lines.Add(Trim(Error));
    LogMemo.Lines.Add('Restore failed.');
    if FIsMySQL then
      LogMemo.Lines.Add('"' + FTargetName + '" may be missing or incomplete now.');
  end;
  if AfterError <> '' then
    LogMemo.Lines.Add('The database could not be set back to multi-user mode. ' + Trim(AfterError));

  try
    LoadDatabaseNames;
  except
    { The list is only a convenience; the outcome below matters more. }
  end;

  if Error <> '' then
    MessageDlg('Restore Database', 'The restore of "' + FTargetName +
      '" failed. The messages from the server are at the bottom of the window.',
      mtError, [mbOK], 0)
  else if AfterError <> '' then
    MessageDlg('Restore Database', '"' + FTargetName + '" was restored, but is still in ' +
      'single-user mode. See the messages at the bottom of the window.', mtWarning, [mbOK], 0)
  else
    MessageDlg('Restore Database', '"' + FTargetName + '" was restored.',
      mtInformation, [mbOK], 0);
end;

procedure TRestoreDatabaseForm.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := FThread = nil;
  if not CanClose then
    ShowMessage('Wait for the restore to finish.');
end;

end.
