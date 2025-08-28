unit UArray;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Samples.Spin;

type
  TForm1 = class(TForm)
    Button1: TButton;
    Label1: TLabel;
    SpinEditTanggal: TSpinEdit;
    Label2: TLabel;
    Label3: TLabel;
    SpinEditBulan: TSpinEdit;
    SpinEditTahun: TSpinEdit;
    Label4Hasil: TLabel;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
type
x = string[7] ; const
faktorbln : array[1..12] of byte = (0,3,3,6,1,4,6,2,5,0,3,5);
hari : array[0..8] of x=(' Minggu' ,' Senin' ,' Selasa' ,' ' ,' Rabu' ,' Kamis' ,
' ' ,'Jumat' ,' Sabtu' );
 var
 hr : string;
 j1,j2,j3,j4 : integer;
 tanggal,bulan,tahun : integer;
begin
   tanggal := strtoint(SpinEditTanggal.Text) ;
   bulan := strtoint(SpinEditBulan.Text) ;
   tahun := strtoint(SpinEditTahun.Text) ;
   if tahun > 1900 then tahun := tahun - 1900;
   j1 := trunc(tahun * 365.25) ;
   j2 := j1 + faktorbln [bulan];
   if (tahun/4= int (tahun/4)) and (bulan < 3) then j2 := j2-1;
   j3:= j2 + tanggal;
   j4:= trunc(frac(j3/7) * 10);
   hr:= Hari[j4];
   Label4Hasil.Caption:='Hari pada tanggal '+SpinEditTanggal.Text+ '/'+SpinEditBulan.Text+'/'+ SpinEditTahun. Text+' adalah '+hr+'';
end;

end.
