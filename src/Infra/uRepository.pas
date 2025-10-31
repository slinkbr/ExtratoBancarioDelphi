unit uRepository;

interface

uses
  System.Generics.Collections, System.SysUtils, uTransaction,
  uLinkedList, FireDAC.Comp.Client;

type
  ITransactionRepository = interface
    ['{7EAF6A4E-9F7B-4F9E-9A11-13E8E39E1C2A}']
    function GetAll: TTransactionLinkedList;
    function Add(const ATrans: ITransaction): Integer;
    function Update(const ATrans: ITransaction): Boolean;
    function Delete(const AId: Integer): Boolean;
    function Reload: TTransactionLinkedList;
  end;

  TTransactionRepository = class(TInterfacedObject, ITransactionRepository)
  private
    FList: TTransactionLinkedList;
    FConn: TFDConnection;
  public
    constructor Create(AConn: TFDConnection);
    destructor Destroy; override;

    function GetAll: TTransactionLinkedList;
    function Reload: TTransactionLinkedList;
    function Add(const ATrans: ITransaction): Integer;
    function Update(const ATrans: ITransaction): Boolean;
    function Delete(const AId: Integer): Boolean;
  end;

implementation

uses
  System.DateUtils;

{ TTransactionRepository }

function TTransactionRepository.Add(const ATrans: ITransaction): Integer;
var
  Q: TFDQuery;
begin
  Result := 0;
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FConn;
    Q.SQL.Text := 'INSERT INTO TRANSACTIONS (TX_DATE, TYPE, AMOUNT, DESCRIPTION) ' +
                  'VALUES (:DT, :TP, :AMT, :DSC) RETURNING ID';
    Q.ParamByName('DT').AsDateTime := ATrans.TxDate;
    Q.ParamByName('TP').AsString := ATrans.TypeChar;
    Q.ParamByName('AMT').AsCurrency := ATrans.Amount;
    Q.ParamByName('DSC').AsString := ATrans.Description;
    Q.Open;
    Result := Q.Fields[0].AsInteger;
    ATrans.Id := Result;

    FList.Add(ATrans);
  finally
    Q.Free;
  end;
end;

constructor TTransactionRepository.Create(AConn: TFDConnection);
begin
  inherited Create;
  FConn := AConn;
  FList := TTransactionLinkedList.Create;
  Reload;
end;

function TTransactionRepository.Delete(const AId: Integer): Boolean;
var
  Q: TFDQuery;
begin
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FConn;
    Q.SQL.Text := 'DELETE FROM TRANSACTIONS WHERE ID = :ID';
    Q.ParamByName('ID').AsInteger := AId;
    Q.ExecSQL;
    Result := FList.RemoveById(AId);
  finally
    Q.Free;
  end;
end;

destructor TTransactionRepository.Destroy;
begin
  FList.Free;
  inherited;
end;

function TTransactionRepository.GetAll: TTransactionLinkedList;
begin
  Result := FList;
end;

function TTransactionRepository.Reload: TTransactionLinkedList;
var
  Q: TFDQuery;
  T: ITransaction;
begin
  FList.Clear;
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FConn;
    Q.SQL.Text := 'SELECT ID, TX_DATE, TYPE, AMOUNT, DESCRIPTION FROM TRANSACTIONS ORDER BY TX_DATE, ID';
    Q.Open;
    while not Q.Eof do
    begin
      T := TTransaction.CreateNew(Q.FieldByName('TX_DATE').AsDateTime,
                                  Q.FieldByName('TYPE').AsString[1],
                                  Q.FieldByName('AMOUNT').AsCurrency,
                                  Q.FieldByName('DESCRIPTION').AsString);
      T.Id := Q.FieldByName('ID').AsInteger;
      FList.Add(T);
      Q.Next;
    end;
  finally
    Q.Free;
  end;
  Result := FList;
end;

function TTransactionRepository.Update(const ATrans: ITransaction): Boolean;
var
  Q: TFDQuery;
  T: ITransaction;
begin
  Result := False;
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FConn;
    Q.SQL.Text := 'UPDATE TRANSACTIONS SET TX_DATE = :DT, TYPE = :TP, AMOUNT = :AMT, DESCRIPTION = :DSC WHERE ID = :ID';
    Q.ParamByName('DT').AsDateTime := ATrans.TxDate;
    Q.ParamByName('TP').AsString := ATrans.TypeChar;
    Q.ParamByName('AMT').AsCurrency := ATrans.Amount;
    Q.ParamByName('DSC').AsString := ATrans.Description;
    Q.ParamByName('ID').AsInteger := ATrans.Id;
    Q.ExecSQL;

    T := FList.FindById(ATrans.Id);
    if T <> nil then
    begin
      T.TxDate := ATrans.TxDate;
      T.TypeChar := ATrans.TypeChar;
      T.Amount := ATrans.Amount;
      T.Description := ATrans.Description;
      Result := True;
    end;
  finally
    Q.Free;
  end;
end;

end.