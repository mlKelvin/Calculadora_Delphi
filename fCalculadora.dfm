object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 264
  ClientWidth = 249
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object btnNum1: TButton
    Left = 40
    Top = 176
    Width = 35
    Height = 25
    Caption = '1'
    TabOrder = 0
    OnClick = btnNum1Click
  end
  object btnNum2: TButton
    Left = 81
    Top = 176
    Width = 35
    Height = 25
    Caption = '2'
    TabOrder = 1
    OnClick = btnNum2Click
  end
  object btnNum3: TButton
    Left = 122
    Top = 176
    Width = 35
    Height = 25
    Caption = '3'
    TabOrder = 2
    OnClick = btnNum3Click
  end
  object btnNum4: TButton
    Left = 40
    Top = 145
    Width = 35
    Height = 25
    Caption = '4'
    TabOrder = 3
    OnClick = btnNum4Click
  end
  object btnNum5: TButton
    Left = 81
    Top = 145
    Width = 35
    Height = 25
    Caption = '5'
    TabOrder = 4
    OnClick = btnNum5Click
  end
  object btnNum6: TButton
    Left = 122
    Top = 145
    Width = 35
    Height = 25
    Caption = '6'
    TabOrder = 5
    OnClick = btnNum6Click
  end
  object btnNum7: TButton
    Left = 40
    Top = 114
    Width = 35
    Height = 25
    Caption = '7'
    TabOrder = 6
    OnClick = btnNum7Click
  end
  object btnNum8: TButton
    Left = 81
    Top = 114
    Width = 35
    Height = 25
    Caption = '8'
    TabOrder = 7
    OnClick = btnNum8Click
  end
  object btnNum9: TButton
    Left = 122
    Top = 114
    Width = 35
    Height = 25
    Caption = '9'
    TabOrder = 8
    OnClick = btnNum9Click
  end
  object btnNum0: TButton
    Left = 81
    Top = 207
    Width = 35
    Height = 25
    Caption = '0'
    TabOrder = 9
    OnClick = btnNum0Click
  end
  object btnVirgula: TButton
    Left = 122
    Top = 207
    Width = 35
    Height = 25
    Caption = ','
    TabOrder = 10
    OnClick = btnVirgulaClick
  end
  object btnIgual: TButton
    Left = 163
    Top = 207
    Width = 35
    Height = 25
    Caption = '='
    TabOrder = 11
    OnClick = btnIgualClick
  end
  object btnApagar: TButton
    Left = 40
    Top = 83
    Width = 35
    Height = 25
    Caption = #9003
    TabOrder = 12
    OnClick = btnApagarClick
  end
  object btnApagarTudo: TButton
    Left = 81
    Top = 83
    Width = 35
    Height = 25
    Caption = #55357#56785
    TabOrder = 13
    OnClick = btnApagarTudoClick
  end
  object btnSoma: TButton
    Left = 163
    Top = 176
    Width = 35
    Height = 25
    Caption = '+'
    TabOrder = 14
    OnClick = btnSomaClick
  end
  object btnSubtracao: TButton
    Left = 163
    Top = 145
    Width = 35
    Height = 25
    Caption = '-'
    TabOrder = 15
    OnClick = btnSubtracaoClick
  end
  object btnMultiplicacao: TButton
    Left = 163
    Top = 114
    Width = 35
    Height = 25
    Caption = 'x'
    TabOrder = 16
    OnClick = btnMultiplicacaoClick
  end
  object btnDivisao: TButton
    Left = 163
    Top = 83
    Width = 35
    Height = 25
    Caption = '/'
    TabOrder = 17
    OnClick = btnDivisaoClick
  end
  object btnPorcentagem: TButton
    Left = 122
    Top = 83
    Width = 35
    Height = 25
    Caption = '%'
    TabOrder = 18
    OnClick = btnPorcentagemClick
  end
  object btnRaiz: TButton
    Left = 40
    Top = 207
    Width = 35
    Height = 25
    Caption = #8730
    TabOrder = 19
    OnClick = btnRaizClick
  end
  object mDisplay: TMemo
    Left = 40
    Top = 8
    Width = 158
    Height = 68
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 20
    WordWrap = False
  end
end
