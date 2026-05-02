program Calculadora;

uses
  Vcl.Forms,
  fCalculadora in 'fCalculadora.pas' {Form1},
  Calculos in 'Calculos.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
