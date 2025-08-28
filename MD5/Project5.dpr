program Project5;

uses
  Vcl.Forms,
  UDM in 'UDM.pas' {DM: TDataModule},
  Ulogin in 'Ulogin.pas' {Flogin},
  Umain in 'Umain.pas' {Fmain},
  MyFunction in 'MyFunction.pas',
  Ulistbarang in 'Ulistbarang.pas' {Flistbarang},
  UBarang in 'UBarang.pas' {Ftambah_edit_barang};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFlistbarang, Flistbarang);
  Application.CreateForm(TFmain, Fmain);
  Application.CreateForm(TDM, DM);
  Application.Run;
end.
