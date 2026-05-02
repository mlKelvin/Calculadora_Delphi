unit Calculos;

interface

uses
  System.SysUtils, vcl.Dialogs;

type
  tCalculos = class
  private
    procedure RetornarOperacao(sCalculo: String; var fOperandoEsquerda: Double; var cOperador: Char; var fOperandoDireita: Double);
    function Calcular(fOperandoEsquerda, fOperandoDireita: Double; cOperador: Char): Double;
    function OperacaoValida(fOperandoEsquerda, fOperandoDireita: Double; cOperador: Char): Boolean;
    function RetornarPercentual(fValor, fPercentual: Double): Double;
  public
    function SomarDisplay(sCalculo: String): String;
  end;


implementation

{ tCalculos }

function tCalculos.Calcular(fOperandoEsquerda, fOperandoDireita: Double;
  cOperador: Char): Double;
begin
  Result := 0;
  case cOperador of
    '+': Result := fOperandoEsquerda + fOperandoDireita;
    '-': Result := fOperandoEsquerda - fOperandoDireita;
    '/': Result := fOperandoEsquerda / fOperandoDireita;
    '*': Result := fOperandoEsquerda * fOperandoDireita;
    '√': Result := Sqrt(fOperandoDireita);
  end;
end;

function tCalculos.OperacaoValida(fOperandoEsquerda, fOperandoDireita: Double; cOperador: Char): Boolean;
begin
  Result := True;
  case cOperador of
    '/':
      begin
        if (fOperandoEsquerda = 0) or
           (fOperandoDireita = 0) then
          Result := False;
      end;
    '%':
      begin
        Result := False;
      end;
  end;
end;

procedure tCalculos.RetornarOperacao(sCalculo: String;
  var fOperandoEsquerda: Double; var cOperador: Char;
  var fOperandoDireita: Double);
var
  i: integer;
  sCalcAux: String;
begin
  sCalcAux := StringReplace(sCalculo, sLineBreak, EmptyStr, [rfReplaceAll]);

  if sCalcAux[1] = '√' then
  begin
    cOperador := '√';
    fOperandoDireita := StrToFloatDef(Copy(sCalcAux, 2, Length(sCalcAux)), 0);
    exit;
  end;


  for i:= 1 to Length(sCalcAux) do
    if CharInSet(sCalcAux[i], ['+', '-', '*', '/']) then
    begin
      fOperandoEsquerda := StrToFloatDef(Copy(sCalcAux, 1, i-1), 0);

      cOperador := sCalcAux[i];

      if sCalcAux[Length(sCalcAux)] = '%' then
      begin
        fOperandoDireita := StrToFloatDef(Copy(sCalcAux, i+1, Length(sCalcAux) - (i+1)), 0);
        fOperandoDireita := RetornarPercentual(fOperandoEsquerda, fOperandoDireita);
      end
      else
        fOperandoDireita := StrToFloatDef(Copy(sCalcAux, i+1, Length(sCalcAux)), 0);
    end;
end;

function tCalculos.RetornarPercentual(fValor, fPercentual: Double): Double;
begin
  Result := (fValor / 100) * fPercentual;
end;

function tCalculos.SomarDisplay(sCalculo: String): String;
var
  fOperandoEsquerda, fOperandoDireita, fResultado: Double;
  cOperador: char;
begin
  Result := ''; fOperandoEsquerda := 0; fOperandoDireita := 0;

  RetornarOperacao(sCalculo, fOperandoEsquerda, cOperador, fOperandoDireita);

  if OperacaoValida(fOperandoEsquerda, fOperandoDireita, cOperador) then
  begin
    fResultado := Calcular(fOperandoEsquerda, fOperandoDireita, cOperador);
    Result := FloatToStr(fResultado);
  end
  else
    Result := 'Inválido';

end;

end.
