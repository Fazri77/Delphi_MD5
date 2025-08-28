unit Umain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus;

type
  TFmain = class(TForm)
    MainMenu1: TMainMenu;
    Close1: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure Close1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Fmain: TFmain;

implementation

{$R *.dfm}

uses Ulogin;

procedure TFmain.Close1Click(Sender: TObject);
begin
   Application.Terminate;
end;

procedure TFmain.FormShow(Sender: TObject);
begin
     Application.CreateForm(TFlogin,Flogin) ;
        Flogin.Show;
end;

end.
