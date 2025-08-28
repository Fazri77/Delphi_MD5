unit Ulogin;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Buttons,
  Vcl.Imaging.jpeg;

type
  TFlogin = class(TForm)
    Panel1: TPanel;
    EdUserName: TEdit;
    EdPassword: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Image1: TImage;
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Flogin: TFlogin;

implementation

{$R *.dfm}

uses UDM, MyFunction, Umain;

procedure TFlogin.BitBtn2Click(Sender: TObject);
begin
   cNamaUser := Trim(EdUserName.Text);
   cPassSHA1 := getmd5(EdPassword.Text);

   with DM.Qtemp do
   begin
     sql.Clear;
     sql.Add('select * from user where user=' + QuotedStr(EdUserName.Text));
     sql.Add('and password=' + QuotedStr(cpassSHA1));
      Fmain.show;
     Open;
   end;
   if dm.Qtemp.RecordCount > 0 then
   begin
     HakAkses:=dm.Qtemp.fieldbyname('hak_akses').AsString;
     PIC:=dm.Qtemp.fieldbyname('user').AsString;
     cUser_id :=dm.Qtemp.fieldbyname('id').AsString;
     Flogin.Close;



   end
   else
   begin
     MessageDlg('User/Password Salah',mtWarning,[mbok],0);

     EdUserName.Clear;
     EdPassword.Clear;
     EdUserName.Setfocus;
   end;
end;

end.
