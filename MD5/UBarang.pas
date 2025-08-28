unit UBarang;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.ExtCtrls,
  Vcl.DBCtrls;

type
  TFtambah_edit_barang = class(TForm)
    Label1: TLabel;
    Edkodebarang: TEdit;
    Label2: TLabel;
    Ednamabarang: TEdit;
    Eddeskripsi: TEdit;
    Label3: TLabel;
    cbsatuan: TComboBox;
    Label4: TLabel;
    Edstokawal: TEdit;
    Edstokmin: TEdit;
    Edhargajual: TEdit;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Chflg_aktif: TCheckBox;
    Panel1: TPanel;
    Button1: TButton;
    Splitter1: TSplitter;
    Btsimpan: TButton;
    procedure Chflg_aktifClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BtsimpanClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Ftambah_edit_barang: TFtambah_edit_barang;

implementation

{$R *.dfm}

uses UDM, MyFunction, Ulistbarang;

procedure TFtambah_edit_barang.BtsimpanClick(Sender: TObject);
begin
  if Edkodebarang.Text='' then
begin
Messagedlg ('Kode Barang Tidak Boleh Kosong', mtWarning, [Mbok],0);
Exit;
end;
if Ednamabarang.Text='' then
begin
Messagedlg ('Nama Barang Tidak Boleh Kosong', mtWarning, [Mbok],0);
Exit;
end;
if Eddeskripsi.Text='' then
begin
Messagedlg('Deskripsi Barang Tidak Boleh Kosong', mtWarning, [Mbok],0);
Exit;
end;
    //Tambah
 if status_simpan=1 then
 begin
with dm.Qtemp do
begin
Close;
SQL.Clear;
SQL.Text:='INSERT INTO barang (kode_barang, nama_barang, deskripsi,'+
'satuan, stokawal, stokmin, hargajual, flg_aktif) VALUES ('+
QuotedStr (Edkodebarang.Text)+','+
QuotedStr (Ednamabarang.Text)+','+
QuotedStr(Eddeskripsi.Text)+','+
QuotedStr(cbsatuan.Text)+','+
QuotedStr (Edstokawal.Text)+','+
QuotedStr (Edstokmin.Text)+','+
QuotedStr (Edhargajual.Text)+','+
IntToStr(Cflg_aktif)+')';
Execute;
end;
Messagedlg ('Tambah Data Berhasil', MtInformation, [Mbok], 0);
end;
//edit
 if status_simpan=2 then
 begin

with dm.Qtemp do
begin
Close;
SQL.Clear;
SQL.Text:='UPDATE barang SET '+
'nama_barang= '+QuotedStr (Ednamabarang.Text)+','+
'deskripsi= '+QuotedStr (Eddeskripsi.Text)+','+
'satuan= '+QuotedStr(cbsatuan.Text)+','+
'stokawal= '+QuotedStr (Edstokawal.Text)+','+
'stokmin= '+QuotedStr (Edstokmin.Text)+','+
'hargajual= '+QuotedStr (Edhargajual.Text)+','+
'flg_aktif= '+IntToStr(Cflg_aktif) +
' WHERE kode_barang= '+QuotedStr (Edkodebarang.Text);
Execute;
end;

Messagedlg ('Ubah Data Berhasil', MtInformation, [Mbok],0);
end;
Flistbarang.btrefreshClick(Sender);
Close;
 end;



procedure TFtambah_edit_barang.Button1Click(Sender: TObject);
begin
close;
end;

procedure TFtambah_edit_barang.Chflg_aktifClick(Sender: TObject);
begin
   if Chflg_aktif.Checked then
   Cflg_aktif :=1
   else
   Cflg_aktif :=0;

end;

procedure TFtambah_edit_barang.FormShow(Sender: TObject);
begin
    if Cflg_aktif=1 then
       Chflg_aktif.Checked:=True
    else
       Chflg_aktif.Checked:=False;
end;

end.
