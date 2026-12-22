unit SQLDumpUnit;

{$mode ObjFPC}{$H+}

{ Reads a MySQL or MariaDB dump (.sql), as made by mysqldump, one statement at a time.

  Statements are passed on byte for byte, because a dump can hold raw binary data. Only what the
  mysql command line tool handles itself is dealt with here: finding the end of each statement,
  and the DELIMITER command that dumps put around triggers and routines. }

interface

uses
  Classes, SysUtils;

type

  TDumpStatementKind = (dsOther, dsUseDatabase, dsCreateDatabase, dsDropDatabase, dsAlterDatabase);

  { TSQLDumpReader }

  TSQLDumpReader = class
  private
    FStream: TFileStream;
    FBuffer: RawByteString;
    FPos: Integer;              { next character in FBuffer, from 1 }
    FCount: Integer;            { characters in FBuffer }
    FStatement: RawByteString;
    FLength: Integer;
    FDelimiter: RawByteString;
    FLine: Int64;
    FStatementLine: Int64;
    function Available(ACount: Integer): Boolean;
    function NextIs(const AText: RawByteString): Boolean;
    function PeekAt(AOffset: Integer): AnsiChar;
    procedure Take;
    procedure Skip;
    function ReadDelimiterCommand: Boolean;
  public
    constructor Create(const AFileName: String);
    destructor Destroy; override;
    { False at the end of the file. }
    function Next(out AStatement: RawByteString): Boolean;
    function Position: Int64;
    function Size: Int64;
    { The line the last statement started on. }
    property StatementLine: Int64 read FStatementLine;
  end;

  { TSQLDumpInfo: what a look through the whole file found }

  TSQLDumpInfo = record
    StatementCount: Int64;
    DatabaseName: String;       { the database the dump was made from, '' if it does not say }
    DatabaseCount: Integer;     { how many databases the dump creates or switches to }
    LooksCutOff: Boolean;       { made by mysqldump, but its closing line is missing }
  end;

function ScanSQLDump(const AFileName: String): TSQLDumpInfo;
{ Tells statements about a whole database apart from the rest, and which one they name. }
function DumpStatementKind(const AStatement: RawByteString; out AName: String): TDumpStatementKind;
{ An ALTER DATABASE statement made to change another database. }
function RetargetAlterDatabase(const AStatement: RawByteString; const AQuotedName: String): RawByteString;

implementation

const
  CHUNK_SIZE = 1024 * 1024;
  BLANKS = [#9, #10, #11, #12, #13, ' '];

{ TSQLDumpReader }

constructor TSQLDumpReader.Create(const AFileName: String);
begin
  inherited Create;
  FStream := TFileStream.Create(AFileName, fmOpenRead or fmShareDenyWrite);
  FDelimiter := ';';
  FPos := 1;
  FLine := 1;
  if NextIs(#$FF#$FE) or NextIs(#$FE#$FF) then
    raise Exception.Create('This file is saved as UTF-16, which can damage the data in it. ' +
      'Make the dump again with the --result-file option of mysqldump instead of ">".');
  if NextIs(#$EF#$BB#$BF) then
    Inc(FPos, 3);
end;

destructor TSQLDumpReader.Destroy;
begin
  FStream.Free;
  inherited Destroy;
end;

function TSQLDumpReader.Size: Int64;
begin
  Result := FStream.Size;
end;

function TSQLDumpReader.Position: Int64;
begin
  Result := FStream.Position - (FCount - FPos + 1);
end;

{ Reads on until ACount characters are waiting in the buffer. False if the file ends before. }
function TSQLDumpReader.Available(ACount: Integer): Boolean;
var
  Rest, Got: Integer;
begin
  while FCount - FPos + 1 < ACount do
  begin
    Rest := FCount - FPos + 1;
    if Length(FBuffer) < Rest + CHUNK_SIZE then
      SetLength(FBuffer, Rest + CHUNK_SIZE);
    if (Rest > 0) and (FPos > 1) then
      Move(FBuffer[FPos], FBuffer[1], Rest);
    FPos := 1;
    FCount := Rest;
    Got := FStream.Read(FBuffer[Rest + 1], CHUNK_SIZE);
    if Got <= 0 then
      Exit(False);
    FCount := Rest + Got;
  end;
  Result := True;
end;

function TSQLDumpReader.NextIs(const AText: RawByteString): Boolean;
begin
  Result := Available(Length(AText)) and
    (CompareByte(FBuffer[FPos], AText[1], Length(AText)) = 0);
end;

{ #0 past the end of the file }
function TSQLDumpReader.PeekAt(AOffset: Integer): AnsiChar;
begin
  if Available(AOffset + 1) then
    Result := FBuffer[FPos + AOffset]
  else
    Result := #0;
end;

procedure TSQLDumpReader.Skip;
begin
  if FBuffer[FPos] = #10 then
    Inc(FLine);
  Inc(FPos);
end;

{ Moves one character into the statement. }
procedure TSQLDumpReader.Take;
begin
  if FLength = Length(FStatement) then
    SetLength(FStatement, FLength * 2 + 4096);
  Inc(FLength);
  FStatement[FLength] := FBuffer[FPos];
  Skip;
end;

{ Handles "DELIMITER xx", which is a command to the client and not SQL. }
function TSQLDumpReader.ReadDelimiterCommand: Boolean;
const
  COMMAND = 'delimiter';
var
  i: Integer;
  NewDelimiter: RawByteString;
begin
  Result := False;
  if not (PeekAt(Length(COMMAND)) in [' ', #9]) then
    Exit;
  for i := 1 to Length(COMMAND) do
    if LowerCase(PeekAt(i - 1)) <> COMMAND[i] then
      Exit;
  Result := True;
  Inc(FPos, Length(COMMAND));
  NewDelimiter := '';
  while Available(1) and (FBuffer[FPos] <> #10) do
  begin
    NewDelimiter := NewDelimiter + FBuffer[FPos];
    Skip;
  end;
  NewDelimiter := Trim(NewDelimiter);
  i := Pos(' ', NewDelimiter);
  if i > 0 then
    NewDelimiter := Copy(NewDelimiter, 1, i - 1);
  if NewDelimiter <> '' then
    FDelimiter := NewDelimiter;
end;

function TSQLDumpReader.Next(out AStatement: RawByteString): Boolean;
var
  HasCode, LineStart: Boolean;
  Quote, c: AnsiChar;
begin
  FLength := 0;
  HasCode := False;       { anything but blanks and comments so far? }
  LineStart := True;
  FStatementLine := FLine;
  while Available(1) do
  begin
    c := FBuffer[FPos];
    if c in BLANKS then
    begin
      if c = #10 then
        LineStart := True;
      if HasCode then
        Take
      else
        Skip;
      Continue;
    end;

    { Comments. The server runs what is in /*! */, so that counts as code. }
    if (c = '#') or ((c = '-') and (PeekAt(1) = '-') and (PeekAt(2) in BLANKS + [#0])) then
    begin
      while Available(1) and (FBuffer[FPos] <> #10) do
        if HasCode then
          Take
        else
          Skip;
      Continue;
    end;
    if (c = '/') and (PeekAt(1) = '*') and not (PeekAt(2) in ['!', '+']) then
    begin
      { Keep comments inside a statement: they are part of a routine's text. }
      if HasCode then begin Take; Take; end else begin Skip; Skip; end;
      while Available(1) and not NextIs('*/') do
        if HasCode then
          Take
        else
          Skip;
      if Available(2) then
        if HasCode then begin Take; Take; end else begin Skip; Skip; end;
      Continue;
    end;

    if (not HasCode) and LineStart and (c in ['d', 'D']) and ReadDelimiterCommand then
      Continue;
    LineStart := False;

    if NextIs(FDelimiter) then
    begin
      Inc(FPos, Length(FDelimiter));
      if HasCode then
        Break;
      Continue;
    end;

    if not HasCode then
    begin
      HasCode := True;
      FStatementLine := FLine;
    end;
    Take;
    if c in ['''', '"', '`'] then
    begin
      { A doubled quote simply ends one quoted part and starts the next. }
      Quote := c;
      while Available(1) do
      begin
        c := FBuffer[FPos];
        Take;
        if c = Quote then
          Break;
        if (c = '\') and (Quote <> '`') and Available(1) then
          Take;
      end;
    end;
  end;
  Result := HasCode;
  AStatement := Copy(FStatement, 1, FLength);
end;

{ Moves P past blanks and comments, and into /*!12345 ... */ }
procedure SkipFiller(const S: RawByteString; var P: Integer);
var
  i: Integer;
begin
  while P <= Length(S) do
  begin
    if S[P] in BLANKS then
      Inc(P)
    else if Copy(S, P, 3) = '/*!' then
    begin
      Inc(P, 3);
      while (P <= Length(S)) and (S[P] in ['0'..'9']) do
        Inc(P);
    end
    else if Copy(S, P, 2) = '/*' then
    begin
      i := P + 2;
      while (i <= Length(S)) and (Copy(S, i, 2) <> '*/') do
        Inc(i);
      P := i + 2;
    end
    else if Copy(S, P, 2) = '*/' then
      Inc(P, 2)
    else
      Break;
  end;
end;

function ReadWord(const S: RawByteString; var P: Integer): String;
var
  Start: Integer;
begin
  SkipFiller(S, P);
  Start := P;
  while (P <= Length(S)) and (S[P] in ['A'..'Z', 'a'..'z', '0'..'9', '_', '$', #128..#255]) do
    Inc(P);
  Result := Copy(S, Start, P - Start);
end;

{ Reads a name, with or without backticks around it. }
function ReadName(const S: RawByteString; var P: Integer): String;
begin
  SkipFiller(S, P);
  if (P > Length(S)) or (S[P] <> '`') then
    Exit(ReadWord(S, P));
  Result := '';
  Inc(P);
  while P <= Length(S) do
  begin
    if S[P] = '`' then
    begin
      Inc(P);
      if (P > Length(S)) or (S[P] <> '`') then
        Break;
    end;
    Result := Result + S[P];
    Inc(P);
  end;
end;

function DumpStatementKind(const AStatement: RawByteString; out AName: String): TDumpStatementKind;
var
  Head: RawByteString;
  P, Before: Integer;
  W: String;
begin
  AName := '';
  Result := dsOther;
  Head := Copy(AStatement, 1, 1000);
  P := 1;
  W := LowerCase(ReadWord(Head, P));
  if W = 'use' then
    Result := dsUseDatabase
  else if (W = 'create') or (W = 'drop') or (W = 'alter') then
  begin
    case W of
      'create': Result := dsCreateDatabase;
      'drop': Result := dsDropDatabase;
    else
      Result := dsAlterDatabase;
    end;
    W := LowerCase(ReadWord(Head, P));
    if (W <> 'database') and (W <> 'schema') then
      Exit(dsOther);
  end
  else
    Exit;

  { Step over IF EXISTS and IF NOT EXISTS. }
  Before := P;
  if LowerCase(ReadWord(Head, P)) = 'if' then
  begin
    if LowerCase(ReadWord(Head, P)) = 'not' then
      ReadWord(Head, P);
  end
  else
    P := Before;
  AName := ReadName(Head, P);
  { ALTER DATABASE without a name changes the database in use, which is the right one. }
  if (Result = dsAlterDatabase) and (Pos('`', Head) = 0) then
    case LowerCase(AName) of
      'default', 'character', 'charset', 'collate', 'encryption', 'read':
        begin
          AName := '';
          Result := dsOther;
        end;
    end;
end;

function RetargetAlterDatabase(const AStatement: RawByteString; const AQuotedName: String): RawByteString;
var
  P, NameStart: Integer;
begin
  P := 1;
  ReadWord(AStatement, P);
  ReadWord(AStatement, P);
  SkipFiller(AStatement, P);
  NameStart := P;
  ReadName(AStatement, P);
  Result := Copy(AStatement, 1, NameStart - 1) + AQuotedName + Copy(AStatement, P, MaxInt);
end;

{ The first ("Database: x") and last ("Dump completed") lines mysqldump writes as comments. }
procedure ReadDumpComments(const AFileName: String; var AInfo: TSQLDumpInfo);
var
  F: TFileStream;
  S: RawByteString;
  i, LineEnd: Integer;
begin
  F := TFileStream.Create(AFileName, fmOpenRead or fmShareDenyWrite);
  try
    SetLength(S, 2000);
    SetLength(S, F.Read(S[1], Length(S)));
    if (Pos('-- MySQL dump', S) = 0) and (Pos('-- MariaDB dump', S) = 0) then
      Exit;
    i := Pos(' Database: ', S);
    if (Pos('-- Host: ', S) > 0) and (i > 0) then
    begin
      Inc(i, Length(' Database: '));
      LineEnd := i;
      while (LineEnd <= Length(S)) and not (S[LineEnd] in [#10, #13]) do
        Inc(LineEnd);
      if AInfo.DatabaseName = '' then
        AInfo.DatabaseName := Trim(Copy(S, i, LineEnd - i));
    end;
    if F.Size > 500 then
      F.Position := F.Size - 500
    else
      F.Position := 0;
    SetLength(S, 500);
    SetLength(S, F.Read(S[1], Length(S)));
    AInfo.LooksCutOff := Pos('-- Dump completed', S) = 0;
  finally
    F.Free;
  end;
end;

function ScanSQLDump(const AFileName: String): TSQLDumpInfo;
var
  Reader: TSQLDumpReader;
  Statement: RawByteString;
  Names: TStringList;
  Name: String;
begin
  Result := Default(TSQLDumpInfo);
  Names := TStringList.Create;
  Reader := TSQLDumpReader.Create(AFileName);
  try
    Names.CaseSensitive := False;
    while Reader.Next(Statement) do
    begin
      Inc(Result.StatementCount);
      if (DumpStatementKind(Statement, Name) in [dsUseDatabase, dsCreateDatabase, dsDropDatabase])
         and (Names.IndexOf(Name) < 0) then
        Names.Add(Name);
    end;
    Result.DatabaseCount := Names.Count;
    if Names.Count > 0 then
      Result.DatabaseName := Names[0];
  finally
    Reader.Free;
    Names.Free;
  end;
  ReadDumpComments(AFileName, Result);
end;

end.
