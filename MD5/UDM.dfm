object DM: TDM
  Height = 1080
  Width = 1440
  PixelsPerInch = 144
  object UniConnection1: TUniConnection
    ProviderName = 'MySQL'
    Port = 3306
    Database = 'pos klmpk 4'
    Username = 'root'
    Server = 'localhost'
    Connected = True
    Left = 96
    Top = 24
  end
  object MySQLUniProvider1: TMySQLUniProvider
    Left = 256
    Top = 24
  end
  object Qtemp: TUniQuery
    Connection = UniConnection1
    Left = 88
    Top = 160
  end
end
