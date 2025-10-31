unit uMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls,
  uRepository, uFacade, uTransaction, uLinkedList, uDM;

type
  TFrmMain = class(TForm)
    lblValor: TLabel;
    edtValor: TEdit;
    lblTipo: TLabel;
    cbTipo: TComboBox;
    lblDesc: TLabel;
    edtDesc: TEdit;
    btnAdd: TButton;
    btnEdit: TButton;
    btnRemove: TButton;
    lvTrans: TListView;
    lblSaldo: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure btnAddClick(Sender: TObject);
    procedure btnEditClick(Sender: TObject);
    procedure btnRemoveClick(Sender: TObject);
  private
    FRepo: ITransactionRepository;
    FFacade: TExtratoFacade;
    procedure LoadTransactions;
    procedure UpdateSaldo;
    function SelectedId: Integer;
  public
  end;

var
  FrmMain: TFrmMain;

implementation

{$R *.dfm}

uses
  System.DateUtils, Vcl.ExtCtrls;

procedure TFrmMain.btnAddClick(Sender: TObject);
var
  T: ITransaction;
  Tipo: Char;
  V: Currency;
begin
  if cbTipo.ItemIndex < 0 then
    raise Exception.Create('Selecione o tipo (Crédito ou Débito).');
  V := StrToCurrDef(edtValor.Text, 0);
  if cbTipo.ItemIndex = 0 then Tipo := 'C' else Tipo := 'D';

  T := TTransaction.CreateNew(Now, Tipo, V, edtDesc.Text);
  FFacade.Adicionar(T);
  LoadTransactions;
end;

procedure TFrmMain.btnEditClick(Sender: TObject);
var
  Id: Integer;
  T: ITransaction;
  Tipo: Char;
  V: Currency;
begin
  Id := SelectedId;
  if Id = 0 then Exit;

  if cbTipo.ItemIndex < 0 then
    raise Exception.Create('Selecione o tipo.');
  V := StrToCurrDef(edtValor.Text, 0);
  if cbTipo.ItemIndex = 0 then Tipo := 'C' else Tipo := 'D';

  T := TTransaction.CreateNew(Now, Tipo, V, edtDesc.Text);
  T.Id := Id;
  if FFacade.Atualizar(T) then
    LoadTransactions;
end;

procedure TFrmMain.btnRemoveClick(Sender: TObject);
var
  Id: Integer;
begin
  Id := SelectedId;
  if Id = 0 then Exit;
  if MessageDlg('Remover a transação selecionada?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    if FFacade.Remover(Id) then
      LoadTransactions;
  end;
end;

procedure TFrmMain.FormCreate(Sender: TObject);
var
  Err: string;
begin
  Caption := 'Extrato Bancário - Teste Técnico';
  cbTipo.Items.Clear;
  cbTipo.Items.Add('Crédito');
  cbTipo.Items.Add('Débito');
  cbTipo.ItemIndex := 0;

  if not DM.TryConnect(Err) then
    ShowMessage('Aviso: não foi possível conectar ao Firebird. Modo memória. Detalhes: ' + Err);

  FRepo := TTransactionRepository.Create(DM.FDConnection);
  FFacade := TExtratoFacade.Create(FRepo);
  LoadTransactions;
end;

procedure TFrmMain.LoadTransactions;
var
  Node: PTransactionNode;
  Item: TListItem;
  T: ITransaction;
  Running: Currency;
begin
  lvTrans.Items.BeginUpdate;
  try
    lvTrans.Clear;
    Running := 0;
    Node := FFacade.Listar.Head;
    while Node <> nil do
    begin
      T := Node^.Value;
      if T.TypeChar = 'C' then
        Running := Running + T.Amount
      else
        Running := Running - T.Amount;

      Item := lvTrans.Items.Add;
      Item.Caption := IntToStr(T.Id);
      Item.SubItems.Add(FormatDateTime('dd/mm/yyyy hh:nn', T.TxDate));
      if T.TypeChar = 'C' then
         Item.SubItems.Add('Crédito')
      else
         Item.SubItems.Add('Débito');
      Item.SubItems.Add(CurrToStr(T.Amount));
      Item.SubItems.Add(CurrToStr(Running));
      Item.SubItems.Add(T.Description);

      Node := Node^.Next;
    end;
    UpdateSaldo;
  finally
    lvTrans.Items.EndUpdate;
  end;
end;

function TFrmMain.SelectedId: Integer;
begin
  Result := 0;
  if Assigned(lvTrans.Selected) then
    Result := StrToIntDef(lvTrans.Selected.Caption, 0);
end;

procedure TFrmMain.UpdateSaldo;
begin
  lblSaldo.Caption := 'Saldo: ' + CurrToStr(FFacade.SaldoAtual);
end;

end.