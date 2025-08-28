object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 276
  ClientWidth = 550
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object Label1: TLabel
    Left = 56
    Top = 72
    Width = 41
    Height = 15
    Caption = 'Tanggal'
  end
  object Label2: TLabel
    Left = 56
    Top = 116
    Width = 30
    Height = 15
    Caption = 'Bulan'
  end
  object Label3: TLabel
    Left = 56
    Top = 160
    Width = 32
    Height = 15
    Caption = 'Tahun'
  end
  object Label4Hasil: TLabel
    Left = 224
    Top = 216
    Width = 41
    Height = 15
    Caption = 'Tanggal'
  end
  object Button1: TButton
    Left = 288
    Top = 108
    Width = 81
    Height = 33
    Caption = 'Proses'
    TabOrder = 0
    OnClick = Button1Click
  end
  object SpinEditTanggal: TSpinEdit
    Left = 128
    Top = 69
    Width = 121
    Height = 24
    MaxValue = 0
    MinValue = 0
    TabOrder = 1
    Value = 0
  end
  object SpinEditBulan: TSpinEdit
    Left = 128
    Top = 113
    Width = 121
    Height = 24
    MaxValue = 0
    MinValue = 0
    TabOrder = 2
    Value = 0
  end
  object SpinEditTahun: TSpinEdit
    Left = 128
    Top = 157
    Width = 121
    Height = 24
    MaxValue = 0
    MinValue = 0
    TabOrder = 3
    Value = 0
  end
end
