object Ftambah_edit_barang: TFtambah_edit_barang
  Left = 0
  Top = 0
  Caption = 'Ftambah_edit_barang'
  ClientHeight = 511
  ClientWidth = 632
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnShow = FormShow
  TextHeight = 15
  object Label1: TLabel
    Left = 136
    Top = 72
    Width = 91
    Height = 21
    Caption = 'Kode Barang'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsItalic]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 136
    Top = 112
    Width = 99
    Height = 21
    Caption = 'Nama Barang'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsItalic]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 136
    Top = 152
    Width = 62
    Height = 21
    Caption = 'Deskripsi'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsItalic]
    ParentFont = False
  end
  object Label4: TLabel
    Left = 136
    Top = 190
    Width = 49
    Height = 21
    Caption = 'Satuan'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsItalic]
    ParentFont = False
  end
  object Label5: TLabel
    Left = 136
    Top = 232
    Width = 69
    Height = 21
    Caption = 'Stok Awal'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsItalic]
    ParentFont = False
  end
  object Label6: TLabel
    Left = 136
    Top = 272
    Width = 60
    Height = 21
    Caption = 'Stok Min'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsItalic]
    ParentFont = False
  end
  object Label7: TLabel
    Left = 136
    Top = 309
    Width = 76
    Height = 21
    Caption = 'Harga Jual'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsItalic]
    ParentFont = False
  end
  object Edkodebarang: TEdit
    Left = 272
    Top = 74
    Width = 121
    Height = 23
    TabOrder = 0
  end
  object Ednamabarang: TEdit
    Left = 272
    Top = 114
    Width = 169
    Height = 23
    TabOrder = 1
  end
  object Eddeskripsi: TEdit
    Left = 272
    Top = 154
    Width = 201
    Height = 23
    TabOrder = 2
  end
  object cbsatuan: TComboBox
    Left = 272
    Top = 192
    Width = 145
    Height = 23
    TabOrder = 3
    Text = 'PCS'
  end
  object Edstokawal: TEdit
    Left = 272
    Top = 234
    Width = 121
    Height = 23
    TabOrder = 4
  end
  object Edstokmin: TEdit
    Left = 272
    Top = 274
    Width = 121
    Height = 23
    TabOrder = 5
  end
  object Edhargajual: TEdit
    Left = 272
    Top = 311
    Width = 121
    Height = 23
    TabOrder = 6
  end
  object Chflg_aktif: TCheckBox
    Left = 272
    Top = 352
    Width = 97
    Height = 17
    Caption = 'Flg Aktif'
    TabOrder = 7
    OnClick = Chflg_aktifClick
  end
  object Panel1: TPanel
    Left = 8
    Top = 448
    Width = 607
    Height = 65
    TabOrder = 8
    object Splitter1: TSplitter
      Left = 528
      Top = 1
      Height = 63
      Align = alRight
      ExplicitLeft = 504
      ExplicitTop = 16
      ExplicitHeight = 100
    end
    object Button1: TButton
      Left = 531
      Top = 1
      Width = 75
      Height = 63
      Align = alRight
      Caption = 'Cancel'
      TabOrder = 0
      OnClick = Button1Click
    end
    object Btsimpan: TButton
      Left = 453
      Top = 1
      Width = 75
      Height = 63
      Align = alRight
      Caption = 'Simpan'
      TabOrder = 1
      OnClick = BtsimpanClick
    end
  end
end
