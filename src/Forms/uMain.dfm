object FrmMain: TFrmMain
  Left = 0
  Top = 0
  Caption = 'Extrato Banc'#225'rio - Teste T'#233'cnico'
  ClientHeight = 520
  ClientWidth = 820
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object lblValor: TLabel
    Left = 16
    Top = 16
    Width = 24
    Height = 13
    Caption = 'Valor'
  end
  object lblTipo: TLabel
    Left = 152
    Top = 16
    Width = 20
    Height = 13
    Caption = 'Tipo'
  end
  object lblDesc: TLabel
    Left = 288
    Top = 16
    Width = 46
    Height = 13
    Caption = 'Descri'#231#227'o'
  end
  object lblSaldo: TLabel
    Left = 16
    Top = 484
    Width = 55
    Height = 13
    Caption = 'Saldo: 0,00'
  end
  object edtValor: TEdit
    Left = 16
    Top = 36
    Width = 120
    Height = 21
    TabOrder = 0
  end
  object cbTipo: TComboBox
    Left = 152
    Top = 36
    Width = 120
    Height = 21
    Style = csDropDownList
    TabOrder = 1
  end
  object edtDesc: TEdit
    Left = 288
    Top = 36
    Width = 280
    Height = 21
    TabOrder = 2
  end
  object btnAdd: TButton
    Left = 584
    Top = 34
    Width = 75
    Height = 27
    Caption = 'Adicionar'
    TabOrder = 3
    OnClick = btnAddClick
  end
  object btnEdit: TButton
    Left = 665
    Top = 34
    Width = 75
    Height = 27
    Caption = 'Editar'
    TabOrder = 4
    OnClick = btnEditClick
  end
  object btnRemove: TButton
    Left = 746
    Top = 34
    Width = 75
    Height = 27
    Caption = 'Remover'
    TabOrder = 5
    OnClick = btnRemoveClick
  end
  object lvTrans: TListView
    Left = 16
    Top = 80
    Width = 805
    Height = 392
    Columns = <
      item
        Caption = 'ID'
        Width = 0
      end
      item
        Caption = 'Data'
        Width = 140
      end
      item
        Caption = 'Tipo'
        Width = 80
      end
      item
        Caption = 'Valor'
        Width = 100
      end
      item
        Caption = 'Saldo acumulado'
        Width = 140
      end
      item
        Caption = 'Descri'#231#227'o'
        Width = 300
      end>
    ReadOnly = True
    RowSelect = True
    TabOrder = 6
    ViewStyle = vsReport
  end
end
