program ExtratoBancario;

uses
  Vcl.Forms,
  uMain in 'src\Forms\uMain.pas' {FrmMain},
  uDM in 'src\Infra\uDM.pas' {DM: TDataModule},
  uTransaction in 'src\Model\uTransaction.pas',
  uLinkedList in 'src\Infra\uLinkedList.pas',
  uStrategy in 'src\Infra\uStrategy.pas',
  uRepository in 'src\Infra\uRepository.pas',
  uFacade in 'src\Infra\uFacade.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDM, DM);
  Application.CreateForm(TFrmMain, FrmMain);
  Application.Run;
end.