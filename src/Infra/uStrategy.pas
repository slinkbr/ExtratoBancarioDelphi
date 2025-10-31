unit uStrategy;

interface

uses uTransaction;

type
  IOperationStrategy = interface
    ['{B2D4608A-72B1-4D59-85E0-3E5E9CE8A0D2}']
    function Apply(CurrentBalance: Currency; const ATrans: ITransaction): Currency;
  end;

  TCreditStrategy = class(TInterfacedObject, IOperationStrategy)
  public
    function Apply(CurrentBalance: Currency; const ATrans: ITransaction): Currency;
  end;

  TDebitStrategy = class(TInterfacedObject, IOperationStrategy)
  public
    function Apply(CurrentBalance: Currency; const ATrans: ITransaction): Currency;
  end;

implementation

{ TCreditStrategy }

function TCreditStrategy.Apply(CurrentBalance: Currency; const ATrans: ITransaction): Currency;
begin
  Result := CurrentBalance + ATrans.Amount;
end;

{ TDebitStrategy }

function TDebitStrategy.Apply(CurrentBalance: Currency; const ATrans: ITransaction): Currency;
begin
  Result := CurrentBalance - ATrans.Amount;
end;

end.