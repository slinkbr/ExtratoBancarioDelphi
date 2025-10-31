unit uTransaction;

interface

uses System.SysUtils;

type
  ITransaction = interface
    ['{9F0C66B7-D46F-4453-9C0B-2B9C8C3E8A42}']
    function GetId: Integer;
    procedure SetId(const Value: Integer);

    function GetDate: TDateTime;
    procedure SetDate(const Value: TDateTime);

    function GetTypeChar: Char;
    procedure SetTypeChar(const Value: Char);

    function GetAmount: Currency;
    procedure SetAmount(const Value: Currency);

    function GetDescription: string;
    procedure SetDescription(const Value: string);

    property Id: Integer read GetId write SetId;
    property TxDate: TDateTime read GetDate write SetDate;
    property TypeChar: Char read GetTypeChar write SetTypeChar; // 'C' ou 'D'
    property Amount: Currency read GetAmount write SetAmount;
    property Description: string read GetDescription write SetDescription;
  end;

  TTransaction = class(TInterfacedObject, ITransaction)
  private
    FId: Integer;
    FTxDate: TDateTime;
    FTypeChar: Char;
    FAmount: Currency;
    FDescription: string;
  public
    constructor Create; overload;
    constructor CreateNew(ATxDate: TDateTime; AType: Char; AAmount: Currency; const ADesc: string); overload;

    function GetId: Integer;
    procedure SetId(const Value: Integer);

    function GetDate: TDateTime;
    procedure SetDate(const Value: TDateTime);

    function GetTypeChar: Char;
    procedure SetTypeChar(const Value: Char);

    function GetAmount: Currency;
    procedure SetAmount(const Value: Currency);

    function GetDescription: string;
    procedure SetDescription(const Value: string);
  end;

implementation

{ TTransaction }

constructor TTransaction.Create;
begin
  inherited Create;
  FId := 0;
  FTxDate := Now;
  FTypeChar := 'C';
  FAmount := 0;
  FDescription := '';
end;

constructor TTransaction.CreateNew(ATxDate: TDateTime; AType: Char; AAmount: Currency; const ADesc: string);
begin
  Create;
  FTxDate := ATxDate;
  FTypeChar := AType;
  FAmount := AAmount;
  FDescription := ADesc;
end;

function TTransaction.GetAmount: Currency;
begin
  Result := FAmount;
end;

function TTransaction.GetDate: TDateTime;
begin
  Result := FTxDate;
end;

function TTransaction.GetDescription: string;
begin
  Result := FDescription;
end;

function TTransaction.GetId: Integer;
begin
  Result := FId;
end;

function TTransaction.GetTypeChar: Char;
begin
  Result := FTypeChar;
end;

procedure TTransaction.SetAmount(const Value: Currency);
begin
  FAmount := Value;
end;

procedure TTransaction.SetDate(const Value: TDateTime);
begin
  FTxDate := Value;
end;

procedure TTransaction.SetDescription(const Value: string);
begin
  FDescription := Value;
end;

procedure TTransaction.SetId(const Value: Integer);
begin
  FId := Value;
end;

procedure TTransaction.SetTypeChar(const Value: Char);
begin
  FTypeChar := Value;
end;

end.