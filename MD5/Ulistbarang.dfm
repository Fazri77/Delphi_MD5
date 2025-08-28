object Flistbarang: TFlistbarang
  Left = 0
  Top = 0
  Caption = 'Flistbarang'
  ClientHeight = 617
  ClientWidth = 1084
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnShow = FormShow
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1001
    Height = 113
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 80
      Width = 21
      Height = 15
      Caption = 'Cari'
    end
    object Bttambah: TButton
      Left = 1
      Top = 1
      Width = 112
      Height = 64
      Caption = 'Tambah'
      TabOrder = 0
      OnClick = BttambahClick
    end
    object Btedit: TButton
      Left = 119
      Top = 1
      Width = 112
      Height = 64
      Caption = 'Edit'
      TabOrder = 1
      OnClick = BteditClick
    end
    object Bthapus: TButton
      Left = 237
      Top = 1
      Width = 112
      Height = 64
      Caption = 'Hapus'
      TabOrder = 2
      OnClick = BthapusClick
    end
    object btrefresh: TButton
      Left = 355
      Top = 1
      Width = 112
      Height = 64
      Caption = 'Refresh'
      TabOrder = 3
      OnClick = btrefreshClick
    end
    object Edcari: TEdit
      Left = 56
      Top = 77
      Width = 201
      Height = 23
      TabOrder = 4
      OnChange = EdcariChange
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 119
    Width = 1001
    Height = 506
    DataSource = UniDataSource1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    OnDblClick = DBGrid1DblClick
  end
  object DSHTTPServiceFileDispatcher1: TDSHTTPServiceFileDispatcher
    WebFileExtensions = <
      item
        MimeType = 'text/css'
        Extensions = 'css'
      end
      item
        MimeType = 'text/html'
        Extensions = 'html;htm'
      end
      item
        MimeType = 'application/javascript'
        Extensions = 'js'
      end
      item
        MimeType = 'image/jpeg'
        Extensions = 'jpeg;jpg'
      end
      item
        MimeType = 'image/png'
        Extensions = 'png'
      end>
    WebDirectories = <
      item
        DirectoryAction = dirInclude
        DirectoryMask = '*'
      end
      item
        DirectoryAction = dirExclude
        DirectoryMask = '\templates\*'
      end>
    Left = 1040
    Top = 32
  end
  object Qbarang: TUniQuery
    Connection = DM.UniConnection1
    SQL.Strings = (
      'SELECT * FROM barang'
      '&WHERE'
      '&ORDERBY')
    Active = True
    Left = 532
    Top = 286
    MacroData = <
      item
        Name = 'WHERE'
      end
      item
        Name = 'ORDERBY'
      end>
    object Qbarangid: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'id'
    end
    object Qbarangkode_barang: TStringField
      FieldName = 'kode_barang'
      Required = True
    end
    object Qbarangnama_barang: TStringField
      DisplayWidth = 25
      FieldName = 'nama_barang'
      Required = True
      Size = 100
    end
    object Qbarangdeskripsi: TStringField
      DisplayWidth = 25
      FieldName = 'deskripsi'
      Required = True
      Size = 250
    end
    object Qbarangsatuan: TStringField
      DisplayWidth = 15
      FieldName = 'satuan'
      Required = True
      Size = 10
    end
    object Qbarangstokawal: TFloatField
      DisplayWidth = 15
      FieldName = 'stokawal'
      Required = True
    end
    object Qbarangstokmin: TFloatField
      DisplayWidth = 15
      FieldName = 'stokmin'
      Required = True
    end
    object Qbaranghargajual: TFloatField
      DisplayWidth = 15
      FieldName = 'hargajual'
      Required = True
    end
    object Qbarangflg_aktif: TSmallintField
      DisplayWidth = 15
      FieldName = 'flg_aktif'
      Required = True
    end
  end
  object UniDataSource1: TUniDataSource
    DataSet = Qbarang
    Left = 648
    Top = 288
  end
end
