unit Ulistbarang;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, DBAccess, Uni, MemDS,
  Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, Datasnap.DSHTTP, Vcl.ExtCtrls;

type
  TFlistbarang = class(TForm)
    Panel1: TPanel;
    Bttambah: TButton;
    Btedit: TButton;
    Bthapus: TButton;
    btrefresh: TButton;
    DSHTTPServiceFileDispatcher1: TDSHTTPServiceFileDispatcher;
    Label1: TLabel;
    Edcari: TEdit;
    DBGrid1: TDBGrid;
    Qbarang: TUniQuery;
    Qbarangid: TIntegerField;
    Qbarangkode_barang: TStringField;
    Qbarangnama_barang: TStringField;
    Qbarangdeskripsi: TStringField;
    Qbarangsatuan: TStringField;
    Qbarangstokawal: TFloatField;
    Qbarangstokmin: TFloatField;
    Qbaranghargajual: TFloatField;
    Qbarangflg_aktif: TSmallintField;
    UniDataSource1: TUniDataSource;
    procedure BttambahClick(Sender: TObject);
    procedure BteditClick(Sender: TObject);
    procedure BthapusClick(Sender: TObject);
    procedure btrefreshClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure EdcariChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Flistbarang: TFlistbarang;

implementation

{$R *.dfm}

uses UDM, MyFunction, UBarang;

procedure TFlistbarang.BteditClick(Sender: TObject);
begin
Application.CreateForm(TFtambah_edit_barang, Ftambah_edit_barang);
status_simpan := 2;
Ftambah_edit_barang.Edkodebarang.Text := QBarangkode_barang.AsString;
Ftambah_edit_barang.Ednamabarang.Text := QBarangnama_barang.AsString;
Ftambah_edit_barang.Eddeskripsi.Text := QBarangdeskripsi.AsString;
Ftambah_edit_barang.cbsatuan.Text := QBarangsatuan.AsString;
Ftambah_edit_barang.Edstokawal.Text := FloatToStr(QBarangstokawal.AsFloat);
Ftambah_edit_barang.Edstokmin.Text := FloatToStr(QBarangstokmin.AsFloat);
Ftambah_edit_barang.Edhargajual.Text := FloatToStr(QBaranghargajual.AsFloat);
Cflg_aktif := QBarangflg_aktif.AsInteger;
Ftambah_edit_barang.ShowModal;
Ftambah_edit_barang.Free;
end;

procedure TFlistbarang.BthapusClick(Sender: TObject);
begin
if Application.MessageBox ('Apakah anda yakin ingin menghapus data yang dipilih', 'konfirmasi',
MB_YESNO or MB_ICONINFORMATION) =idyes then
begin
with Dm.Qtemp do
begin
Close;
SQL.Clear;
SQL.Text:='DELETE FROM barang ' +
'WHERE kode_barang= '+QuotedStr (Qbarangkode_barang.AsString);
Execute;
end;
btrefreshClick(Sender);
end;
end;

procedure TFlistbarang.btrefreshClick(Sender: TObject);
begin
   if QBarang.Active then
   Qbarang.Refresh
   else
   QBarang.Open;

end;

procedure TFlistbarang.BttambahClick(Sender: TObject);
begin
Application.CreateForm(TFtambah_edit_barang,Ftambah_edit_barang);
status_simpan := 1;
Cflg_aktif := 0;
Ftambah_edit_barang.Edkodebarang.Text := Autokode('kode_barang','barang','BR');
Ftambah_edit_barang.ShowModal;
Ftambah_edit_barang.Free;
end;

procedure TFlistbarang.DBGrid1DblClick(Sender: TObject);
begin
    BteditClick(Sender);
end;

procedure TFlistbarang.EdcariChange(Sender: TObject);
begin
  QBarang.MacroByName('WHERE').Value:= 'WHERE kode_barang LIKE '+QuotedStr('%'+Edcari.Text+'%')+
' OR nama_barang LIKE '+QuotedStr('%'+Edcari.Text+'%');
if QBarang.Active then
QBarang.Refresh
else
QBarang.Open;
end;

procedure TFlistbarang.FormShow(Sender: TObject);
begin
   btrefreshClick(Sender);
end;

end.
