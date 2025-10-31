unit uFacade;

interface

uses
  uRepository, uStrategy, uTransaction, uLinkedList;

type
  TExtratoFacade = class
  private
    FRepo: ITransactionRepository;
    FCredit: IOperationStrategy;
    FDebit: IOperationStrategy;
  public
    constructor Create(const ARepo: ITransactionRepository);

    function SaldoAtual: Currency;
    function Adicionar(const ATx: ITransaction): Integer;
    function Atualizar(const ATx: ITransaction): Boolean;
    function Remover(const AId: Integer): Boolean;
    function Listar: TTransactionLinkedList;
  end;

implementation

{ TExtratoFacade }

uses System.SysUtils;

function TExtratoFacade.Adicionar(const ATx: ITransaction): Integer;
begin
  Result := FRepo.Add(ATx);
end;

function TExtratoFacade.Atualizar(const ATx: ITransaction): Boolean;
begin
  Result := FRepo.Update(ATx);
end;

constructor TExtratoFacade.Create(const ARepo: ITransactionRepository);
begin
  inherited Create;
  FRepo := ARepo;
  FCredit := TCreditStrategy.Create;
  FDebit := TDebitStrategy.Create;
end;

function TExtratoFacade.Listar: TTransactionLinkedList;
begin
  Result := FRepo.GetAll;
end;

function TExtratoFacade.Remover(const AId: Integer): Boolean;
begin
  Result := FRepo.Delete(AId);
end;

function TExtratoFacade.SaldoAtual: Currency;
var
  Node: PTransactionNode;
  Curr: Currency;
  T: ITransaction;
begin
  Curr := 0;
  Node := FRepo.GetAll.Head;
  while Node <> nil do
  begin
    T := Node^.Value;
    if T.TypeChar = 'C' then
      Curr := FCredit.Apply(Curr, T)
    else
      Curr := FDebit.Apply(Curr, T);
    Node := Node^.Next;
  end;
  Result := Curr;
end;

end.