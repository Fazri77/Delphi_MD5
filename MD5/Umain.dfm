object Fmain: TFmain
  Left = 0
  Top = 0
  Caption = 'Fmain'
  ClientHeight = 424
  ClientWidth = 618
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  OnShow = FormShow
  TextHeight = 15
  object MainMenu1: TMainMenu
    Left = 240
    Top = 48
    object Close1: TMenuItem
      Caption = 'Close '
      OnClick = Close1Click
    end
  end
end
