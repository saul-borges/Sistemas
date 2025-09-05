program Igreja;

uses
  Vcl.Forms,
  Unit_Principal in 'Unit_Principal.pas' {frm_Principal},
  Unit_Password in 'Unit_Password.pas' {frm_Password};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(Tfrm_Password, frm_Password);
  Application.Run;
end.
