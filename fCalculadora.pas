unit fCalculadora;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Calculos;

type
  TForm1 = class(TForm)
    btnNum1: TButton;
    btnNum2: TButton;
    btnNum3: TButton;
    btnNum4: TButton;
    btnNum5: TButton;
    btnNum6: TButton;
    btnNum7: TButton;
    btnNum8: TButton;
    btnNum9: TButton;
    btnNum0: TButton;
    btnVirgula: TButton;
    btnIgual: TButton;
    btnApagar: TButton;
    btnApagarTudo: TButton;
    btnSoma: TButton;
    btnSubtracao: TButton;
    btnMultiplicacao: TButton;
    btnDivisao: TButton;
    btnPorcentagem: TButton;
    btnRaiz: TButton;
    mDisplay: TMemo;
    procedure btnApagarTudoClick(Sender: TObject);
    procedure btnNum0Click(Sender: TObject);
    procedure btnNum1Click(Sender: TObject);
    procedure btnNum2Click(Sender: TObject);
    procedure btnNum3Click(Sender: TObject);
    procedure btnNum4Click(Sender: TObject);
    procedure btnNum5Click(Sender: TObject);
    procedure btnNum6Click(Sender: TObject);
    procedure btnNum7Click(Sender: TObject);
    procedure btnNum8Click(Sender: TObject);
    procedure btnNum9Click(Sender: TObject);
    procedure btnVirgulaClick(Sender: TObject);
    procedure btnApagarClick(Sender: TObject);
    procedure btnSomaClick(Sender: TObject);
    procedure btnSubtracaoClick(Sender: TObject);
    procedure btnMultiplicacaoClick(Sender: TObject);
    procedure btnDivisaoClick(Sender: TObject);
    procedure btnPorcentagemClick(Sender: TObject);
    procedure btnRaizClick(Sender: TObject);
    procedure btnIgualClick(Sender: TObject);
  private
    procedure ApagarTudo;
    procedure ApagarUltimoValorInserido;
    procedure AdicionarNumero(Numero: String);
    procedure AdicionarOperacao(Operacao: String);
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.AdicionarNumero(Numero: String);
begin
  mDisplay.Text := mDisplay.Text + Numero;
end;

procedure TForm1.AdicionarOperacao(Operacao: String);
begin
  mDisplay.Lines.Add(Operacao + sLineBreak);
end;

procedure TForm1.ApagarTudo;
begin
  mDisplay.Clear;
end;

procedure TForm1.ApagarUltimoValorInserido;
var
  sValorDisplayAux: String;
begin
  sValorDisplayAux := mDisplay.Text;
  Delete(sValorDisplayAux, sValorDisplayAux.Length, 1);
  mDisplay.Text := sValorDisplayAux;
end;

procedure TForm1.btnApagarClick(Sender: TObject);
begin
  ApagarUltimoValorInserido;
end;

procedure TForm1.btnApagarTudoClick(Sender: TObject);
begin
  ApagarTudo;
end;

procedure TForm1.btnDivisaoClick(Sender: TObject);
begin
  AdicionarOperacao('/');
end;

procedure TForm1.btnIgualClick(Sender: TObject);
var
  tCalc: tCalculos;
  sDisplayAux: String;
begin
  tCalc := tCalculos.Create;
  try
    sDisplayAux := tCalc.SomarDisplay(mDisplay.Text);
    ApagarTudo;
    mDisplay.Text := sDisplayAux;
  finally
    FreeAndNil(tCalc);
  end;
end;

procedure TForm1.btnMultiplicacaoClick(Sender: TObject);
begin
  AdicionarOperacao('*');
end;

procedure TForm1.btnNum0Click(Sender: TObject);
begin
  AdicionarNumero('0');
end;

procedure TForm1.btnNum1Click(Sender: TObject);
begin
  AdicionarNumero('1');
end;

procedure TForm1.btnNum2Click(Sender: TObject);
begin
  AdicionarNumero('2');
end;

procedure TForm1.btnNum3Click(Sender: TObject);
begin
  AdicionarNumero('3');
end;

procedure TForm1.btnNum4Click(Sender: TObject);
begin
  AdicionarNumero('4');
end;

procedure TForm1.btnNum5Click(Sender: TObject);
begin
  AdicionarNumero('5');
end;

procedure TForm1.btnNum6Click(Sender: TObject);
begin
  AdicionarNumero('6');
end;

procedure TForm1.btnNum7Click(Sender: TObject);
begin
  AdicionarNumero('7');
end;

procedure TForm1.btnNum8Click(Sender: TObject);
begin
  AdicionarNumero('8');
end;

procedure TForm1.btnNum9Click(Sender: TObject);
begin
  AdicionarNumero('9');
end;

procedure TForm1.btnPorcentagemClick(Sender: TObject);
begin
  AdicionarOperacao('%');
end;

procedure TForm1.btnRaizClick(Sender: TObject);
begin
  AdicionarOperacao('√');
end;

procedure TForm1.btnSomaClick(Sender: TObject);
begin
  AdicionarOperacao('+');
end;

procedure TForm1.btnSubtracaoClick(Sender: TObject);
begin
  AdicionarOperacao('-');
end;

procedure TForm1.btnVirgulaClick(Sender: TObject);
begin
  AdicionarNumero(',');
end;

end.
