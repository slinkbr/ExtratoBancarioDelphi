unit uDM;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.VCLUI.Wait,
  FireDAC.Comp.Client, FireDAC.Phys.FB, FireDAC.Phys.FBDef, Data.DB;

type
  TDM = class(TDataModule)
    FDConnection: TFDConnection;
  private
    { Private declarations }
  public
    function TryConnect(out AError: string): Boolean;
  end;

var
  DM: TDM;

implementation

{$R *.dfm}

function TDM.TryConnect(out AError: string): Boolean;
var
  LDBPath: string;
begin
  AError := '';
  Result := False;
  try
    LDBPath := IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0))) + 'database\extrato.fdb';
    FDConnection.Close;
    FDConnection.Params.Clear;
    FDConnection.Params.DriverID := 'FB';
    FDConnection.Params.Values['Database'] := LDBPath;
    FDConnection.Params.Values['User_Name'] := 'sysdba';
    FDConnection.Params.Values['Password'] := 'masterkey';
    FDConnection.Params.Values['Protocol'] := 'TCPIP';
    FDConnection.Params.Values['Port'] := '3050';
    FDConnection.Params.Values['Server'] := 'localhost';
    FDConnection.Params.Values['CharacterSet'] := 'UTF8';
    FDConnection.LoginPrompt := False;
    FDConnection.Connected := True;
    Result := True;
  except
    on E: Exception do
    begin
      AError := E.Message;
      Result := False;
    end;
  end;
end;

end.