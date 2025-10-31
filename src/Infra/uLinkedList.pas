unit uLinkedList;

interface

uses
  uTransaction;

type
  PTransactionNode = ^TTransactionNode;
  TTransactionNode = record
    Value: ITransaction;
    Next: PTransactionNode;
  end;

  TTransactionLinkedList = class
  private
    FHead: PTransactionNode;
    FCount: Integer;
  public
    constructor Create;
    destructor Destroy; override;

    procedure Add(const AValue: ITransaction);
    function RemoveById(const AId: Integer): Boolean;
    function FindById(const AId: Integer): ITransaction;
    procedure Clear;
    function Count: Integer;

    function Head: PTransactionNode;
  end;

implementation

uses System.SysUtils;

{ TTransactionLinkedList }

procedure DisposeNode(ANode: PTransactionNode);
begin
  if Assigned(ANode) then
    Dispose(ANode);
end;

constructor TTransactionLinkedList.Create;
begin
  inherited;
  FHead := nil;
  FCount := 0;
end;

destructor TTransactionLinkedList.Destroy;
begin
  Clear;
  inherited;
end;

procedure TTransactionLinkedList.Add(const AValue: ITransaction);
var
  NewNode: PTransactionNode;
begin
  New(NewNode);
  NewNode^.Value := AValue;
  NewNode^.Next := FHead;
  FHead := NewNode;
  Inc(FCount);
end;

procedure TTransactionLinkedList.Clear;
var
  Curr, Temp: PTransactionNode;
begin
  Curr := FHead;
  while Curr <> nil do
  begin
    Temp := Curr^.Next;
    DisposeNode(Curr);
    Curr := Temp;
  end;
  FHead := nil;
  FCount := 0;
end;

function TTransactionLinkedList.Count: Integer;
begin
  Result := FCount;
end;

function TTransactionLinkedList.FindById(const AId: Integer): ITransaction;
var
  Curr: PTransactionNode;
begin
  Result := nil;
  Curr := FHead;
  while Curr <> nil do
  begin
    if Curr^.Value.Id = AId then
      Exit(Curr^.Value);
    Curr := Curr^.Next;
  end;
end;

function TTransactionLinkedList.Head: PTransactionNode;
begin
  Result := FHead;
end;

function TTransactionLinkedList.RemoveById(const AId: Integer): Boolean;
var
  Curr, Prev: PTransactionNode;
begin
  Result := False;
  Prev := nil;
  Curr := FHead;
  while Curr <> nil do
  begin
    if Curr^.Value.Id = AId then
    begin
      if Prev = nil then
        FHead := Curr^.Next
      else
        Prev^.Next := Curr^.Next;
      DisposeNode(Curr);
      Dec(FCount);
      Exit(True);
    end;
    Prev := Curr;
    Curr := Curr^.Next;
  end;
end;

end.