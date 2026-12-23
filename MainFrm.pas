unit MainFrm;

interface

uses
  SysUtils, Variants, Classes, Graphics, Controls, Forms, Dialogs, Grids,
  DBGrids, StdCtrls, Buttons, Menus, ComCtrls, DbCtrls, ExtCtrls, ActnList,
  UtilsUnit, Types, IniFiles, DB, sqldb, BufDataset, laz2_DOM, laz2_XMLRead,
  Base64, PingThreadUnit, DBUnit;

type

  { TMainForm }

  TMainForm = class(TForm)
    AddTabBtn: TButton;
    RemoveTabBtn: TButton;
    RenameTabBtn: TButton;
    AddColumnBtn: TButton;
    BrowseDBFileBtn: TButton;
    AddLinkedColumnBtn: TButton;
    AddValueDetailHelpBtn: TSpeedButton;
    AddPrimaryTableDetailBtn: TButton;
    AddValueBtn: TButton;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    ExportResultsettoCSV: TMenuItem;
    ConnectionsMnu: TMenuItem;
    SaveConnectionMnu: TMenuItem;
    SaveConnectionNoDBMnu: TMenuItem;
    DeleteConnectionMnu: TMenuItem;
    ConnectionsSepMnu: TMenuItem;
    DatabaseMnu: TMenuItem;
    RestoreDatabaseMnu: TMenuItem;
    TablesDirectoryMenuItem: TMenuItem;
    ViewMenuItem: TMenuItem;
    ScriptSQLHeightEdt: TEdit;
    FindRecordsBtn: TButton;
    DBGrid1: TDBGrid;
    FindandReplaceRecordsBtn: TButton;
    RecordsFoundMemo: TMemo;
    PrefixEdt: TEdit;
    PrefixLbl: TLabel;
    ReplaceWithEdt: TEdit;
    FindEdt: TEdit;
    FromPort: TEdit;
    FindLbl: TLabel;
    ReplaceWithLbl: TLabel;
    RecordsFoundStrGrid: TStringGrid;
    AddPrimaryDetailHelpBtn: TSpeedButton;
    CompareStopRunBtn: TSpeedButton;
    CancelFindBtn: TSpeedButton;
    BtnCompareRight: TSpeedButton;
    TablesDirectoryBtn: TSpeedButton;
    TabSheetFindAndReplace: TTabSheet;
    ToPort: TEdit;
    SQLTypeSelect: TComboBox;
    SpeedButton1: TSpeedButton;
    ToFieldsEdit: TEdit;
    FromFieldsEdit: TEdit;
    FromFieldsLbl: TLabel;
    ToFieldsLbl: TLabel;
    RefreshCSVColumnsBtn: TButton;
    LoadPrimaryColumnsBtn: TButton;
    ClearProjectBtn: TButton;
    ColumnsList: TDBLookupListBox;
    CSVFirstLineCheck: TCheckBox;
    CSVGrid: TDBGrid;
    CSVSearchBtn: TButton;
    CSVSearchCombo: TComboBox;
    CSVSearchEdt: TEdit;
    CSVSearchNextBtn: TButton;
    DBNavigator1: TDBNavigator;
    DBNavigator2: TDBNavigator;
    DeleteSelectedRowBtn: TButton;
    ExecuteQueryBtn: TBitBtn;
    ExportSQLBtn: TButton;
    FieldSelectList: TListBox;
    FromDBCombo: TDBLookupComboBox;
    CreateQueriesPopup: TPopupMenu;
    CompareFromGrid: TDBGrid;
    FromRowsCountLabel: TLabel;
    ToTableName: TEdit;
    FromUniqueField: TEdit;
    GenerateInsertsFromAllCSVRecordsMNU: TMenuItem;
    GenerateInsertsfromPrimaryCSVFieldNotFoundMNU: TMenuItem;
    EditMnu: TMenuItem;
    ExportSQLPopup: TPopupMenu;
    GenerateInsertfromResultsetMNU: TMenuItem;
    GenerateQueriesBtn: TButton;
    GenerateUpdatesfromResultsetMNU: TMenuItem;
    GenerateUpdatesfromallCSVrecordsMNU: TMenuItem;
    GenerateUpdatesfromFoundMNU: TMenuItem;
    ImportSaveLogMemoBtn: TButton;
    LoadFromandToDataBtn: TBitBtn;
    CompareToGrid: TDBGrid;
    FromSQLLbl: TLabel;
    FromUniqueFieldLbl: TLabel;
    Label12: TLabel;
    Label14: TLabel;
    Label16: TLabel;
    ToTableNameLbl: TLabel;
    ToDatabaseLbl: TLabel;
    ToUserNameLbl: TLabel;
    ToPasswordLbl: TLabel;
    ToServerNameLbl: TLabel;
    LoadCSVBtn: TButton;
    LoadTablesBtn: TButton;
    LogMemo: TMemo;
    ToSQLEdit: TMemo;
    OpenProjectBtn: TButton;
    OutputLog: TMemo;
    PageControl1: TPageControl;
    PrimaryColumnEdt: TEdit;
    PrimaryColumnsList: TDBLookupListBox;
    PrimaryTableNameEdt: TEdit;
    ResultsetEditableMnu: TMenuItem;
    FixLinkedValueMenuBtn: TMenuItem;
    ScriptGridPopup: TPopupMenu;
    ViewCellContentMnu: TMenuItem;
    CSVGridMenu: TPopupMenu;
    OpenDialog1: TOpenDialog;
    FromPassword: TEdit;
    FromServerName: TEdit;
    FromUserName: TEdit;
    ConnecttoServerBtn: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    ProgressBar1: TProgressBar;
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    RowsCountLabel: TLabel;
    SaveDialog1: TSaveDialog;
    About1: TMenuItem;
    SaveProjectBtn: TButton;
    SaveSQLBtn: TButton;
    ScriptGrid: TDBGrid;
    ScriptSQL: TMemo;
    ScriptSQLEdit: TMemo;
    ScriptTableName: TEdit;
    SetupGrid: TStringGrid;
    SQL: TMemo;
    FromSQLEdit: TMemo;
    TabControl1: TTabControl;
    TableList: TDBLookupListBox;
    TabSheetCompareDBs: TTabSheet;
    TabsheetQueriesAndExport: TTabSheet;
    TabSheetImport: TTabSheet;
    TestLinkedTableBtn: TButton;
    ToDatabase: TEdit;
    ToPassword: TEdit;
    ToServerName: TEdit;
    ToUserName: TEdit;
    ScriptSQLHeightUpDown: TUpDown;
    ValueEdt: TEdit;
    XMLToCSVConvertBtn: TButton;
    procedure AddColumnBtnClick(Sender: TObject);
    procedure AddPrimaryDetailHelpBtnClick(Sender: TObject);
    procedure AddValueBtnClick(Sender: TObject);
    procedure AddValueDetailHelpBtnClick(Sender: TObject);
    procedure BtnCompareRightClick(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure CancelFindBtnClick(Sender: TObject);
    procedure CompareStopRunBtnClick(Sender: TObject);
    procedure ExportResultsettoCSVClick(Sender: TObject);
    procedure FindandReplaceRecordsBtnClick(Sender: TObject);
    procedure ClearProjectBtnClick(Sender: TObject);
    procedure CSVGridEnter(Sender: TObject);
    procedure CSVSearchBtnClick(Sender: TObject);
    procedure DeleteSelectedRowBtnClick(Sender: TObject);
    procedure FindRecordsBtnClick(Sender: TObject);
    procedure FixLinkedValueMenuBtnClick(Sender: TObject);
    procedure AddLinkedColumnBtnClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var CloseAction: TCloseAction);
    procedure FromDBComboSelect(Sender: TObject);
    procedure GenerateQueriesBtnClick(Sender: TObject);
    procedure GenerateInsertfromResultsetMNUClick(Sender: TObject);
    procedure GenerateInsertsFromAllCSVRecordsMNUClick(Sender: TObject);
    procedure GenerateInsertsfromPrimaryCSVFieldNotFoundMNUClick(Sender: TObject
      );
    procedure GenerateUpdatesfromallCSVrecordsMNUClick(Sender: TObject);
    procedure GenerateUpdatesfromFoundMNUClick(Sender: TObject);
    procedure GenerateUpdatesfromResultsetMNUClick(Sender: TObject);
    procedure ImportSaveLogMemoBtnClick(Sender: TObject);
    procedure LoadPrimaryColumnsBtnClick(Sender: TObject);
    procedure LoadTablesBtnClick(Sender: TObject);
    procedure AddPrimaryTableDetailBtnClick(Sender: TObject);
    procedure ConnecttoServerBtnClick(Sender: TObject);
    procedure SaveConnectionMnuClick(Sender: TObject);
    procedure RestoreDatabaseMnuClick(Sender: TObject);
    procedure SQLTypeSelectChange(Sender: TObject);
    procedure BrowseDBFileBtnClick(Sender: TObject);
    procedure RefreshCSVColumnsBtnClick(Sender: TObject);
    procedure ScriptGridEnter(Sender: TObject);
    procedure ScriptSQLEditResize(Sender: TObject);
    procedure ScriptSQLHeightEdtChange(Sender: TObject);
    procedure ScriptSQLHeightUpDownClick(Sender: TObject; Button: TUDBtnType);
    procedure SetupGridDrawCell(Sender: TObject; aCol, aRow: Integer;
      aRect: TRect; aState: TGridDrawState);
    procedure SpeedButton1Click(Sender: TObject);
    procedure TabControl1Change(Sender: TObject);
    procedure RenameTabBtnClick(Sender: TObject);
    procedure TablesDirectoryBtnClick(Sender: TObject);
    procedure TablesDirectoryMenuItemClick(Sender: TObject);
    procedure TabSheetCompareDBsExit(Sender: TObject);
    procedure XMLToCSVConvertBtnClick(Sender: TObject);
    procedure OpenProjectBtnClick(Sender: TObject);
    procedure SaveProjectBtnClick(Sender: TObject);
    procedure CSVSearchNextBtnClick(Sender: TObject);
    procedure TableListClick(Sender: TObject);
    procedure ExportSQLBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure About1Click(Sender: TObject);
    procedure LoadFromandToDataBtnClick(Sender: TObject);
    procedure ExecuteQueryBtnClick(Sender: TObject);
    procedure AddTabBtnClick(Sender: TObject);
    procedure RemoveTabBtnClick(Sender: TObject);
    procedure ScriptGridMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ViewCellContentMnuClick(Sender: TObject);
    procedure LoadCSVBtnClick(Sender: TObject);
    procedure SaveSQLBtnClick(Sender: TObject);
    procedure TestLinkedTableBtnClick(Sender: TObject);
    procedure SetupGridClick(Sender: TObject);
  private
    FUpdatingScriptTabs: Boolean;
    NextScriptTabID: Integer;
    FScriptTabIDs: TList;   { stable ID per tab, kept parallel to TabControl1.Tabs }
    { Saved (preset) connections }
    FSavedConnNames: TStringList;  { sorted names; menu item Tag = index }
    FPendingDBName: String;        { database to select after a preset connects }
    FBaseCaption: String;
    procedure LoadSavedConnectionsMenu;
    procedure SavedConnectionMnuClick(Sender: TObject);
    procedure DeleteSavedConnectionMnuClick(Sender: TObject);
    procedure CloseConnections;
    procedure ReopenConnection(const ADatabase: String);
    function GenerateQueryLine(typestr: String): String;
    function getTablePrimaryKey(TableName: String): String;
    function LoadPrimaryTable(): Boolean;
    function OpenTableColumnQuery: Boolean;
    procedure setQueryConnections;
    { Script (Queries / Export) tab management }
    function CurrentScriptTabID: Integer;
    function ScriptTabIDAt(AIndex: Integer): Integer;
    procedure AddScriptTab(AID: Integer; const ACaption: String);
    procedure EnsureScriptDataComponents(AID: Integer);
    procedure BindScriptGridToCurrentTab;
    procedure SaveCurrentScriptText;
    procedure LoadCurrentScriptTab;
    procedure RenumberScriptTabCaptions;
    function CurrentScriptQuery: TSQLQuery;
    function OpenUnknownBatch(AQuery: TSQLQuery): Boolean;
    procedure InitScriptTabs;
    procedure SaveScriptTabsConfig;
    function ShowCellContent(const ACaption, AText: String;
      AEditable: Boolean; var ANewText: String): Boolean;
    { Private declarations }
  public
    SetupGridSelectedRow: Integer;
    CSVGridSelectedField: TField;
    SharedSetupGrid: TStringGrid;
    { Public declarations }
  end;

var
  MainForm: TMainForm;
  FieldsString, ValuesString: String;
  RecordGuid: TGUID;
  LastFromDB: Integer;
  StopRunBool: Boolean;
  PreviousScriptsTab: Integer;

implementation
      uses datafrm, AboutFrm, FixLinkedValuesFrm, TablesDirectoryFrm,
           RestoreDatabaseFrm, DBConst;

{$R *.lfm}

type
  { Access helper to reach TDBGrid's protected cell-positioning members. }
  TDBGridAccess = class(TDBGrid);

procedure TMainForm.About1Click(Sender: TObject);
begin
        Application.CreateForm(TAboutForm, AboutForm);
        AboutForm.showmodal;
        AboutForm.Free;
end;

procedure TMainForm.Button1Click(Sender: TObject);
begin
          SaveDialog1.FilterIndex := 1;
          SaveDialog1.DefaultExt := '.sql';
          if Savedialog1.Execute then
          begin
              SQL.Lines.SaveToFile(SaveDialog1.FileName);
          end;
end;

procedure TMainForm.Button2Click(Sender: TObject);
begin
          SaveDialog1.FilterIndex := 1;
          SaveDialog1.DefaultExt := '.txt';
          if Savedialog1.Execute then
          begin
              Outputlog.Lines.SaveToFile(SaveDialog1.FileName);
          end;
end;

procedure TMainForm.Button3Click(Sender: TObject);
begin
      if MessageDlg('Are you sure you want to Run this it cannot be undone!',
      mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      begin
        Dataform.ToTransaction.Commit;
        Dataform.ToTransaction.StartTransaction;
        try
          Dataform.ToQuery2.SQL.Clear;
          Dataform.ToQuery2.SQL.Add(SQL.Lines.Text);
          Dataform.ToQuery2.ExecSQL;
          Dataform.ToQuery2.SQL.Clear;
          Dataform.ToTransaction.Commit;
          showmessage('Finished');
        finally
          if DataForm.ToTransaction.Active then
          begin
            Dataform.ToTransaction.Rollback;
            showmessage('Something went wrong all changes were dropped!');
          end
          else
          begin
            Dataform.ToTransaction.StartTransaction;
          end;
        end;
      end;

end;

procedure TMainForm.ExportSQLBtnClick(Sender: TObject);
var
         button: TControl;
         lowerLeft: TPoint;
begin
      if Sender is TControl then
      begin
        button := TControl(Sender);
        lowerLeft := Point(0, button.Height);
        lowerLeft := button.ClientToScreen(lowerLeft);
        ExportSQLPopup.Popup(lowerLeft.X, lowerLeft.Y);
      end;
end;

procedure TMainForm.ConnecttoServerBtnClick(Sender: TObject);
var
          MissingDB: String;
begin
      MissingDB := '';
      If ConnecttoServerBtn.Caption = 'Disconnect' then
      begin
          CloseConnections();
          ConnecttoServerBtn.Caption := 'Connect';
          Dataform.FromConnection.DatabaseName := '';
          FromDBCombo.Clear;
      end
      else
      begin
          try
            if (SQLTypeSelect.ItemIndex = 0) then
            begin
                 Dataform.FromConnection.Close(True);
                 Dataform.FromConnection.Params.Clear;
                 Dataform.FromConnection.UserName := FromUserName.Text;
                 Dataform.FromConnection.Password := FromPassword.Text;
                 Dataform.FromConnection.HostName := FromServerName.Text;
                 Dataform.FromTransaction.DataBase := Dataform.FromConnection;
                 Dataform.ToTransaction.DataBase := Dataform.ToConnection;
                 Dataform.FromConnection.Open;
                 CurrentFromConnection := Dataform.FromConnection;
                 CurrentToConnection := Dataform.ToConnection;
                 DBConnType := 'mssql';
                 Dataform.DBQuery1.SQL.Text := 'SELECT name as [Database] FROM sys.databases order by [Database]';
                 Dataform.DBQuery1.SQLConnection := CurrentFromConnection;
                 Dataform.DBQuery1.Open;
            end
            else if (SQLTypeSelect.ItemIndex = 1) then
            begin
               Dataform.FromMySQL80Connection.Close(True);
               Dataform.FromMySQL80Connection.Params.Clear;
               Dataform.FromMySQL80Connection.UserName := FromUserName.Text;
               Dataform.FromMySQL80Connection.Password := FromPassword.Text;
               Dataform.FromMySQL80Connection.HostName := FromServerName.Text;
               Dataform.FromMySQL80Connection.Port := StrtoInt(FromPort.Text);
               Dataform.FromMySQL80Connection.DatabaseName := 'information_schema';
               Dataform.FromTransaction.DataBase := Dataform.FromMySQL80Connection;
               Dataform.ToTransaction.DataBase := Dataform.ToMySQL80Connection;
               Dataform.FromMySQL80Connection.Open;
               CurrentFromConnection := Dataform.FromMySQL80Connection;
               CurrentToConnection := Dataform.ToMySQL80Connection;
               DBConnType := 'mysql';
               Dataform.DBQuery1.SQL.Text := 'SELECT table_schema as `Database` FROM information_schema.tables Group by TABLE_SCHEMA Order by TABLE_SCHEMA';
               Dataform.DBQuery1.SQLConnection := CurrentFromConnection;
               Dataform.DBQuery1.Open;
            end
            else
            begin
               { SQLite: a single database file. FromServerName holds the file path. }
               if Trim(FromServerName.Text) = '' then
               begin
                 ShowMessage('Select a SQLite database file first (use Browse).');
                 Exit;
               end;
               Dataform.FromSQLite3Connection.Close(True);
               Dataform.FromSQLite3Connection.DatabaseName := FromServerName.Text;
               Dataform.FromTransaction.DataBase := Dataform.FromSQLite3Connection;
               Dataform.FromSQLite3Connection.Transaction := Dataform.FromTransaction;
               Dataform.ToTransaction.DataBase := Dataform.ToSQLite3Connection;
               Dataform.ToSQLite3Connection.Transaction := Dataform.ToTransaction;
               Dataform.FromSQLite3Connection.Open;
               CurrentFromConnection := Dataform.FromSQLite3Connection;
               CurrentToConnection := Dataform.ToSQLite3Connection;
               DBConnType := 'sqlite';
               Dataform.DBQuery1.SQL.Text := 'SELECT ''main'' AS "Database"';
               Dataform.DBQuery1.SQLConnection := CurrentFromConnection;
               Dataform.DBQuery1.Open;
            end;
            { A saved connection names its database; find it in the fresh list. }
            if FPendingDBName <> '' then
            begin
                 LastFromDB := FromDBCombo.Items.IndexOf(FPendingDBName);
                 if LastFromDB < 0 then
                   MissingDB := FPendingDBName;
                 FPendingDBName := '';
            end;
            If (LastFromDB < FromDBCombo.Items.Count) and (LastFromDB >= 0) then
            begin
                 FromDBCombo.ItemIndex := LastFromDB;
                 FromDBComboSelect(FromDBCombo);
            end;
            setQueryConnections();
            ConnecttoServerBtn.Caption := 'Disconnect';
            { Queries still run without a selected database, so do not let this pass unnoticed. }
            if MissingDB <> '' then
              MessageDlg('Database not found', 'Connected, but the database "' + MissingDB +
                '" is not in this server''s database list. It may have been renamed or removed, or you may not have access to it.' +
                LineEnding + LineEnding +
                'No database is selected. Until you select one, queries run in the server''s default database.',
                mtWarning, [mbOK], 0);
          except
          begin
            ShowMessage('Unable to connect to SQL Server!');
            CloseConnections();
          end;
          raise;
          end;
      end;
end;

const
  SAVEDCONN_PREFIX = 'CONNECTION:';

procedure TMainForm.LoadSavedConnectionsMenu;
var
    INI: TINIFile;
    Sections: TStringList;
    i: Integer;
    Item: TMenuItem;
begin
     FSavedConnNames.Clear;
     Sections := TStringList.Create;
     INI := TINIFile.Create(GetAppConfigFile(False));
     try
       INI.ReadSections(Sections);
       for i := 0 to Sections.Count - 1 do
         if Pos(SAVEDCONN_PREFIX, Sections[i]) = 1 then
           FSavedConnNames.Add(Copy(Sections[i], Length(SAVEDCONN_PREFIX) + 1, MaxInt));
     finally
       INI.Free;
       Sections.Free;
     end;
     FSavedConnNames.Sort;

     { Drop the old preset items (everything after the separator) and the
       Delete submenu entries, then rebuild both from FSavedConnNames. }
     while ConnectionsMnu.Count > ConnectionsSepMnu.MenuIndex + 1 do
       ConnectionsMnu.Items[ConnectionsMnu.Count - 1].Free;
     DeleteConnectionMnu.Clear;

     for i := 0 to FSavedConnNames.Count - 1 do
     begin
       Item := TMenuItem.Create(Self);
       Item.Caption := StringReplace(FSavedConnNames[i], '&', '&&', [rfReplaceAll]);
       Item.Tag := i;
       Item.OnClick := @SavedConnectionMnuClick;
       ConnectionsMnu.Add(Item);

       Item := TMenuItem.Create(Self);
       Item.Caption := StringReplace(FSavedConnNames[i], '&', '&&', [rfReplaceAll]);
       Item.Tag := i;
       Item.OnClick := @DeleteSavedConnectionMnuClick;
       DeleteConnectionMnu.Add(Item);
     end;
     ConnectionsSepMnu.Visible := FSavedConnNames.Count > 0;
     DeleteConnectionMnu.Enabled := FSavedConnNames.Count > 0;
end;

procedure TMainForm.SaveConnectionMnuClick(Sender: TObject);
var
    ConnName, DBName: String;
    INI: TINIFile;
begin
     if Trim(FromServerName.Text) = '' then
     begin
       ShowMessage('Fill in the connection details first.');
       exit;
     end;
     DBName := '';
     if (Sender <> SaveConnectionNoDBMnu) and
        (FromDBCombo.ItemIndex >= 0) and (FromDBCombo.ItemIndex < FromDBCombo.Items.Count) then
       DBName := FromDBCombo.Items[FromDBCombo.ItemIndex];

     if SQLTypeSelect.ItemIndex = 2 then
       ConnName := ExtractFileName(FromServerName.Text)
     else if DBName <> '' then
       ConnName := FromServerName.Text + ' - ' + DBName
     else
       ConnName := FromServerName.Text;

     if not InputQuery('Save Connection', 'Connection name:', ConnName) then
       exit;
     ConnName := Trim(ConnName);
     if ConnName = '' then
       exit;
     if (Pos('[', ConnName) > 0) or (Pos(']', ConnName) > 0) then
     begin
       ShowMessage('A connection name cannot contain [ or ].');
       exit;
     end;
     if (FSavedConnNames.IndexOf(ConnName) >= 0) and
        (MessageDlg('Save Connection', 'A connection named "' + ConnName +
          '" already exists. Replace it?', mtConfirmation, [mbYes, mbNo], 0) <> mrYes) then
       exit;

     INI := TINIFile.Create(GetAppConfigFile(False));
     try
       INI.EraseSection(SAVEDCONN_PREFIX + ConnName);
       INI.WriteInteger(SAVEDCONN_PREFIX + ConnName, 'SQLType', SQLTypeSelect.ItemIndex);
       INI.WriteString(SAVEDCONN_PREFIX + ConnName, 'ServerName', FromServerName.Text);
       INI.WriteString(SAVEDCONN_PREFIX + ConnName, 'UserName', FromUserName.Text);
       INI.WriteString(SAVEDCONN_PREFIX + ConnName, 'Password', Encrypt(FromPassword.Text));
       INI.WriteString(SAVEDCONN_PREFIX + ConnName, 'Port', FromPort.Text);
       INI.WriteString(SAVEDCONN_PREFIX + ConnName, 'Database', DBName);
     finally
       INI.Free;
     end;
     LoadSavedConnectionsMenu;
end;

procedure TMainForm.SavedConnectionMnuClick(Sender: TObject);
var
    ConnName: String;
    INI: TINIFile;
begin
     ConnName := FSavedConnNames[TMenuItem(Sender).Tag];
     { Drop any live connection before switching to the preset. }
     if ConnecttoServerBtn.Caption = 'Disconnect' then
       ConnecttoServerBtnClick(ConnecttoServerBtn);

     INI := TINIFile.Create(GetAppConfigFile(False));
     try
       SQLTypeSelect.ItemIndex := INI.ReadInteger(SAVEDCONN_PREFIX + ConnName, 'SQLType', 0);
       FromServerName.Text := INI.ReadString(SAVEDCONN_PREFIX + ConnName, 'ServerName', '');
       FromUserName.Text := INI.ReadString(SAVEDCONN_PREFIX + ConnName, 'UserName', '');
       FromPassword.Text := Decrypt(INI.ReadString(SAVEDCONN_PREFIX + ConnName, 'Password', ''));
       FromPort.Text := INI.ReadString(SAVEDCONN_PREFIX + ConnName, 'Port', '');
       FPendingDBName := INI.ReadString(SAVEDCONN_PREFIX + ConnName, 'Database', '');
     finally
       INI.Free;
     end;
     SQLTypeSelectChange(SQLTypeSelect);
     LastFromDB := -1;
     Caption := FBaseCaption + ' - ' + ConnName;
     ConnecttoServerBtnClick(ConnecttoServerBtn);
end;

procedure TMainForm.DeleteSavedConnectionMnuClick(Sender: TObject);
var
    ConnName: String;
    INI: TINIFile;
begin
     ConnName := FSavedConnNames[TMenuItem(Sender).Tag];
     if MessageDlg('Delete Connection', 'Delete the saved connection "' + ConnName + '"?',
          mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
       exit;
     INI := TINIFile.Create(GetAppConfigFile(False));
     try
       INI.EraseSection(SAVEDCONN_PREFIX + ConnName);
     finally
       INI.Free;
     end;
     LoadSavedConnectionsMenu;
end;

procedure TMainForm.SQLTypeSelectChange(Sender: TObject);
var
    IsSQLite: Boolean;
begin
     { SQLite (ItemIndex = 2) is a single file: no server/user/password/port.
       Reuse the Server Name box for the file path and offer a Browse button. }
     IsSQLite := SQLTypeSelect.ItemIndex = 2;
     BrowseDBFileBtn.Visible := IsSQLite;
     FromUserName.Enabled := not IsSQLite;
     FromPassword.Enabled := not IsSQLite;
     FromPort.Enabled := not IsSQLite;
     if IsSQLite then
       FromServerName.Hint := 'SQLite database file path'
     else
       FromServerName.Hint := 'Server Name';
end;

procedure TMainForm.BrowseDBFileBtnClick(Sender: TObject);
begin
     OpenDialog1.Title := 'Select SQLite database file';
     OpenDialog1.Filter := 'SQLite database|*.db;*.db3;*.sqlite;*.sqlite3|All Files|*.*';
     OpenDialog1.FilterIndex := 1;
     OpenDialog1.DefaultExt := '';
     if OpenDialog1.Execute then
       FromServerName.Text := OpenDialog1.FileName;
end;

{ Closing rolls back the open transaction first, which fails when the server has dropped the
  connection. Close(True) ignores that failure; a plain Close raises it and leaves the
  connection marked as open, so it can never be closed or opened again. }
procedure TMainForm.CloseConnections();
begin
     if (Dataform.FromConnection.Connected) then
     begin
       Dataform.FromConnection.Close(True);
     end;
     if (Dataform.ToConnection.Connected) then
     begin
       Dataform.ToConnection.Close(True);
     end;
     if (Dataform.ToMySQL80Connection.Connected) then
     begin
       Dataform.ToMySQL80Connection.Close(True);
     end;
     if (Dataform.FromMySQL80Connection.Connected) then
     begin
       Dataform.FromMySQL80Connection.Close(True);
     end;
     if (Dataform.FromSQLite3Connection.Connected) then
     begin
       Dataform.FromSQLite3Connection.Close(True);
     end;
     if (Dataform.ToSQLite3Connection.Connected) then
     begin
       Dataform.ToSQLite3Connection.Close(True);
     end;
     CurrentFromConnection := nil;
     CurrentToConnection := nil;
end;

procedure TMainForm.RestoreDatabaseMnuClick(Sender: TObject);
var
    CurrentDB: String;
    Restored: Boolean;
begin
     if not isDBConnected then
     begin
       ShowMessage('Connect to SQL server first!');
       exit;
     end;
     if (DBConnectionType <> 'mssql') and (DBConnectionType <> 'mysql') then
     begin
       ShowMessage('Restoring a backup is only available for Microsoft SQL Server and MySQL.');
       exit;
     end;
     CurrentDB := '';
     if (FromDBCombo.ItemIndex >= 0) and (FromDBCombo.ItemIndex < FromDBCombo.Items.Count) then
       CurrentDB := FromDBCombo.Items[FromDBCombo.ItemIndex];
     Application.CreateForm(TRestoreDatabaseForm, RestoreDatabaseForm);
     try
       RestoreDatabaseForm.ConnectLike(CurrentFromConnection);
       RestoreDatabaseForm.ShowModal;
       Restored := RestoreDatabaseForm.RestoreStarted;
       { A failed restore can leave the database unusable; do not select it again then. }
       if Restored and (CurrentDB <> '') and
          not RestoreDatabaseForm.IsDatabaseOnline(CurrentDB) then
         CurrentDB := '';
     finally
       FreeAndNil(RestoreDatabaseForm);
     end;
     if Restored then
       ReopenConnection(CurrentDB);
end;

{ Opens the server connection again after a restore closed it, with a fresh
  database list, and selects ADatabase if it is given and still there. }
procedure TMainForm.ReopenConnection(const ADatabase: String);
begin
     try
       CurrentFromConnection.Close(True);
       if DBConnectionType = 'mysql' then
         CurrentFromConnection.DatabaseName := 'information_schema'
       else
         CurrentFromConnection.DatabaseName := '';
       CurrentFromConnection.Open;
       Dataform.DBQuery1.Close;
       Dataform.DBQuery1.Open;
     except
       on E: Exception do
       begin
         CloseConnections();
         ConnecttoServerBtn.Caption := 'Connect';
         ShowMessage('Unable to connect to the server again. ' + E.Message);
         exit;
       end;
     end;
     LastFromDB := -1;
     if ADatabase <> '' then
       LastFromDB := FromDBCombo.Items.IndexOf(ADatabase);
     FromDBCombo.ItemIndex := LastFromDB;
     if LastFromDB >= 0 then
       FromDBComboSelect(FromDBCombo);
end;

procedure TMainForm.setQueryConnections();
var
    i: Integer;
    Q: TComponent;
begin
    { Point every query tab (including runtime-added ones) at the live connection. }
    for i := 0 to TabControl1.Tabs.Count - 1 do
    begin
      Q := DataForm.FindComponent('ScriptQuery' + IntToStr(ScriptTabIDAt(i)));
      if Q is TSQLQuery then
        TSQLQuery(Q).SQLConnection := CurrentFromConnection;
    end;
    DataForm.FromQuery1.SQLConnection := CurrentFromConnection;
    DataForm.TableandColumnsQuery.SQLConnection := CurrentFromConnection;
    DataForm.TablesQuery1.SQLConnection := CurrentFromConnection;
    DataForm.DBViewsQuery1.SQLConnection := CurrentFromConnection;
    DataForm.ProceduresQuery.SQLConnection := CurrentFromConnection;
    DataForm.ScalarFunctionsQuery.SQLConnection := CurrentFromConnection;
    DataForm.TableFunctionsQuery.SQLConnection := CurrentFromConnection;
    DataForm.ColumnsQuery1.SQLConnection := CurrentFromConnection;
    DataForm.ColumnsQuery2.SQLConnection := CurrentFromConnection;
    DataForm.TempQuery1.SQLConnection := CurrentFromConnection;
    DataForm.ToQuery1.SQLConnection := CurrentToConnection;
    DataForm.ToQuery2.SQLConnection := CurrentToConnection;
end;

procedure TMainForm.FromDBComboSelect(Sender: TObject);
var
          s: string;
begin
          try
            LastFromDB := FromDBCombo.ItemIndex;
            s := FromDBCombo.Items[FromDBCombo.ItemIndex];
            if (DBConnectionType = 'mssql') then
            begin
              Dataform.FromConnection.Close(True);
              Dataform.FromConnection.DatabaseName := s;
              Dataform.FromConnection.Open;
            end
            else if (DBConnectionType = 'mysql') then
            begin
              Dataform.FromMySQL80Connection.Close(True);
              Dataform.FromMySQL80Connection.DatabaseName := s;
              Dataform.FromMySQL80Connection.Open;
            end
            else if (DBConnectionType = 'sqlite') then
            begin
              { Single-file DB, already open at connect time - nothing to switch.
                Close the (single-entry) list query so the shared Open re-runs it. }
              Dataform.DBQuery1.Close;
            end;
            Dataform.DBQuery1.Open;
            FromDBCombo.ItemIndex := LastFromDB;
          except
          begin
            ShowMessage('Unable to select DB , make sure the DB exist');
            CloseConnections();
            ConnecttoServerBtn.Caption := 'Connect';
            Dataform.FromConnection.DatabaseName := '';
          end;
          raise;
          end;

end;

procedure TMainForm.RefreshCSVColumnsBtnClick(Sender: TObject);
var
   i:integer;
begin
      FieldSelectList.Clear;
      for i := 0 to Dataform.CSVDataset.Fields.Count - 1 do
      begin
           FieldSelectList.Items.Add(Dataform.CSVDataset.Fields[i].FieldName);
      end;
end;

procedure TMainForm.ScriptGridEnter(Sender: TObject);
begin
     If ResultsetEditableMnu.Checked = true then
     begin
       ScriptGrid.ReadOnly := False;
     end
     else
     begin
       ScriptGrid.ReadOnly := True;
     end;
end;

{ Right-clicking selects the cell under the cursor before the popup appears,
  so "View Content" always acts on the cell the user pointed at. }
procedure TMainForm.ScriptGridMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  gCol, gRow: Integer;
begin
     if Button <> mbRight then
       Exit;
     ScriptGrid.MouseToCell(X, Y, gCol, gRow);
     with TDBGridAccess(ScriptGrid) do
     begin
       if (gRow >= FixedRows) and (gCol >= FixedCols)
          and (gRow < RowCount) and (gCol < ColCount) then
       begin
         try
           Col := gCol;
           Row := gRow;
         except
           { ignore selection errors; the popup falls back to the current cell }
         end;
       end;
     end;
end;

{ Shows the selected cell's full content in a resizable memo dialog.
  When the resultset is editable the text can be changed and saved back to
  the field; otherwise the memo is read-only. Built in code (no extra form
  unit) so it works identically on Windows and Linux. }
function TMainForm.ShowCellContent(const ACaption, AText: String;
  AEditable: Boolean; var ANewText: String): Boolean;
var
  Dlg: TForm;
  Mem: TMemo;
  Bar: TPanel;
  BtnOK, BtnClose: TButton;
begin
     Result := False;
     Dlg := TForm.Create(Self);
     try
       Dlg.Caption := ACaption;
       Dlg.Position := poOwnerFormCenter;
       Dlg.ClientWidth := 640;
       Dlg.ClientHeight := 420;
       Dlg.BorderStyle := bsSizeable;

       { Button bar pinned to the bottom; buttons are placed at fixed
         positions from the left so they are always visible. }
       Bar := TPanel.Create(Dlg);
       Bar.Parent := Dlg;
       Bar.Align := alBottom;
       Bar.Height := 48;
       Bar.BevelOuter := bvNone;

       BtnClose := TButton.Create(Dlg);
       BtnClose.Parent := Bar;
       BtnClose.Anchors := [akLeft, akTop];
       BtnClose.SetBounds(12, 10, 100, 30);
       BtnClose.Cancel := True;

       if AEditable then
       begin
         BtnClose.Caption := 'Cancel';
         BtnClose.ModalResult := mrCancel;

         BtnOK := TButton.Create(Dlg);
         BtnOK.Parent := Bar;
         BtnOK.Anchors := [akLeft, akTop];
         BtnOK.SetBounds(120, 10, 100, 30);
         BtnOK.Caption := 'Save';
         BtnOK.ModalResult := mrOK;
         BtnOK.Default := True;
       end
       else
       begin
         BtnClose.Caption := 'Close';
         BtnClose.ModalResult := mrCancel;
       end;

       Mem := TMemo.Create(Dlg);
       Mem.Parent := Dlg;
       Mem.Align := alClient;
       Mem.ScrollBars := ssBoth;
       Mem.WordWrap := False;
       Mem.Font.Name := 'Courier New';
       Mem.Font.Height := -13;
       Mem.ReadOnly := not AEditable;
       Mem.Lines.Text := AText;

       if Dlg.ShowModal = mrOK then
       begin
         ANewText := Mem.Lines.Text;
         Result := True;
       end;
     finally
       Dlg.Free;
     end;
end;

procedure TMainForm.ViewCellContentMnuClick(Sender: TObject);
var
  Fld: TField;
  DS: TDataSet;
  newText: String;
  editable: Boolean;
begin
     Fld := ScriptGrid.SelectedField;
     if Fld = nil then
     begin
       ShowMessage('No cell selected.');
       Exit;
     end;

     editable := ResultsetEditableMnu.Checked and not Fld.ReadOnly;
     if not ShowCellContent('View Content - ' + Fld.FieldName, Fld.AsString,
          editable, newText) then
       Exit;

     { OK was pressed and the field is editable: write the change back. }
     DS := Fld.DataSet;
     try
       DS.Edit;
       Fld.AsString := newText;
       DS.Post;
     except
       on E: Exception do
         ShowMessage('Could not save changes: ' + E.Message);
     end;
end;

procedure TMainForm.ScriptSQLEditResize(Sender: TObject);
begin
    ScriptSQLHeightUpDown.Position := ScriptSQLEdit.Height;
    ScriptSQLHeightEdt.Text := InttoStr(ScriptSQLEdit.Height);
end;

procedure TMainForm.ScriptSQLHeightEdtChange(Sender: TObject);
var
   IntHeight: Integer;
   WindowHeight: Integer;
begin
     WindowHeight := Self.Height - 330;
     if (ScriptSQLHeightEdt.Text = '') then
       IntHeight := 180
     else if (StrtoInt(ScriptSQLHeightEdt.Text) < 50) then
       exit
     else if (StrtoInt(ScriptSQLHeightEdt.Text) > WindowHeight) then
       IntHeight :=  WindowHeight
     else
       IntHeight := StrtoInt(ScriptSQLHeightEdt.Text);
     ScriptSQLHeightUpDown.Position := IntHeight;
     ScriptSQLEdit.Height := IntHeight;
end;

procedure TMainForm.ScriptSQLHeightUpDownClick(Sender: TObject;
  Button: TUDBtnType);
begin
     ScriptSQLHeightEdt.Text := InttoStr(ScriptSQLHeightUpDown.Position);
     ScriptSQLEdit.Height := ScriptSQLHeightUpDown.Position;
end;

procedure TMainForm.SetupGridDrawCell(Sender: TObject; aCol, aRow: Integer;
  aRect: TRect; aState: TGridDrawState);
var
  AGrid : TStringGrid;
begin
   if ARow <> 0 then
   begin
     AGrid:=TStringGrid(Sender);

     if gdFixed in aState then //if is fixed use the clBtnFace color
        AGrid.Canvas.Brush.Color := clBtnFace
     else
     if gdSelected in aState then //if is selected use the clAqua color
     begin
          AGrid.Canvas.Brush.Color := clAqua;
          AGrid.Canvas.Font.Color := clBlack;
     end
     else
     begin
          AGrid.Canvas.Brush.Color := clWindow;
          AGrid.Canvas.Font.Color := clWindowText;
     end;

     AGrid.Canvas.FillRect(aRect);
     AGrid.Canvas.TextOut(aRect.Left + 2, aRect.Top + 2, AGrid.Cells[ACol, ARow]);
   end;

end;

procedure TMainForm.SpeedButton1Click(Sender: TObject);
begin
  showmessage('Use in SQL [@FIELDS] as placeholder for fields. Use these fields if you are not comparing "*" in your SQL.');
end;

procedure TMainForm.TabControl1Change(Sender: TObject);
begin
      { Guard against re-entrancy while add/remove reshapes the tab set. }
      if FUpdatingScriptTabs then
        Exit;
      SaveCurrentScriptText;
      LoadCurrentScriptTab;
end;

{ Rename the active tab, giving it a custom name (blank restores the default). }
procedure TMainForm.RenameTabBtnClick(Sender: TObject);
var
  idx, id: Integer;
  newName: String;
  INI: TINIFile;
begin
      idx := TabControl1.TabIndex;
      if (idx < 0) or (idx >= TabControl1.Tabs.Count) then
        Exit;
      id := ScriptTabIDAt(idx);
      newName := TabControl1.Tabs[idx];
      if not InputQuery('Rename Tab', 'Tab name (leave blank for default):', newName) then
        Exit;

      INI := TINIFile.Create(GetAppConfigFile(False));
      try
        if Trim(newName) = '' then
          INI.DeleteKey('SCRIPTNAMES', IntToStr(id))
        else
          INI.WriteString('SCRIPTNAMES', IntToStr(id), newName);
      finally
        INI.Free;
      end;

      FUpdatingScriptTabs := True;
      try
        RenumberScriptTabCaptions;
      finally
        FUpdatingScriptTabs := False;
      end;
end;

{ Returns the stable ID stored in the currently active tab, or -1 if none. }
function TMainForm.CurrentScriptTabID: Integer;
begin
      Result := ScriptTabIDAt(TabControl1.TabIndex);
end;

{ Returns the stable ID for the tab at AIndex, or -1 if invalid.
  Uses our own parallel list because TTabControl.Tabs.Objects[] is managed
  internally by the widget and cannot be used to carry application data. }
function TMainForm.ScriptTabIDAt(AIndex: Integer): Integer;
begin
      if Assigned(FScriptTabIDs) and (AIndex >= 0) and (AIndex < FScriptTabIDs.Count) then
        Result := PtrInt(FScriptTabIDs[AIndex])
      else
        Result := -1;
end;

{ Appends a tab with the given stable ID, keeping the ID list in lockstep. }
procedure TMainForm.AddScriptTab(AID: Integer; const ACaption: String);
begin
      if not Assigned(FScriptTabIDs) then
        FScriptTabIDs := TList.Create;
      TabControl1.Tabs.Add(ACaption);
      FScriptTabIDs.Add(Pointer(PtrInt(AID)));
end;

{ Creates the TSQLQuery / TDataSource pair for a tab ID if not already present.
  ID 0 and 1 exist at design time in DataForm; higher IDs are created here.
  Uses only cross-platform sqldb/DB classes so it behaves the same on Linux. }
procedure TMainForm.EnsureScriptDataComponents(AID: Integer);
var
  Q: TSQLQuery;
  S: TDataSource;
  QName, SName: String;
begin
      QName := 'ScriptQuery' + IntToStr(AID);
      SName := 'ScriptQuerySource' + IntToStr(AID);
      if DataForm.FindComponent(QName) = nil then
      begin
        Q := TSQLQuery.Create(DataForm);
        Q.Name := QName;
        Q.Database := DataForm.FromConnection;
        Q.Transaction := DataForm.FromTransaction;
        Q.PacketRecords := -1;
        Q.Options := [sqoKeepOpenOnCommit, sqoAutoApplyUpdates, sqoAutoCommit];
      end;
      if DataForm.FindComponent(SName) = nil then
      begin
        S := TDataSource.Create(DataForm);
        S.Name := SName;
        S.DataSet := TSQLQuery(DataForm.FindComponent(QName));
      end;
end;

{ Returns the TSQLQuery backing the active tab (nil if unavailable). }
function TMainForm.CurrentScriptQuery: TSQLQuery;
var
  C: TComponent;
begin
      Result := nil;
      C := DataForm.FindComponent('ScriptQuery' + IntToStr(CurrentScriptTabID));
      if C is TSQLQuery then
        Result := TSQLQuery(C);
end;

{ Points the result grid, navigator and row-count label at the active tab. }
procedure TMainForm.BindScriptGridToCurrentTab;
var
  ID: Integer;
  Q, S: TComponent;
begin
      ID := CurrentScriptTabID;
      Q := DataForm.FindComponent('ScriptQuery' + IntToStr(ID));
      S := DataForm.FindComponent('ScriptQuerySource' + IntToStr(ID));
      if S is TDataSource then
      begin
        ScriptGrid.DataSource := TDataSource(S);
        DBNavigator2.DataSource := TDataSource(S);
      end;
      if (Q is TSQLQuery) and TSQLQuery(Q).Active then
        RowsCountLabel.Caption := IntToStr(TSQLQuery(Q).RecordCount)
      else
        RowsCountLabel.Caption := '0';
end;

{ Persists the editor text of the tab currently held in the editor. }
procedure TMainForm.SaveCurrentScriptText;
var
  INI: TINIFile;
begin
      if PreviousScriptsTab < 0 then
        Exit;
      INI := TINIFile.Create(GetAppConfigFile(False));
      try
        INI.WriteString('SCRIPTS', 'SQL' + IntToStr(PreviousScriptsTab),
          EncodeStringBase64(ScriptSQLEdit.Text));
      finally
        INI.Free;
      end;
end;

{ Loads the active tab's saved text into the editor and rebinds the grid. }
procedure TMainForm.LoadCurrentScriptTab;
var
  INI: TINIFile;
  ID: Integer;
begin
      ID := CurrentScriptTabID;
      INI := TINIFile.Create(GetAppConfigFile(False));
      try
        ScriptSQLEdit.Text := DecodeStringBase64(INI.ReadString('SCRIPTS', 'SQL' + IntToStr(ID), ''));
      finally
        INI.Free;
      end;
      BindScriptGridToCurrentTab;
      PreviousScriptsTab := ID;
end;

{ Refreshes tab captions while preserving their stable IDs. A tab shows its
  custom name (stored per ID in the SCRIPTNAMES section) if one was set,
  otherwise it falls back to the default SQL1..SQLn numbering by position. }
procedure TMainForm.RenumberScriptTabCaptions;
var
  i, id: Integer;
  INI: TINIFile;
  nm: String;
begin
      INI := TINIFile.Create(GetAppConfigFile(False));
      try
        for i := 0 to TabControl1.Tabs.Count - 1 do
        begin
          id := ScriptTabIDAt(i);
          nm := INI.ReadString('SCRIPTNAMES', IntToStr(id), '');
          if Trim(nm) = '' then
            nm := 'SQL' + IntToStr(i + 1);
          TabControl1.Tabs.Strings[i] := nm;
        end;
      finally
        INI.Free;
      end;
end;

{ Builds the tab set from saved config (or the default two tabs on first run). }
procedure TMainForm.InitScriptTabs;
var
  INI: TINIFile;
  IDList: TStringList;
  i, id, activeIdx: Integer;
  saved: String;
begin
      if not Assigned(FScriptTabIDs) then
        FScriptTabIDs := TList.Create;
      INI := TINIFile.Create(GetAppConfigFile(False));
      IDList := TStringList.Create;
      try
        saved := INI.ReadString('SCRIPTS', 'TabIDList', '');
        if Trim(saved) = '' then
          saved := '0,1';                 { legacy / first run: the two design-time tabs }
        IDList.CommaText := saved;
        NextScriptTabID := INI.ReadInteger('SCRIPTS', 'NextTabID', 0);

        FUpdatingScriptTabs := True;
        try
          TabControl1.Tabs.Clear;
          FScriptTabIDs.Clear;
          for i := 0 to IDList.Count - 1 do
          begin
            id := StrToIntDef(IDList[i], -1);
            if id < 0 then
              Continue;
            EnsureScriptDataComponents(id);
            AddScriptTab(id, 'SQL' + IntToStr(TabControl1.Tabs.Count + 1));
            if id >= NextScriptTabID then
              NextScriptTabID := id + 1;   { keep the counter ahead of every used ID }
          end;
          if TabControl1.Tabs.Count = 0 then
          begin
            EnsureScriptDataComponents(0);
            AddScriptTab(0, 'SQL1');
            if NextScriptTabID < 1 then
              NextScriptTabID := 1;
          end;
          { Apply any custom tab names saved by the user. }
          RenumberScriptTabCaptions;
          activeIdx := INI.ReadInteger('SCRIPTS', 'ActiveTab', 0);
          if activeIdx >= TabControl1.Tabs.Count then
            activeIdx := 0;
          if activeIdx < 0 then
            activeIdx := 0;
          TabControl1.TabIndex := activeIdx;
        finally
          FUpdatingScriptTabs := False;
        end;
      finally
        IDList.Free;
        INI.Free;
      end;

      { Prime PreviousScriptsTab so the first tab switch saves to the right key. }
      PreviousScriptsTab := CurrentScriptTabID;
      LoadCurrentScriptTab;
end;

{ Writes the current tab layout and active tab index to the config file. }
procedure TMainForm.SaveScriptTabsConfig;
var
  INI: TINIFile;
  IDList: TStringList;
  i: Integer;
begin
      INI := TINIFile.Create(GetAppConfigFile(False));
      IDList := TStringList.Create;
      try
        for i := 0 to TabControl1.Tabs.Count - 1 do
          IDList.Add(IntToStr(ScriptTabIDAt(i)));
        INI.WriteString('SCRIPTS', 'TabIDList', IDList.CommaText);
        INI.WriteInteger('SCRIPTS', 'NextTabID', NextScriptTabID);
        INI.WriteInteger('SCRIPTS', 'ActiveTab', TabControl1.TabIndex);
      finally
        IDList.Free;
        INI.Free;
      end;
end;

procedure TMainForm.AddTabBtnClick(Sender: TObject);
var
  NewID: Integer;
  INI: TINIFile;
begin
      { Persist the tab we're leaving before switching to the new one. }
      SaveCurrentScriptText;

      NewID := NextScriptTabID;
      Inc(NextScriptTabID);
      EnsureScriptDataComponents(NewID);

      { If a database is already connected, wire the new query to it. }
      if isDBConnected then
        TSQLQuery(DataForm.FindComponent('ScriptQuery' + IntToStr(NewID))).SQLConnection := CurrentFromConnection;

      { Start the new tab with an empty script. }
      INI := TINIFile.Create(GetAppConfigFile(False));
      try
        INI.DeleteKey('SCRIPTS', 'SQL' + IntToStr(NewID));
      finally
        INI.Free;
      end;

      FUpdatingScriptTabs := True;
      try
        AddScriptTab(NewID, 'SQL' + IntToStr(TabControl1.Tabs.Count + 1));
        RenumberScriptTabCaptions;
        TabControl1.TabIndex := TabControl1.Tabs.Count - 1;
      finally
        FUpdatingScriptTabs := False;
      end;

      LoadCurrentScriptTab;
      SaveScriptTabsConfig;
end;

procedure TMainForm.RemoveTabBtnClick(Sender: TObject);
var
  RemID, RemIndex, NewIndex: Integer;
  INI: TINIFile;
  Q, S: TComponent;
begin
      if TabControl1.Tabs.Count <= 1 then
      begin
        ShowMessage('At least one query tab must remain.');
        Exit;
      end;

      RemIndex := TabControl1.TabIndex;
      RemID := CurrentScriptTabID;
      if MessageDlg('Remove tab "' + TabControl1.Tabs[RemIndex] + '"?',
           mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
        Exit;

      { Remove the tab and select a neighbour before freeing its data objects. }
      FUpdatingScriptTabs := True;
      try
        TabControl1.Tabs.Delete(RemIndex);
        FScriptTabIDs.Delete(RemIndex);
        NewIndex := RemIndex;
        if NewIndex >= TabControl1.Tabs.Count then
          NewIndex := TabControl1.Tabs.Count - 1;
        RenumberScriptTabCaptions;
        TabControl1.TabIndex := NewIndex;
      finally
        FUpdatingScriptTabs := False;
      end;

      { The removed tab is gone; do not let SaveCurrentScriptText target it. }
      PreviousScriptsTab := CurrentScriptTabID;
      LoadCurrentScriptTab;   { rebinds grid to the surviving tab first }

      { Now the grid no longer references the removed tab's data source. }
      S := DataForm.FindComponent('ScriptQuerySource' + IntToStr(RemID));
      if S <> nil then
        S.Free;
      Q := DataForm.FindComponent('ScriptQuery' + IntToStr(RemID));
      if Q is TSQLQuery then
      begin
        TSQLQuery(Q).Close;
        Q.Free;
      end;

      INI := TINIFile.Create(GetAppConfigFile(False));
      try
        INI.DeleteKey('SCRIPTS', 'SQL' + IntToStr(RemID));
        INI.DeleteKey('SCRIPTNAMES', IntToStr(RemID));
      finally
        INI.Free;
      end;

      SaveScriptTabsConfig;
end;

procedure TMainForm.TablesDirectoryBtnClick(Sender: TObject);
begin
      TablesDirectoryMenuItem.Click;
end;

procedure TMainForm.TablesDirectoryMenuItemClick(Sender: TObject);
begin
      TablesDirectoryForm.TargetEdit := MainForm.ScriptSQLEdit;
      TablesDirectoryForm.showmodal;
end;

procedure TMainForm.TabSheetCompareDBsExit(Sender: TObject);
begin
      dataform.FromQuery1.close;
      dataform.ToQuery1.close;
end;

procedure TMainForm.XMLToCSVConvertBtnClick(Sender: TObject);
var
  Doc: TXMLDocument;
  Child, Child2: TDOMNode;
  j, j2: Integer;
  TempField: TField;
  Col: TColumn;
  S: String;
begin
          OpenDialog1.FilterIndex := 3;
          Opendialog1.DefaultExt := '.csv';
          if Opendialog1.Execute then
          begin
            try
              ReadXMLFile(Doc, OpenDialog1.filename);
              LogMemo.Lines.Clear;
              // using FirstChild and NextSibling properties
              Child := Doc.DocumentElement.FirstChild;
              while Assigned(Child) do
              begin
     //           LogMemo.Lines.Add(Child.NodeName);
                // using ChildNodes method
                S := '';
                with Child.FirstChild do
                begin
                    with ChildNodes do
                    begin
                         for j2 := 0 to (Count - 1) do
                         begin
                              If S = '' then
                                 S := '"' + Item[j2].NodeName + '"'
                              else
                                S := S + ',"' + Item[j2].NodeName + '"'
                         end;
                    end;
                end;
                LogMemo.Lines.Add(S);

                with Child.ChildNodes do
                try
                  for j := 0 to (Count - 1) do
                  begin
//                    LogMemo.Lines.Add(Item[j].NodeName);
                    with Item[j].ChildNodes do
                    begin
                         S := '';
                         for j2 := 0 to (Count - 1) do
                         begin
                              If S = '' then
                                 S := '"' + RemoveCRLF(Item[j2].TextContent) + '"'
                              else
                                S := S + ',"' + RemoveCRLF(Item[j2].TextContent) + '"'
//                                LogMemo.Lines.Add(Item[j2].NodeName + ': ' + Item[j2].TextContent);
                         end;
                         LogMemo.Lines.Add(S);
                    end;
                  end;
                finally
                  Free;
                end;
                Child := Child.NextSibling;
              end;
            finally
              Doc.Free;
            end;

          end;
end;

procedure TMainForm.OpenProjectBtnClick(Sender: TObject);
begin
      if isDBConnected() = False then
      begin
        showmessage('Connect to SQL server first');
        exit;
      end;
      OpenDialog1.FilterIndex := 2;
      OpenDialog1.DefaultExt := '.csv';
      if Opendialog1.Execute then
      begin
           SetupGrid.LoadFromCSVFile(OpenDialog1.FileName);
           OpenProjectBtn.Hint := OpenDialog1.FileName;
           OpenProjectBtn.ShowHint := True;
           if LoadPrimaryTable = false then
           begin
             showmessage('No primary row found.');
           end;
      end;
end;

function TMainForm.LoadPrimaryTable(): Boolean;
var
          I: Integer;
          Found: Boolean;
begin
      Found := false;
      for I := 0 to SetupGrid.RowCount - 1 do
      begin
           If SetupGrid.Cells[0,I] = 'Primary' then
           begin
             PrimaryTableNameEdt.Text := SetupGrid.Cells[3,I];
             PrimaryColumnEdt.Text := SetupGrid.Cells[4,I];
             Dataform.ColumnsQuery2 := LoadTableColumnsSQLQuery(Dataform.ColumnsQuery2, PrimaryTableNameEdt.Text);
             Found := true;
           end;
      end;
      LoadPrimaryTable := Found;
end;

procedure TMainForm.SaveProjectBtnClick(Sender: TObject);
begin
     SaveDialog1.FilterIndex := 2;
     SaveDialog1.DefaultExt := '.csv';
     SaveDialog1.FileName := OpenProjectBtn.Hint;
     if Savedialog1.Execute then
     begin
          SetupGrid.SaveToCSVFile(SaveDialog1.FileName);
     end;
end;

procedure TMainForm.SetupGridClick(Sender: TObject);
begin
     SetupGridSelectedRow := SetupGrid.Row;
end;

procedure TMainForm.TableListClick(Sender: TObject);
begin
      Dataform.ColumnsQuery1 := LoadTableColumnsSQLQuery(Dataform.ColumnsQuery1, TableList.Items[TableList.ItemIndex]);
end;

procedure TMainForm.LoadTablesBtnClick(Sender: TObject);
begin
     LoadDBTables();
end;

procedure TMainForm.AddLinkedColumnBtnClick(Sender: TObject);
begin
      if FieldSelectList.ItemIndex = -1 then
      begin
        showmessage('Select CSV column');
        exit;
      end;
      if PrimaryColumnsList.ItemIndex = -1 then
      begin
        showmessage('Select Primary column');
        exit;
      end;
      if TableList.ItemIndex = -1 then
      begin
        showmessage('Select Link Table');
        exit;
      end;
      if ColumnsList.ItemIndex = -1 then
      begin
        showmessage('Select Link Table Column');
        exit;
      end;
      SetupGrid.RowCount := SetupGrid.RowCount + 1;
      SetupGrid.Cells[0,SetupGrid.RowCount - 1] := 'Linked';
      SetupGrid.Cells[1,SetupGrid.RowCount - 1] := FieldSelectList.Items[FieldSelectList.ItemIndex];
      SetupGrid.Cells[2,SetupGrid.RowCount - 1] := PrimaryColumnsList.Items[PrimaryColumnsList.ItemIndex];
      SetupGrid.Cells[3,SetupGrid.RowCount - 1] := TableList.Items[TableList.ItemIndex];
      SetupGrid.Cells[4,SetupGrid.RowCount - 1] := ColumnsList.Items[ColumnsList.ItemIndex];
end;

procedure TMainForm.FormClose(Sender: TObject; var CloseAction: TCloseAction);
var
        ConfigFilePath :String;
        INI: TINIFile;
        ScriptIDList: TStringList;
        i: Integer;
begin
      CloseConnections();

      ConfigFilePath := GetAppConfigFile(False);
      INI := TINIFile.Create(ConfigFilePath);
      try
        INI.WriteString('DB','FromUserName',FromUserName.Text);
        INI.WriteString('DB','FromPassword',encrypt(FromPassword.Text));
        INI.WriteString('DB','FromServerName',FromServerName.Text);
        INI.WriteString('DB','FromPort',FromPort.Text);
        If SQLTypeSelect.ItemIndex <> -1 then
          INI.WriteInteger('DB','SQLType',SQLTypeSelect.ItemIndex);
        If LastFromDB <> -1 then
          INI.WriteInteger('DB','FromDatabase',LastFromDB);
        INI.WriteString('COMPARE','ToTableName',ToTableName.Text);
        INI.WriteString('COMPARE','FromUniqueField',FromUniqueField.Text);
        INI.WriteString('COMPARE','FromSQLEdit',EncodeStringBase64(FromSQLEdit.Text));
        INI.WriteString('COMPARE','ToSQLEdit',EncodeStringBase64(ToSQLEdit.Text));
        INI.WriteString('COMPARE','FromFieldsEdit',FromFieldsEdit.Text);
        INI.WriteString('COMPARE','ToFieldsEdit',ToFieldsEdit.Text);
        INI.WriteString('COMPARE','ToUserName',ToUserName.Text);
        INI.WriteString('COMPARE','ToPassword',encrypt(ToPassword.Text));
        INI.WriteString('COMPARE','ToServerName',ToServerName.Text);
        INI.WriteString('COMPARE','ToPort',ToPort.Text);
        INI.WriteString('COMPARE','ToDatabase',ToDatabase.Text);
        INI.WriteString('FINDANDREPLACE','Find',FindEdt.Text);
        INI.WriteString('FINDANDREPLACE','ReplaceWith',ReplaceWithEdt.Text);
        INI.WriteString('FINDANDREPLACE','Prefix',PrefixEdt.Text);
        { Save the active tab's editor text (keyed by its stable ID) and the
          full tab layout so the tabs are restored on the next launch. }
        INI.WriteString('SCRIPTS','SQL' + InttoStr(CurrentScriptTabID),EncodeStringBase64(ScriptSQLEdit.Text));
        ScriptIDList := TStringList.Create;
        try
          for i := 0 to TabControl1.Tabs.Count - 1 do
            ScriptIDList.Add(IntToStr(ScriptTabIDAt(i)));
          INI.WriteString('SCRIPTS','TabIDList',ScriptIDList.CommaText);
        finally
          ScriptIDList.Free;
        end;
        INI.WriteInteger('SCRIPTS','NextTabID',NextScriptTabID);
        INI.WriteInteger('SCRIPTS','ActiveTab',TabControl1.TabIndex);
        INI.WriteInteger('FORM','PageControl1',Pagecontrol1.TabIndex);
      finally
        INI.Free;
      end;
end;

procedure TMainForm.GenerateQueriesBtnClick(Sender: TObject);
var
         button: TControl;
         lowerLeft: TPoint;
begin
      if Sender is TControl then
      begin
        button := TControl(Sender);
        lowerLeft := Point(0, button.Height);
        lowerLeft := button.ClientToScreen(lowerLeft);
        CreateQueriesPopup.Popup(lowerLeft.X, lowerLeft.Y);
      end;
end;

procedure TMainForm.GenerateInsertfromResultsetMNUClick(Sender: TObject);
var
          I,ProgressI:Integer;
          FieldsString,ValuesString,QueryString:WideString;
          tempQueryString: WideString;
          ScriptQuery: TSQLQuery;
begin
      if (isDBConnected = False) then
      begin
        showmessage('Connect to SQL server first!');
        exit;
      end;
      if POS(ScriptTableName.Text,ScriptSQLEdit.Text) = 0 then
      begin
        showmessage('Table name must be present in Query');
        exit;
      end;
      ScriptSQL.Clear;
      FieldsString := '';
      ValuesString := '';
      ScriptQuery := CurrentScriptQuery;
      if ScriptQuery = nil then
      begin
        ShowMessage('No active query tab.');
        Exit;
      end;

      ProgressBar1.Max := ScriptQuery.RecordCount;
      ProgressBar1.Position := 0;
      ScriptQuery.First;
      ScriptQuery.DisableControls;
      while not ScriptQuery.EOF do
      begin
           ProgressBar1.StepIt;
           Application.processMessages;
           for I := 0 to ScriptQuery.Fields.Count - 1 do
          begin
            if FieldsString = '' then
            begin
              FieldsString := ScriptQuery.Fields[I].FieldName;
              ValuesString := ConvertFieldtoSQLString(ScriptQuery.Fields[I]);
            end
            else
            begin
              FieldsString := FieldsString + ',' + ScriptQuery.Fields[I].FieldName;
              ValuesString := ValuesString + ',' + ConvertFieldtoSQLString(ScriptQuery.Fields[I]);
            end;
          end;
          QueryString := 'insert into ' + ScriptTableName.Text + ' (' + FieldsString + ') Values (' + ValuesString + ');' + #13#10;
          tempQueryString := tempQueryString + QueryString;
          FieldsString := '';
          ValuesString := '';
          ScriptQuery.Next;
      end;
      ScriptSQL.Lines.Clear;
      ScriptSQL.Lines.Add(tempQueryString);
      ScriptQuery.EnableControls;
      showmessage('Finished');
end;

procedure TMainForm.GenerateInsertsFromAllCSVRecordsMNUClick(Sender: TObject);
var
          QueryString: String;
          I: integer;
begin
      if isDBConnected = False then
      begin
        showmessage('Connect from database first');
        exit;
      end;
      if Dataform.CSVDataSet.Active = False then
      begin
        showmessage('Load CSV File First first');
        exit;
      end;
      Dataform.CSVDataset.First;
      Dataform.CSVDataset.DisableControls;
      ProgressBar1.Max := Dataform.CSVDataset.RecordCount;
      ProgressBar1.Position := 0;
      LogMemo.Clear;
      while not Dataform.CSVDataset.EOF do
      begin
           ProgressBar1.StepIt;
           Application.processMessages;
           FieldsString := '';
           ValuesString := '';
           QueryString := GenerateQueryLine('Insert');
           LogMemo.Lines.Add(QueryString);
           Dataform.CSVDataset.Next;
      end;
      Dataform.CSVDataset.EnableControls;
      Dataform.FromQuery1.Close;
end;

procedure TMainForm.GenerateInsertsfromPrimaryCSVFieldNotFoundMNUClick(
  Sender: TObject);
var
          Found: boolean;
          PrimaryCSVColumnStr, PrimaryKeyStr, PrimaryTableNameStr, PrimaryColumnStr: String;
          I: Integer;
          QueryString: String;
begin
      if isDBConnected = False then
      begin
        showmessage('Connect from database first');
        exit;
      end;
      if Dataform.CSVDataSet.Active = False then
      begin
        showmessage('Load CSV File First first');
        exit;
      end;
      Found := false;
      for I := 0 to SetupGrid.RowCount - 1 do
      begin
           If SetupGrid.Cells[0,I] = 'Primary' then
           begin
             PrimaryCSVColumnStr := SetupGrid.Cells[1,I];
             PrimaryKeyStr := SetupGrid.Cells[2,I];
             PrimaryTableNameStr := SetupGrid.Cells[3,I];
             PrimaryColumnStr := SetupGrid.Cells[4,I];
             Found := true;
           end;
      end;
      If Found = false then
      begin
        showmessage('Primary setup entry not found');
        exit;
      end;
      Dataform.CSVDataset.First;
      Dataform.CSVDataset.DisableControls;
      ProgressBar1.Max := Dataform.CSVDataset.RecordCount;
      ProgressBar1.Position := 0;
      LogMemo.Clear;
      while not Dataform.CSVDataset.EOF do
      begin
           ProgressBar1.StepIt;
           Application.processMessages;
           Dataform.FromQuery1.Close;
           with Dataform.FromQuery1.SQL do
           begin
             Clear;
             Add('select ' + PrimaryColumnStr + ' from ' + PrimaryTableNameStr);
             Add('where ' + PrimaryColumnStr + ' = ''' + FixSQLString(Dataform.CSVDataset.FieldByName(PrimaryCSVColumnStr).asString) + '''');
           end;
           try
           Dataform.FromQuery1.Open;
           except
                 on E : Exception do
                 begin
                    ShowMessage(E.ClassName + ' ' + E.Message + ' Error in Test');
                    exit;
                 end;
           end;
           If Dataform.FromQuery1.RecordCount = 0 then
           begin
                FieldsString := '';
                ValuesString := '';
                QueryString := GenerateQueryLine('Insert');
                LogMemo.Lines.Add(QueryString);
           end;
           Dataform.CSVDataset.Next;
      end;
      Dataform.CSVDataset.EnableControls;
end;

procedure TMainForm.GenerateUpdatesfromallCSVrecordsMNUClick(Sender: TObject);
var
          QueryString: String;
          I: integer;
begin
      if isDBConnected = False then
      begin
        showmessage('Connect from database first');
        exit;
      end;
      if Dataform.CSVDataSet.Active = False then
      begin
        showmessage('Load CSV File First first');
        exit;
      end;
      Dataform.CSVDataset.First;
      Dataform.CSVDataset.DisableControls;
      ProgressBar1.Max := Dataform.CSVDataset.RecordCount;
      ProgressBar1.Position := 0;
      LogMemo.Clear;
      while not Dataform.CSVDataset.EOF do
      begin
           ProgressBar1.StepIt;
           Application.processMessages;
           FieldsString := '';
           ValuesString := '';
           QueryString := GenerateQueryLine('Update');
           LogMemo.Lines.Add(QueryString);
           Dataform.CSVDataset.Next;
      end;
      Dataform.CSVDataset.EnableControls;
      Dataform.FromQuery1.Close;
end;

procedure TMainForm.GenerateUpdatesfromFoundMNUClick(Sender: TObject);
var
          QueryString: String;
          PrimaryCSVColumnStr, PrimaryKeyStr, PrimaryTableNameStr, PrimaryColumnStr: String;
          Found: boolean;
          I: integer;
begin
      if isDBConnected = False then
      begin
        showmessage('Connect from database first');
        exit;
      end;
      if Dataform.CSVDataSet.Active = False then
      begin
        showmessage('Load CSV File First first');
        exit;
      end;
      Found := false;
      for I := 0 to SetupGrid.RowCount - 1 do
      begin
           If SetupGrid.Cells[0,I] = 'Primary' then
           begin
             PrimaryCSVColumnStr := SetupGrid.Cells[1,I];
             PrimaryKeyStr := SetupGrid.Cells[2,I];
             PrimaryTableNameStr := SetupGrid.Cells[3,I];
             PrimaryColumnStr := SetupGrid.Cells[4,I];
             Found := true;
           end;
      end;
      If Found = false then
      begin
        showmessage('Primary setup entry not found');
        exit;
      end;
      Dataform.CSVDataset.First;
      Dataform.CSVDataset.DisableControls;
      ProgressBar1.Max := Dataform.CSVDataset.RecordCount;
      ProgressBar1.Position := 0;
      LogMemo.Clear;
      while not Dataform.CSVDataset.EOF do
      begin
           ProgressBar1.StepIt;
           Application.processMessages;
           Dataform.FromQuery1.Close;
           with Dataform.FromQuery1.SQL do
           begin
             Clear;
             Add('select ' + PrimaryColumnStr + ' from ' + PrimaryTableNameStr);
             Add('where ' + PrimaryColumnStr + ' = ''' + FixSQLString(Dataform.CSVDataset.FieldByName(PrimaryCSVColumnStr).asString) + '''');
           end;
           try
           Dataform.FromQuery1.Open;
           except
                 on E : Exception do
                 begin
                    ShowMessage(E.ClassName + ' ' + E.Message + ' Error in Test');
                    exit;
                 end;
           end;
           If Dataform.FromQuery1.RecordCount = 1 then
           begin
                FieldsString := '';
                ValuesString := '';
                QueryString := GenerateQueryLine('Update');
                LogMemo.Lines.Add(QueryString);
           end;
           Dataform.CSVDataset.Next;
      end;
      Dataform.CSVDataset.EnableControls;
      Dataform.FromQuery1.Close;
end;

procedure TMainForm.GenerateUpdatesfromResultsetMNUClick(Sender: TObject);
var
          I,ProgressI:Integer;
          FieldsString,KeyColumnName, KeyColumnValue,QueryString:WideString;
          tempQueryString: WideString;
          ScriptQuery: TSQLQuery;
begin
      if isDBConnected = False then
      begin
        showmessage('Connect to SQL server first!');
        exit;
      end;
      if POS(ScriptTableName.Text,ScriptSQLEdit.Text) = 0 then
      begin
        showmessage('Table name must be present in Query');
        exit;
      end;
      ScriptSQL.Clear;
      FieldsString := '';
      KeyColumnName := getTablePrimaryKey(ScriptTableName.Text);
      KeyColumnValue := '';

      ScriptQuery := CurrentScriptQuery;
      if ScriptQuery = nil then
      begin
        ShowMessage('No active query tab.');
        Exit;
      end;

      ProgressBar1.Max := ScriptQuery.RecordCount;
      ProgressBar1.Position := 0;
      ScriptQuery.First;
      ScriptQuery.DisableControls;
      while not ScriptQuery.EOF do
      begin
           ProgressBar1.StepIt;
           Application.processMessages;
           for I := 0 to ScriptQuery.Fields.Count - 1 do
           begin
                If ScriptQuery.Fields[I].FieldName <> KeyColumnName then
                begin
                     if FieldsString = '' then
                        FieldsString := ScriptQuery.Fields[I].FieldName + ' = ' +  ConvertFieldtoSQLString(ScriptQuery.Fields[I])
                     else
                         FieldsString := FieldsString + ',' + ScriptQuery.Fields[I].FieldName + ' = ' +  ConvertFieldtoSQLString(ScriptQuery.Fields[I]);
                end
                else
                begin
                     KeyColumnValue := ConvertFieldtoSQLString(ScriptQuery.Fields[I]);
                end;
           end;
           if KeyColumnValue = '' then
           begin
             showmessage('Key Column ' + KeyColumnName + ' not found');
             ScriptQuery.EnableControls;
             exit;
           end;
           QueryString := 'update ' + ScriptTableName.Text + ' set ' + FieldsString + ' where ' + KeyColumnName + ' = ' + KeyColumnValue + ';' + #13#10;
          tempQueryString := tempQueryString + QueryString;
          FieldsString := '';
          ValuesString := '';
          ScriptQuery.Next;
      end;
      ScriptSQL.Lines.Clear;
      ScriptSQL.Lines.Add(tempQueryString);
      ScriptQuery.EnableControls;
      showmessage('Finished');
end;

function TMainForm.GenerateQueryLine(typestr: String): String;
var
          I: integer;
          KeyColumnName, TempValue: String;
begin
      for I := 0 to SetupGrid.RowCount - 1 do
      begin
           if SetupGrid.Cells[0,I] = 'Column' then
           begin
                if typestr = 'Insert' then
                begin
                     if FieldsString = '' then
                     begin
                          FieldsString := SetupGrid.Cells[2,I];
                          ValuesString := ConvertFieldtoSQLString(Dataform.CSVDataset.FieldByName(SetupGrid.Cells[1,I]));
                     end
                     else
                     begin
                          FieldsString := FieldsString + ',' + SetupGrid.Cells[2,I];
                          ValuesString := ValuesString + ',' + ConvertFieldtoSQLString(Dataform.CSVDataset.FieldByName(SetupGrid.Cells[1,I]));
                     end;
                end
                else
                begin
                     if FieldsString = '' then
                       FieldsString := SetupGrid.Cells[2,I] + ' = ' +  ConvertFieldtoSQLString(Dataform.CSVDataset.FieldByName(SetupGrid.Cells[1,I]))
                     else
                       FieldsString := FieldsString + ', ' + SetupGrid.Cells[2,I] + ' = ' + ConvertFieldtoSQLString(Dataform.CSVDataset.FieldByName(SetupGrid.Cells[1,I]));
                end;
           end;
           if SetupGrid.Cells[0,I] = 'Primary' then
           begin
                if typestr = 'Insert' then
                begin
                     CreateGUID(RecordGuid);
                     if FieldsString = '' then
                     begin
                          FieldsString := SetupGrid.Cells[2,I];
                          ValuesString := '''' + GuidtoString(RecordGuid) + '''';
                     end
                     else
                     begin
                          FieldsString := FieldsString + ',' + SetupGrid.Cells[2,I];
                          ValuesString := ValuesString + ',' + '''' + GuidtoString(RecordGuid) + '''';
                     end;
                end
                else
                begin
                     KeyColumnName := getTablePrimaryKey(SetupGrid.Cells[3,I]);
                     If KeyColumnName = 'Failed' then
                     begin
                          showmessage('Primary Key not found for Primary table ' + SetupGrid.Cells[3,I]);
                          exit;
                     end;
                     TempValue := 'select ' + KeyColumnName + ' from ' + SetupGrid.Cells[3,I] +
                     ' where ' + SetupGrid.Cells[4,I] + ' = ''' + Dataform.CSVDataset.FieldByName(SetupGrid.Cells[1,I]).asString + '''';
                     ValuesString := ' where ' + KeyColumnName + ' = (' + TempValue + ');'
                end;
           end;
           if SetupGrid.Cells[0,I] = 'Linked' then
           begin
                KeyColumnName := getTablePrimaryKey(SetupGrid.Cells[3,I]);
                If KeyColumnName = 'Failed' then
                begin
                  showmessage('Primary Key not found for linked table ' + SetupGrid.Cells[3,I]);
                  exit;
                end;
                if lowercase(Dataform.CSVDataset.FieldByName(SetupGrid.Cells[1,I]).asString) = 'null'   then
                   TempValue := 'null'
                else
                    TempValue := 'select ' + KeyColumnName + ' from ' + SetupGrid.Cells[3,I] +
                    ' where ' + SetupGrid.Cells[4,I] + ' = ''' + Dataform.CSVDataset.FieldByName(SetupGrid.Cells[1,I]).asString + '''';

                if (typestr = 'Insert') then
                begin
                     if FieldsString = '' then
                     begin
                          FieldsString := SetupGrid.Cells[2,I];
                          if TempValue = 'null' then
                             ValuesString := TempValue
                          else
                             ValuesString := '(' + TempValue + ')';
                     end
                     else
                     begin
                          FieldsString := FieldsString + ',' + SetupGrid.Cells[2,I];
                          if TempValue = 'null' then
                              ValuesString := ValuesString + ',' + TempValue
                          else
                              ValuesString := ValuesString + ',' + '(' + TempValue + ')';
                     end;
                end
                else
                begin
                     if FieldsString = '' then
                     begin
                        if TempValue = 'null' then
                           FieldsString := SetupGrid.Cells[2,I] + ' = ' +  TempValue
                        else
                           FieldsString := SetupGrid.Cells[2,I] + ' = ' +  '(' + TempValue + ')';
                     end
                     else
                     begin
                          if TempValue = 'null' then
                             FieldsString := FieldsString + ', ' + SetupGrid.Cells[2,I] + ' = ' + TempValue
                          else
                             FieldsString := FieldsString + ', ' + SetupGrid.Cells[2,I] + ' = ' + '(' + TempValue + ')';
                     end;
                end;
           end;
           if SetupGrid.Cells[0,I] = 'Value' then
           begin
                if pos('[NUM]',SetupGrid.Cells[1,I]) > 0 then
                begin
                     TempValue := stringReplace(SetupGrid.Cells[1,I],'[NUM]','',[rfReplaceAll, rfIgnoreCase]);
                end
                else  if pos('[FUNC]',SetupGrid.Cells[1,I]) > 0 then
                begin
                     TempValue := stringReplace(SetupGrid.Cells[1,I],'[FUNC]','',[rfReplaceAll, rfIgnoreCase]);
                end
                else
                begin
                     TempValue := '''' + SetupGrid.Cells[1,I] + '''';
                end;
                if typestr = 'Insert' then
                begin
                     if FieldsString = '' then
                     begin
                          FieldsString := SetupGrid.Cells[2,I];
                          ValuesString := TempValue;
                     end
                     else
                     begin
                          FieldsString := FieldsString + ',' + SetupGrid.Cells[2,I];
                          ValuesString := ValuesString + ',' + TempValue;
                     end;
                end
                else
                begin
                     if FieldsString = '' then
                       FieldsString := SetupGrid.Cells[2,I] + ' = ' + TempValue
                     else
                       FieldsString := FieldsString + ', ' + SetupGrid.Cells[2,I] + ' = ' + TempValue;
                end;
           end;
      end;
      if typestr = 'Insert' then
      begin
           GenerateQueryLine := 'insert into ' + PrimaryTableNameEdt.Text + ' (' + FieldsString + ') Values (' + ValuesString + ');';
      end
      else
      begin
           GenerateQueryLine := 'update ' + PrimaryTableNameEdt.Text + ' set ' + FieldsString + ValuesString;
      end;
end;

procedure TMainForm.ImportSaveLogMemoBtnClick(Sender: TObject);
begin
          SaveDialog1.FilterIndex := 2;
          SaveDialog1.DefaultExt := '.csv';
          if Savedialog1.Execute then
          begin
              LogMemo.Lines.SaveToFile(SaveDialog1.FileName);
          end;
end;

procedure TMainForm.LoadPrimaryColumnsBtnClick(Sender: TObject);
begin
      if PrimaryTableNameEdt.Text = '' then
      begin
        showmessage('Add primary table name');
        exit;
      end;
      Dataform.ColumnsQuery2 := LoadTableColumnsSQLQuery(Dataform.ColumnsQuery2, PrimaryTableNameEdt.Text);
end;

procedure TMainForm.DeleteSelectedRowBtnClick(Sender: TObject);
begin
      SetupGrid.DeleteRow(SetupGrid.Row);
end;

procedure TMainForm.FindRecordsBtnClick(Sender: TObject);
var
          RecordCountQueryStr: String;
begin
      if isDBConnected = False then
      begin
        showmessage('Connect database first');
        exit;
      end;
      If (OpenTableColumnQuery() <> true) then
      begin
           exit;
      end;
      ProgressBar1.Max := Dataform.TableandColumnsQuery.RecordCount;
      ProgressBar1.Position := 0;
      Dataform.TableandColumnsQuery.First;
      StopRunBool := false;
      CancelFindBtn.Visible := true;
      Dataform.TableandColumnsQuery.DisableControls;
      RecordsFoundMemo.Lines.Clear;
      RecordsFoundStrGrid.RowCount := 1;
      while not Dataform.TableandColumnsQuery.EOF do
      begin
        If (DBConnectionType = 'mssql') then
        begin
          RecordCountQueryStr := 'select [' + Dataform.TableandColumnsQuery.FieldByName('column_name').asString +
            '] from [' + Dataform.TableandColumnsQuery.FieldByName('table_name').asString +
            '] where [' + Dataform.TableandColumnsQuery.FieldByName('column_name').asString + '] like ''%' + FixSQLString(trim(FindEdt.Text)) +
            '%'';';
        end
        else If (DBConnectionType = 'mysql') then
        begin
          RecordCountQueryStr := 'select `' + Dataform.TableandColumnsQuery.FieldByName('column_name').asString +
            '` from ' + Dataform.TableandColumnsQuery.FieldByName('table_name').asString +
            ' where `' + Dataform.TableandColumnsQuery.FieldByName('column_name').asString + '` like ''%' + FixMySQLString(trim(FindEdt.Text)) +
            '%'';';
        end
        else If (DBConnectionType = 'sqlite') then
        begin
          RecordCountQueryStr := 'select "' + Dataform.TableandColumnsQuery.FieldByName('column_name').asString +
            '" from "' + Dataform.TableandColumnsQuery.FieldByName('table_name').asString +
            '" where "' + Dataform.TableandColumnsQuery.FieldByName('column_name').asString + '" like ''%' + FixSQLString(trim(FindEdt.Text)) +
            '%'';';
        end;
        try
          Dataform.TempQuery1.Close;
          Dataform.TempQuery1.SQL.Text := RecordCountQueryStr;
          Dataform.TempQuery1.Open;
        except
          on E : Exception do
          begin
            if ((Dataform.FromConnection.Connected) and (Pos('Error 20018', E.Message) > 0)) then
            begin
              Dataform.TableandColumnsQuery.Next;
              ProgressBar1.StepIt;
              Application.processMessages;
              Continue;
            end;
            RecordsFoundMemo.Lines.Add('Query failed: ' + E.Message);
            RecordsFoundMemo.Lines.Add(RecordCountQueryStr);
            exit;
          end;
        end;
        if (Dataform.tempQuery1.RecordCount > 0) then
        begin
          Dataform.tempQuery1.Last;
          RecordsFoundStrGrid.RowCount := RecordsFoundStrGrid.RowCount + 1;
          RecordsFoundStrGrid.Cells[0,RecordsFoundStrGrid.RowCount - 1] := Dataform.TableandColumnsQuery.FieldByName('table_name').asString;
          RecordsFoundStrGrid.Cells[1,RecordsFoundStrGrid.RowCount - 1] := Dataform.TableandColumnsQuery.FieldByName('column_name').asString;
          RecordsFoundStrGrid.Cells[2,RecordsFoundStrGrid.RowCount - 1] := InttoStr(Dataform.tempQuery1.RecordCount);
          If (DBConnectionType = 'mssql') then
          begin
            RecordsFoundMemo.Lines.Add('select * from [' + Dataform.TableandColumnsQuery.FieldByName('table_name').asString +
            '] where [' + Dataform.TableandColumnsQuery.FieldByName('column_name').asString + '] like ''%' + FixSQLString(trim(FindEdt.Text)) +
            '%'';');
          end
          else If (DBConnectionType = 'mysql') then
          begin
            RecordsFoundMemo.Lines.Add('select * from ' + Dataform.TableandColumnsQuery.FieldByName('table_name').asString +
            ' where `' + Dataform.TableandColumnsQuery.FieldByName('column_name').asString + '` like ''%' + FixMySQLString(trim(FindEdt.Text)) +
            '%'';');
          end
          else If (DBConnectionType = 'sqlite') then
          begin
            RecordsFoundMemo.Lines.Add('select * from "' + Dataform.TableandColumnsQuery.FieldByName('table_name').asString +
            '" where "' + Dataform.TableandColumnsQuery.FieldByName('column_name').asString + '" like ''%' + FixSQLString(trim(FindEdt.Text)) +
            '%'';');
          end;
        end;
        Dataform.TableandColumnsQuery.Next;
        ProgressBar1.StepIt;
        if StopRunBool then
        begin
             break;
        end;
        Application.processMessages;
      end;
      CancelFindBtn.Visible := false;
      Dataform.TableandColumnsQuery.EnableControls;
      Dataform.TempQuery1.Close;
      showmessage('Finished');
end;

procedure TMainForm.CSVSearchBtnClick(Sender: TObject);
begin
      if CSVSearchCombo.ItemIndex = -1 then
      begin
        showmessage('Select search column');
        exit;
      end;
      if Dataform.CSVDataSet.Active = False then
      begin
           showmessage('Load CSV File First first');
           exit;
      end;
      Dataform.CSVDataset.First;
      Dataform.CSVDataset.DisableControls;
      while not Dataform.CSVDataset.EOF do
      begin
           if pos(lowercase(CSVSearchEdt.Text),lowercase(Dataform.CSVDataSet.FieldByName(CSVSearchCombo.Items[CSVSearchCombo.ItemIndex]).asString)) > 0 then
           begin
             Dataform.CSVDataset.EnableControls;
             exit;
           end;
           Dataform.CSVDataset.Next;
      end;
      Dataform.CSVDataset.EnableControls;
end;

procedure TMainForm.AddColumnBtnClick(Sender: TObject);
begin
      if FieldSelectList.ItemIndex = -1 then
      begin
        showmessage('Select CSV column');
        exit;
      end;
      if PrimaryColumnsList.ItemIndex = -1 then
      begin
        showmessage('Select Primary column');
        exit;
      end;
      SetupGrid.RowCount := SetupGrid.RowCount + 1;
      SetupGrid.Cells[0,SetupGrid.RowCount - 1] := 'Column';
      SetupGrid.Cells[1,SetupGrid.RowCount - 1] := FieldSelectList.Items[FieldSelectList.ItemIndex];
      SetupGrid.Cells[2,SetupGrid.RowCount - 1] := PrimaryColumnsList.Items[PrimaryColumnsList.ItemIndex];
end;

procedure TMainForm.AddPrimaryDetailHelpBtnClick(Sender: TObject);
begin
      showmessage('Each project requires a primary detail record. Usage instructions: First, select the CSV column that will be used to check if the imported record exists. Then, choose the linked table, which should be the same as the primary table. Finally, select the column from the link table that will be used to verify if the record already exists.');
end;

procedure TMainForm.AddValueBtnClick(Sender: TObject);
begin
      if PrimaryColumnsList.ItemIndex = -1 then
      begin
        showmessage('Select Primary column');
        exit;
      end;
      SetupGrid.RowCount := SetupGrid.RowCount + 1;
      SetupGrid.Cells[0,SetupGrid.RowCount - 1] := 'Value';
      SetupGrid.Cells[1,SetupGrid.RowCount - 1] := ValueEdt.Text;
      SetupGrid.Cells[2,SetupGrid.RowCount - 1] := PrimaryColumnsList.Items[PrimaryColumnsList.ItemIndex];
end;

procedure TMainForm.AddValueDetailHelpBtnClick(Sender: TObject);
begin
      showmessage('If the Value entered below is an numeric or a SQL function then add [NUM] for numeric values and [FUNC] for SQL functions.');
end;

procedure TMainForm.Button4Click(Sender: TObject);
var
          SQLString: String;
//          StrList: TStringList;
          startpos, endpos: Integer;
          C: Char;
          isinQuoted: Boolean;
begin
      if copy(ScriptSQLEdit.Text,ScriptSQLEdit.SelStart+1,ScriptSQLEdit.SelLength) = '' then
          SQLString := ScriptSQLEdit.Text
      else
          SQLString := copy(ScriptSQLEdit.Text,ScriptSQLEdit.SelStart+1,ScriptSQLEdit.SelLength);
      startpos := 1;
      endpos := 1;
      isinQuoted := false;
      for C in SQLString do
      begin
        if (C = char(39)) and (isinQuoted = false) then
          isinQuoted := true
        else if (C = char(39)) and (isinQuoted = true) then
          isinQuoted := false;
        if (C = ';') and (isinQuoted = false) then
        begin
          ScriptSQL.Lines.Add(trim(copy(SQLString,startpos,((endpos+1) - startpos))));
          startpos := (endpos+1);
        end;
        inc(endpos);
      end;
//      StrList := TStringList.Create;
//      StrList.Delimiter := ';';
//      StrList.StrictDelimiter := True;
//      StrList.DelimitedText := SQLString;
//      ScriptSQL.Lines.Clear;
//      for i := 0 to StrList.count -1 do
//      begin
//        ScriptSQL.Lines.Add(StrList[i]);
//      end;
//      StrList.Free;
end;

procedure TMainForm.CancelFindBtnClick(Sender: TObject);
begin
  StopRunBool := true;
end;

procedure TMainForm.CompareStopRunBtnClick(Sender: TObject);
begin
      StopRunBool := true;
end;

procedure TMainForm.ExportResultsettoCSVClick(Sender: TObject);
var
  ScriptQuery: TSQLQuery;
  CSV: TStringList;
  Line: string;
  i: Integer;
begin
      if isDBConnected = False then
      begin
        showmessage('Connect to SQL server first!');
        exit;
      end;

      ScriptQuery := CurrentScriptQuery;
      if ScriptQuery = nil then
      begin
        ShowMessage('No active query tab.');
        Exit;
      end;
      SaveDialog1.FilterIndex := 2;
      SaveDialog1.DefaultExt := '.csv';
      SaveDialog1.FileName := 'export.csv';
      if Savedialog1.Execute then
      begin
        if not ScriptQuery.Active or ScriptQuery.IsEmpty then
        begin
          ShowMessage('No data to export!');
          Exit;
        end;

        CSV := TStringList.Create;
        try
          // Write header
          Line := '';
          for i := 0 to ScriptQuery.FieldCount - 1 do
          begin
            if i > 0 then Line := Line + ',';
            Line := Line + '"' + StringReplace(ScriptQuery.Fields[i].FieldName, '"', '""', [rfReplaceAll]) + '"';
          end;
          CSV.Add(Line);

          // Write data
          ScriptQuery.First;
          while not ScriptQuery.EOF do
          begin
            Line := '';
            for i := 0 to ScriptQuery.FieldCount - 1 do
            begin
              if i > 0 then Line := Line + ',';
              Line := Line + '"' + StringReplace(ScriptQuery.Fields[i].AsString, '"', '""', [rfReplaceAll]) + '"';
            end;
            CSV.Add(Line);
            ScriptQuery.Next;
          end;

          // Save to file with UTF-8 encoding
          CSV.SaveToFile(SaveDialog1.FileName{$IFDEF LCL}, TEncoding.UTF8{$ENDIF});
        finally
          CSV.Free;
        end;
      end;

end;

procedure TMainForm.FindandReplaceRecordsBtnClick(Sender: TObject);
var
          RecordCountQueryStr: String;
begin
      if isDBConnected = False then
      begin
        showmessage('Connect database first');
        exit;
      end;
      If (OpenTableColumnQuery() <> true) then
      begin
           exit;
      end;
      ProgressBar1.Max := Dataform.TableandColumnsQuery.RecordCount;
      ProgressBar1.Position := 0;
      Dataform.TableandColumnsQuery.First;
      StopRunBool := false;
      CancelFindBtn.Visible := true;
      Dataform.TableandColumnsQuery.DisableControls;
      RecordsFoundMemo.Lines.Clear;
      RecordsFoundStrGrid.RowCount := 1;
      while not Dataform.TableandColumnsQuery.EOF do
      begin
        If (DBConnectionType = 'mssql') then
        begin
          RecordCountQueryStr := 'select [' + Dataform.TableandColumnsQuery.FieldByName('column_name').asString +
            '] from [' + Dataform.TableandColumnsQuery.FieldByName('table_name').asString +
            '] where [' + Dataform.TableandColumnsQuery.FieldByName('column_name').asString + '] like ''%' + FixSQLString(trim(FindEdt.Text)) +
            '%'';';
        end
        else If (DBConnectionType = 'mysql') then
        begin
          RecordCountQueryStr := 'select `' + Dataform.TableandColumnsQuery.FieldByName('column_name').asString +
            '` from ' + Dataform.TableandColumnsQuery.FieldByName('table_name').asString +
            ' where `' + Dataform.TableandColumnsQuery.FieldByName('column_name').asString + '` like ''%' + FixMySQLString(trim(FindEdt.Text)) +
            '%'';';
        end
        else If (DBConnectionType = 'sqlite') then
        begin
          RecordCountQueryStr := 'select "' + Dataform.TableandColumnsQuery.FieldByName('column_name').asString +
            '" from "' + Dataform.TableandColumnsQuery.FieldByName('table_name').asString +
            '" where "' + Dataform.TableandColumnsQuery.FieldByName('column_name').asString + '" like ''%' + FixSQLString(trim(FindEdt.Text)) +
            '%'';';
        end;
        try
          Dataform.TempQuery1.Close;
          Dataform.TempQuery1.SQL.Text := RecordCountQueryStr;
          Dataform.TempQuery1.Open;
        except
          on E : Exception do
          begin
            if ((Dataform.FromConnection.Connected) and (Pos('Error 20018', E.Message) > 0)) then
            begin
              Dataform.TableandColumnsQuery.Next;
              ProgressBar1.StepIt;
              Application.processMessages;
              Continue;
            end;
            RecordsFoundMemo.Lines.Add('Query failed: ' + E.Message);
            RecordsFoundMemo.Lines.Add(RecordCountQueryStr);
            exit;
          end;
        end;
        if (Dataform.tempQuery1.RecordCount > 0) then
        begin
          Dataform.tempQuery1.Last;
          RecordsFoundStrGrid.RowCount := RecordsFoundStrGrid.RowCount + 1;
          RecordsFoundStrGrid.Cells[0,RecordsFoundStrGrid.RowCount - 1] := Dataform.TableandColumnsQuery.FieldByName('table_name').asString;
          RecordsFoundStrGrid.Cells[1,RecordsFoundStrGrid.RowCount - 1] := Dataform.TableandColumnsQuery.FieldByName('column_name').asString;
          RecordsFoundStrGrid.Cells[2,RecordsFoundStrGrid.RowCount - 1] := InttoStr(Dataform.tempQuery1.RecordCount);
          If (DBConnectionType = 'mssql') then
          begin
            RecordsFoundMemo.Lines.Add('update [' + Dataform.TableandColumnsQuery.FieldByName('table_name').asString +
              '] set [' + Dataform.TableandColumnsQuery.FieldByName('column_name').asString + '] = replace([' +
              Dataform.TableandColumnsQuery.FieldByName('column_name').asString + '], ''' + FixSQLString(trim(FindEdt.Text)) + ''', ''' +
              FixSQLString(trim(ReplaceWithEdt.Text)) + ''');');
          end
          else If (DBConnectionType = 'mysql') then
          begin
            RecordsFoundMemo.Lines.Add('update `' + Dataform.TableandColumnsQuery.FieldByName('table_name').asString +
              '` set `' + Dataform.TableandColumnsQuery.FieldByName('column_name').asString + '` = replace(`' +
              Dataform.TableandColumnsQuery.FieldByName('column_name').asString + '`, ''' + FixMySQLString(trim(FindEdt.Text)) + ''', ''' +
              FixMySQLString(trim(ReplaceWithEdt.Text)) + ''');');
          end
          else If (DBConnectionType = 'sqlite') then
          begin
            RecordsFoundMemo.Lines.Add('update "' + Dataform.TableandColumnsQuery.FieldByName('table_name').asString +
              '" set "' + Dataform.TableandColumnsQuery.FieldByName('column_name').asString + '" = replace("' +
              Dataform.TableandColumnsQuery.FieldByName('column_name').asString + '", ''' + FixSQLString(trim(FindEdt.Text)) + ''', ''' +
              FixSQLString(trim(ReplaceWithEdt.Text)) + ''');');
          end;
        end;
        Dataform.TableandColumnsQuery.Next;
        ProgressBar1.StepIt;
        if StopRunBool then
        begin
             break;
        end;
        Application.processMessages;
      end;
      CancelFindBtn.Visible := false;
      Dataform.TableandColumnsQuery.EnableControls;
      Dataform.TempQuery1.Close;
      showmessage('Finished');
end;

function TMainForm.OpenTableColumnQuery(): Boolean;
var
         TableColumnQueryStr: String;
begin
    If (DBConnectionType = 'mssql') then
    begin
      TableColumnQueryStr := 'select a.TABLE_CATALOG as table_schema, a.TABLE_NAME as table_name, a.COLUMN_NAME as column_name';
      TableColumnQueryStr := TableColumnQueryStr + ' FROM information_schema.columns a';
      TableColumnQueryStr := TableColumnQueryStr + ' LEFT OUTER JOIN INFORMATION_SCHEMA.VIEWS b ON a.TABLE_CATALOG = b.TABLE_CATALOG AND a.TABLE_SCHEMA = b.TABLE_SCHEMA AND a.TABLE_NAME = b.TABLE_NAME';
      TableColumnQueryStr := TableColumnQueryStr + ' where b.TABLE_NAME is null and a.TABLE_CATALOG = ''' + FromDBCombo.Items[FromDBCombo.ItemIndex] + '''';
      TableColumnQueryStr := TableColumnQueryStr + ' and NOT a.DATA_TYPE = ''image''';
      if (PrefixEdt.text <> '') then
        TableColumnQueryStr := TableColumnQueryStr + ' and table_name like ''' + PrefixEdt.text + '%''';
    end
    else If (DBConnectionType = 'mysql') then
    begin
      TableColumnQueryStr := 'select table_schema, table_name, column_name FROM information_schema.columns';
      TableColumnQueryStr := TableColumnQueryStr + ' where table_schema = ''' + FromDBCombo.Items[FromDBCombo.ItemIndex] + '''';
      if (PrefixEdt.text <> '') then
        TableColumnQueryStr := TableColumnQueryStr + ' and table_name like ''' + PrefixEdt.text + '%''';
    end
    else If (DBConnectionType = 'sqlite') then
    begin
      TableColumnQueryStr := 'select ''main'' as table_schema, m.name as table_name, p.name as column_name';
      TableColumnQueryStr := TableColumnQueryStr + ' FROM sqlite_master m JOIN pragma_table_info(m.name) p';
      TableColumnQueryStr := TableColumnQueryStr + ' WHERE m.type = ''table'' AND m.name NOT LIKE ''sqlite_%''';
      if (PrefixEdt.text <> '') then
        TableColumnQueryStr := TableColumnQueryStr + ' AND m.name like ''' + PrefixEdt.text + '%''';
    end
    else
    begin
      showmessage('Connect database first');
      exit;
    end;
    try
      DataForm.TableandColumnsQuery.close;
      with Dataform.TableandColumnsQuery.SQL do
      begin
        Clear;
        Text := TableColumnQueryStr;
      end;
      Dataform.TableandColumnsQuery.Prepare;
      Dataform.TableandColumnsQuery.Open;
    except
      on E : Exception do
      begin
        RecordsFoundMemo.Lines.Add('Get Tables and Columns failed: ' + E.Message);
        OpenTableColumnQuery := false;
      end;
    end;
    Dataform.TableandColumnsQuery.Last;
    OpenTableColumnQuery := true;
end;

procedure TMainForm.ClearProjectBtnClick(Sender: TObject);
begin
      if MessageDlg('Are you sure you want to clear the project!',
      mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      begin
           SetupGrid.RowCount := 1;
      end;
end;

procedure TMainForm.CSVGridEnter(Sender: TObject);
begin
      If ResultsetEditableMnu.Checked = true then
      begin
        CSVGrid.ReadOnly := False;
      end
      else
      begin
        CSVGrid.ReadOnly := True;
      end;
end;


procedure TMainForm.CSVSearchNextBtnClick(Sender: TObject);
begin
     if CSVSearchCombo.ItemIndex = -1 then
     begin
       showmessage('Select search column');
       exit;
     end;
     if Dataform.CSVDataSet.Active = False then
     begin
          showmessage('Load CSV File First first');
          exit;
     end;
     Dataform.CSVDataset.Next;
     Dataform.CSVDataset.DisableControls;
     while not Dataform.CSVDataset.EOF do
     begin
          if pos(lowercase(CSVSearchEdt.Text),lowercase(Dataform.CSVDataSet.FieldByName(CSVSearchCombo.Items[CSVSearchCombo.ItemIndex]).asString)) > 0 then
          begin
            Dataform.CSVDataset.EnableControls;
            exit;
          end;
          Dataform.CSVDataset.Next;
     end;
     Dataform.CSVDataset.EnableControls;
end;


procedure TMainForm.FixLinkedValueMenuBtnClick(Sender: TObject);
begin
      if Dataform.CSVDataSet.Active = False then
      begin
           showmessage('Load CSV File First first');
           exit;
      end;
      CSVGridSelectedField := CSVGrid.SelectedField;
      SharedSetupGrid := SetupGrid;
      Application.CreateForm(TFixLinkedValuesForm, FixLinkedValuesForm);
      FixLinkedValuesForm.showmodal;
      FixLinkedValuesForm.Free;
end;

procedure TMainForm.AddPrimaryTableDetailBtnClick(Sender: TObject);
begin
      if FieldSelectList.ItemIndex = -1 then
      begin
        showmessage('Select CSV column');
        exit;
      end;
      if TableList.ItemIndex = -1 then
      begin
        showmessage('Select Link Table');
        exit;
      end;
      if ColumnsList.ItemIndex = -1 then
      begin
        showmessage('Select Link Table Column');
        exit;
      end;
      If TableList.Items[TableList.ItemIndex] <> PrimaryTableNameEdt.Text then
      begin
        showmessage('Link Table Must be the same as Primary table');
        exit;
      end;
      SetupGrid.RowCount := SetupGrid.RowCount + 1;
      SetupGrid.Cells[0,SetupGrid.RowCount - 1] := 'Primary';
      SetupGrid.Cells[1,SetupGrid.RowCount - 1] := FieldSelectList.Items[FieldSelectList.ItemIndex];
      SetupGrid.Cells[2,SetupGrid.RowCount - 1] := getTablePrimaryKey(TableList.Items[TableList.ItemIndex]);
      SetupGrid.Cells[3,SetupGrid.RowCount - 1] := TableList.Items[TableList.ItemIndex];
      SetupGrid.Cells[4,SetupGrid.RowCount - 1] := ColumnsList.Items[ColumnsList.ItemIndex];
      PrimaryTableNameEdt.Text := TableList.Items[TableList.ItemIndex];
      PrimaryColumnEdt.Text := ColumnsList.Items[ColumnsList.ItemIndex];
      Dataform.ColumnsQuery2 := LoadTableColumnsSQLQuery(Dataform.ColumnsQuery2, PrimaryTableNameEdt.Text);
end;

procedure TMainForm.FormCreate(Sender: TObject);
var
        ConfigFilePath :String;
        INI: TINIFile;
begin
      ConfigFilePath := GetAppConfigFile(False);
      INI := TINIFile.Create(ConfigFilePath);
      try
        LastFromDB := INI.ReadInteger('DB','FromDatabase',-1);
        FromUserName.Text := INI.ReadString('DB','FromUserName','');
        FromPassword.Text := Decrypt(INI.ReadString('DB','FromPassword',''));
        FromServerName.Text := INI.ReadString('DB','FromServerName','');
        FromPort.Text := INI.ReadString('DB','FromPort','');
        SQLTypeSelect.ItemIndex := INI.ReadInteger('DB','SQLType',0);
        ToTableName.Text := INI.ReadString('COMPARE','ToTableName','');
        FromUniqueField.Text := INI.ReadString('COMPARE','FromUniqueField','');
        FromSQLEdit.Text := DecodeStringBase64(INI.ReadString('COMPARE','FromSQLEdit',''));
        ToSQLEdit.Text := DecodeStringBase64(INI.ReadString('COMPARE','ToSQLEdit',''));
        FromFieldsEdit.Text := INI.ReadString('COMPARE','FromFieldsEdit','');
        ToFieldsEdit.Text := INI.ReadString('COMPARE','ToFieldsEdit','');
        ToUserName.Text := INI.ReadString('COMPARE','ToUserName','');
        ToPassword.Text := Decrypt(INI.ReadString('COMPARE','ToPassword',''));
        ToServerName.Text := INI.ReadString('COMPARE','ToServerName','');
        ToPort.Text := INI.ReadString('COMPARE','ToPort','');
        ToDatabase.Text := INI.ReadString('COMPARE','ToDatabase','');
        FindEdt.Text := INI.ReadString('FINDANDREPLACE','Find','');
        ReplaceWithEdt.Text := INI.ReadString('FINDANDREPLACE','ReplaceWith','');
        PrefixEdt.Text := INI.ReadString('FINDANDREPLACE','Prefix','');
        Pagecontrol1.TabIndex := INI.ReadInteger('FORM','PageControl1',0);
      finally
        INI.Free;
      end;
      { Apply SQLite/server field enablement to match the restored SQL type. }
      SQLTypeSelectChange(SQLTypeSelect);
      { Build the Connections menu from the saved connection presets. }
      FBaseCaption := Caption;
      FSavedConnNames := TStringList.Create;
      LoadSavedConnectionsMenu;
      { Build the Queries / Export tabs (restores saved tabs and their scripts). }
      InitScriptTabs;
      {$IFDEF LINUX}
        MainForm.Font.Name := 'Serif';
      {$ENDIF}
      {$IFDEF WINDOWS}
        MainForm.Font.Name := 'Roman';
      {$ENDIF}
end;

procedure TMainForm.LoadFromandToDataBtnClick(Sender: TObject);
var
          ToSQLtext,FromSQLtext:string;
begin
          if isDBConnected = False then
          begin
            showmessage('Connect database first!');
            exit;
          end;
          FromSQLtext := FromSQLEdit.Text;
          if  FromFieldsEdit.Text <> '' then
          begin
               FromSQLtext := StringReplace(FromSQLtext,'[@FIELDS]', FromFieldsEdit.Text , [rfReplaceAll, rfIgnoreCase]);
          end;
          If (ToSQLEdit.Text <> '') then
            ToSQLtext := ToSQLEdit.Text
          else
            ToSQLtext := FromSQLtext;
          if  ToFieldsEdit.Text <> '' then
          begin
               ToSQLtext := StringReplace(ToSQLtext,'[@FIELDS]', ToFieldsEdit.Text , [rfReplaceAll, rfIgnoreCase]);
          end
          else if FromFieldsEdit.Text <> '' then
          begin
               ToSQLtext := StringReplace(ToSQLtext,'[@FIELDS]', FromFieldsEdit.Text , [rfReplaceAll, rfIgnoreCase]);
          end;
          if (POS(ToTableName.Text,ToSQLtext) = 0) then
          begin
            showmessage('Table name must be present in To Query!');
            exit;
          end;
          try
            DataForm.FromQuery1.close;
            Dataform.FromQuery1.SQL.Text := FromSQLtext;
            Dataform.FromQuery1.Open;
          except
          begin
            ShowMessage('Unable to run query on From Server');
          end;
          raise;
          end;
          try
            If (DBConnectionType = 'mssql') then
            begin
              Dataform.ToConnection.Close(True);
              Dataform.ToConnection.Params.Clear;
              Dataform.ToConnection.DatabaseName :=  ToDatabase.Text;
              Dataform.ToConnection.UserName := ToUserName.Text;
              Dataform.ToConnection.Password := ToPassword.Text;
              Dataform.ToConnection.HostName := ToServerName.Text;
              Dataform.ToConnection.Open;
            end
            else If (DBConnectionType = 'mysql') then
            begin
              Dataform.ToMySQL80Connection.Close(True);
              Dataform.ToMySQL80Connection.Params.Clear;
              Dataform.ToMySQL80Connection.UserName := ToUserName.Text;
              Dataform.ToMySQL80Connection.Password := ToPassword.Text;
              Dataform.ToMySQL80Connection.HostName := ToServerName.Text;
              Dataform.ToMySQL80Connection.Port := StrtoInt(ToPort.Text);
              Dataform.ToMySQL80Connection.DatabaseName := ToDatabase.Text;
              Dataform.ToMySQL80Connection.Open;
            end
            else If (DBConnectionType = 'sqlite') then
            begin
              { SQLite compare target: 'To Database' holds the second file path. }
              Dataform.ToSQLite3Connection.Close(True);
              Dataform.ToSQLite3Connection.DatabaseName := ToDatabase.Text;
              Dataform.ToSQLite3Connection.Transaction := Dataform.ToTransaction;
              Dataform.ToSQLite3Connection.Open;
            end;
            DataForm.ToQuery1.close;
            Dataform.ToQuery1.SQL.Text := ToSQLtext;
            Dataform.ToQuery1.Open;
            FromRowsCountLabel.Caption := InttoStr(DataForm.FromQuery1.RecordCount);
          except
          begin
            ShowMessage('Unable to run query on To Server');
            Dataform.ToConnection.Close(True);
          end;
          raise;
          end;
          if (Dataform.ToQuery1.FieldCount <> Dataform.FromQuery1.FieldCount) then
          begin
            ShowMessage('From and To column count do not match');
          end;
end;

procedure TMainForm.BtnCompareRightClick(Sender: TObject);
var
          I:Integer;
          s,ToSQL,ToFields: String;
          RecordChanged: Boolean;
          FieldsString,ValuesString,QueryString:String;
begin
          if (Dataform.ToConnection.Connected = False) and (Dataform.ToMySQL80Connection.Connected = False) and (Dataform.ToSQLite3Connection.Connected = False) then
          begin
            showmessage('Connect to SQL server first');
            exit;
          end;
          if (Dataform.ToQuery1.FieldCount <> Dataform.FromQuery1.FieldCount) then
          begin
            ShowMessage('From and To column count do not match');
            exit;
          end;
          Outputlog.Clear;
          SQL.Clear;
          FieldsString := '';
          ValuesString := '';

          If ToFieldsEdit.Text <> '' then
          begin
            ToFields := ToFieldsEdit.Text;
          end
          else if FromFieldsEdit.Text <> '' then
          begin
            ToFields := FromFieldsEdit.Text;
          end
          else
          begin
            ToFields := '*';
          end;

          OutputLog.Lines.Clear;
          ProgressBar1.Max := Dataform.FromQuery1.RecordCount;
          ProgressBar1.Position := 0;
          StopRunBool := false;
          CompareStopRunBtn.Visible := true;
          Dataform.FromQuery1.First;
          Dataform.FromQuery1.DisableControls;
          while not Dataform.FromQuery1.EOF do
          begin
            ProgressBar1.StepIt;
            if StopRunBool then
            begin
              break;
            end;
            Application.processMessages;

            ToSQL := 'select ' + ToFields + ' from ' + ToTableName.Text;
            ToSQL := ToSQL + ' where ' + FROMUniquefield.Text + ' = ' + ConvertFieldtoSQLString(Dataform.FromQuery1.FieldByName(FromUniquefield.Text));

            DataForm.ToQuery2.close;
            Dataform.ToQuery2.SQL.Text := ToSQL;
            Dataform.ToQuery2.Open;
            Dataform.ToQuery2.Prepare;
            if Dataform.ToQuery2.RecordCount = 0 then
            begin
              OutputLog.Lines.Add('Insert ' + Dataform.FromQuery1.FieldByName(FromUniquefield.Text).asString);
              for I := 0 to Dataform.FromQuery1.Fields.Count - 1 do
              begin
                if FieldsString = '' then
                begin
                  FieldsString := DataForm.FromQuery1.Fields[I].FieldName;
                  ValuesString := ConvertFieldtoSQLString(DataForm.FromQuery1.Fields[I]);
                end
                else
                begin
                  FieldsString := FieldsString + ',' + DataForm.FromQuery1.Fields[I].FieldName;
                  ValuesString := ValuesString + ',' + ConvertFieldtoSQLString(DataForm.FromQuery1.Fields[I]);
                end;
              end;
              QueryString := 'insert into ' + ToTableName.Text + ' (' + FieldsString + ') Values (' + ValuesString + ');';
              SQL.Lines.Add(QueryString);
              FieldsString := '';
              ValuesString := '';
            end
            else
            begin
              s := 'Update ' + Dataform.FromQuery1.FieldByName(FromUniquefield.Text).asString;
              RecordChanged := False;
              for I := 0 to Dataform.FromQuery1.Fields.Count - 1 do
              begin
                if ConvertFieldtoSQLString(Dataform.ToQuery2.Fields[I]) <> ConvertFieldtoSQLString(Dataform.FromQuery1.Fields[I]) then
                begin
                  RecordChanged := True;
                  if FieldsString = '' then
                    FieldsString := DataForm.FromQuery1.Fields[I].FieldName + ' = ' +  ConvertFieldtoSQLString(DataForm.FromQuery1.Fields[I])
                  else
                    FieldsString := FieldsString + ',' + DataForm.FromQuery1.Fields[I].FieldName + ' = ' +  ConvertFieldtoSQLString(DataForm.FromQuery1.Fields[I]);
                end;
              end;
              if RecordChanged = true then
              begin
                QueryString := 'update ' + ToTableName.Text + ' set ' + FieldsString + ' where ' + FromUniqueField.Text + ' = ' + ConvertFieldtoSQLString(Dataform.FromQuery1.FieldByName(FromUniquefield.Text)) + ';';
                SQL.Lines.Add(QueryString);
                FieldsString := '';
                OutputLog.Lines.Add(s);
              end;
            end;
            Dataform.FromQuery1.Next;
          end;
          CompareStopRunBtn.Visible := false;
          Dataform.FromQuery1.First;
          Dataform.FromQuery1.EnableControls;
          dataform.ToQuery2.close;
          showmessage('Finished');
end;


procedure TMainForm.ExecuteQueryBtnClick(Sender: TObject);
var
          SQLString, ResultString: String;
          ScriptQuery: TComponent;
          ScriptQuerySource: TComponent;
begin
          if isDBConnected = False then
          begin
            showmessage('Connect database first');
            exit;
          end;

          try
            if copy(ScriptSQLEdit.Text,ScriptSQLEdit.SelStart+1,ScriptSQLEdit.SelLength) = '' then
                SQLString := ScriptSQLEdit.Text
            else
                SQLString := copy(ScriptSQLEdit.Text,ScriptSQLEdit.SelStart+1,ScriptSQLEdit.SelLength);

            ScriptQuery := DataForm.FindComponent('ScriptQuery' + IntToStr(CurrentScriptTabID));
            if not Assigned(ScriptQuery) or not (ScriptQuery is TSQLQuery) then
            begin
              ShowMessage('Error: ScriptQuery for the active tab was not found.');
              Exit;
            end;

            ScriptQuerySource := DataForm.FindComponent('ScriptQuerySource' + IntToStr(CurrentScriptTabID));
            if not Assigned(ScriptQuerySource) or not (ScriptQuerySource is TDataSource) then
            begin
              ShowMessage('Error: ScriptQuerySource for the active tab was not found.');
              Exit;
            end;
            TSQLQuery(ScriptQuery).Close;
            ScriptGrid.DataSource := TDataSource(ScriptQuerySource);
            DBNavigator2.Datasource := TDataSource(ScriptQuerySource);
            with TSQLQuery(ScriptQuery).SQL do
            begin
              Clear;
              Text := SQLString;
            end;
            TSQLQuery(ScriptQuery).Prepare;
            If (TSQLQuery(ScriptQuery).StatementType = stSelect) then
            begin
               TSQLQuery(ScriptQuery).Open;
               RowsCountLabel.Caption := InttoStr(TSQLQuery(ScriptQuery).RecordCount);
            end
            else If (TSQLQuery(ScriptQuery).StatementType = stUnknown) then
            begin
               TSQLQuery(ScriptQuery).Transaction.Active := false;
               if OpenUnknownBatch(TSQLQuery(ScriptQuery)) then
                  RowsCountLabel.Caption := InttoStr(TSQLQuery(ScriptQuery).RecordCount)
               else
                  showmessage('Command Execution finished');
               TSQLQuery(ScriptQuery).Transaction.Active := true;
            end
            else If (TSQLQuery(ScriptQuery).StatementType = stDDL) then
            begin
               TSQLQuery(ScriptQuery).Transaction.Active := false;
               TSQLQuery(ScriptQuery).ExecSQL;
               TSQLQuery(ScriptQuery).Transaction.Active := true;
               showmessage('Command Execution finished');
            end
            else
            begin
                TSQLQuery(ScriptQuery).ExecSQL;
                ResultString := 'Query executed: ' + InttoStr(TSQLQuery(ScriptQuery).RowsAffected) + ' Record affected';
                ScriptSQL.Lines.Add(ResultString);
                showmessage(ResultString);
            end;

          except
                on E : Exception do
                begin
                     ShowMessage(E.ClassName + ' ' + E.Message + ' Error executing query');
                end;
          end;
end;

{ Runs a batch SQLdb cannot classify (one starting with DECLARE or WITH, say) as a dataset, so the
  rows of its SELECT reach the grid: ExecSQL leaves them unread and the commit after it then fails.
  Every driver finds out only while executing whether there is a result set, so a batch without
  one has already run when Open raises SErrNoSelectStatement. Returns False in that case. }
function TMainForm.OpenUnknownBatch(AQuery: TSQLQuery): Boolean;
begin
      Result := True;
      try
        AQuery.Open;
      except
        on E: EDatabaseError do
        begin
          if (E.ClassType <> EDatabaseError) or (Pos(SErrNoSelectStatement, E.Message) = 0) then
            raise;
          Result := False;
        end;
      end;
      AQuery.SQLTransaction.Commit;
end;

procedure TMainForm.LoadCSVBtnClick(Sender: TObject);
var
          i: Integer;
begin
          OpenDialog1.FilterIndex := 2;
          Opendialog1.DefaultExt := '.csv';
          if Opendialog1.Execute then
          begin
            Dataform.CSVDataset.Close;
            If CSVFirstLineCheck.Checked then
            begin
                 Dataform.CSVDataset.FirstLineAsSchema := true;
            end
            else
            begin
                 Dataform.CSVDataset.FirstLineAsSchema := false;
            end;
            Dataform.CSVDataset.FileName := OpenDialog1.filename;
            LoadCSVBtn.Hint := OpenDialog1.filename;
            LoadCSVBtn.ShowHint := True;
            Dataform.CSVDataset.Open;
            CSVGrid.DataSource := Dataform.CSVSource;
            for i := 0 to Dataform.CSVDataset.Fields.Count - 1 do
            begin
                 FieldSelectList.Items.Add(Dataform.CSVDataset.Fields[i].FieldName);
            end;
            CSVSearchCombo.Items := FieldSelectList.Items;
          end;
end;

procedure TMainForm.SaveSQLBtnClick(Sender: TObject);
begin
          SaveDialog1.FilterIndex := 1;
          SaveDialog1.DefaultExt := '.txt';
          if Savedialog1.Execute then
          begin
            ScriptSQL.Lines.SaveToFile(SaveDialog1.FileName);
          end;
end;

procedure TMainForm.TestLinkedTableBtnClick(Sender: TObject);
begin
          if isDBConnected = False then
          begin
            showmessage('Connect from database first!');
            exit;
          end;
          if Dataform.CSVDataSet.Active = False then
          begin
            showmessage('Load CSV File First first');
            exit;
          end;
          if (SetupGrid.Cells[0,SetupGridSelectedRow] <> 'Linked') and (SetupGrid.Cells[0,SetupGridSelectedRow] <> 'Primary') then
          begin
            showmessage('Select Linked Row');
            exit;
          end;
          Dataform.CSVDataset.First;
          Dataform.CSVDataset.DisableControls;
          ProgressBar1.Max := Dataform.CSVDataset.RecordCount;
          ProgressBar1.Position := 0;
          LogMemo.Clear;
          while not Dataform.CSVDataset.EOF do
          begin
               ProgressBar1.StepIt;
               Application.processMessages;
               if (Dataform.CSVDataset.FieldByName(SetupGrid.Cells[1,SetupGridSelectedRow]).asString = 'NULL') then
               begin
                 Dataform.CSVDataset.Next;
                 continue;
               end;
               Dataform.FromQuery1.Close;
               with Dataform.FromQuery1.SQL do
               begin
                 Clear;
                 Add('select ' + SetupGrid.Cells[4,SetupGridSelectedRow] + ' from ' + SetupGrid.Cells[3,SetupGridSelectedRow]);
                 Add('where ' + SetupGrid.Cells[4,SetupGridSelectedRow] + ' = ''' + FixSQLString(Dataform.CSVDataset.FieldByName(SetupGrid.Cells[1,SetupGridSelectedRow]).asString) + '''');
               end;
               try
               Dataform.FromQuery1.Open;
               except
                     on E : Exception do
                     begin
                        ShowMessage(E.ClassName + ' ' + E.Message + ' Error in Test');
                        exit;
                     end;
               end;
               If Dataform.FromQuery1.RecordCount = 0 then
               begin
                    LogMemo.Lines.Add('"' + Dataform.CSVDataset.FieldByName(SetupGrid.Cells[1,SetupGridSelectedRow]).asString + '","Not Found"');
               end
               else
               begin
                 if Dataform.FromQuery1.RecordCount > 1 then
                 begin
                    LogMemo.Lines.Add('"' + Dataform.CSVDataset.FieldByName(SetupGrid.Cells[1,SetupGridSelectedRow]).asString + '","Multiple Found"');
                 end;
               end;
               Dataform.CSVDataset.Next;
          end;
          Dataform.CSVDataset.EnableControls;
          if LogMemo.Lines.Count = 0 then
          begin
               LogMemo.Lines.Add('Finished: No problems found');
          end
          else
          begin
               LogMemo.Lines.Add('Finished: Problems found');
          end;
end;

function TMainForm.getTablePrimaryKey(TableName: String): String;
var
         Query1: TSQLQuery;
         KeyColumnName: String;

begin
      Query1 := TSQLQuery.Create(MainForm);
      if (DBConnectionType = 'mssql') then
      begin
        Query1.Database := Dataform.FromConnection;
        with Query1.SQL do
        begin
             Clear;
             Add('SELECT COLUMN_NAME');
             Add('FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE');
             Add('WHERE OBJECTPROPERTY(OBJECT_ID(CONSTRAINT_SCHEMA + ''.'' + QUOTENAME(CONSTRAINT_NAME)), ''IsPrimaryKey'') = 1');
             Add('AND TABLE_NAME = ''' + TableName + '''');
        end;
        Query1.Open;
      end
      else if (DBConnectionType = 'mysql') then
      begin
        Query1.Database := Dataform.FromMySQL80Connection;
        with Query1.SQL do
        begin
             Clear;
             Add('SHOW KEYS FROM ' + TableName + ' WHERE Key_name = ''PRIMARY''');
        end;
        Query1.Open;
      end
      else if (DBConnectionType = 'sqlite') then
      begin
        Query1.Database := Dataform.FromSQLite3Connection;
        Query1.Transaction := Dataform.FromTransaction;
        with Query1.SQL do
        begin
             Clear;
             Add('SELECT name as Column_name FROM pragma_table_info(''' + TableName + ''') WHERE pk = 1');
        end;
        Query1.Open;
      end
      else
      begin
        showmessage('Connect to database first!');
        exit;
      end;
      If Query1.RecordCount > 0 then
      begin
           KeyColumnName := Query1.FieldbyName('Column_name').AsString;
      end
      else
      begin
           KeyColumnName := 'Failed';
      end;
      getTablePrimaryKey := KeyColumnName;
end;

end.
