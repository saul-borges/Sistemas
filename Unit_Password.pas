unit Unit_Password;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Mask,
  Vcl.ExtCtrls, System.IniFiles, Vcl.Imaging.jpeg;

type
  Tfrm_Password = class(TForm)
    edtUser: TLabeledEdit;
    edtPassword: TLabeledEdit;
    btnEnter: TButton;
    btnCancel: TButton;
    stbAbout: TStatusBar;
    imgLoggin: TImage;
    procedure btnCancelClick(Sender: TObject);
    procedure btnEnterClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frm_Password: Tfrm_Password;

implementation

uses
  Unit_Principal;  //frm_Principal: Tfrm_Principal;
{$R *.dfm}

procedure Tfrm_Password.btnCancelClick(Sender: TObject);
begin
  Close;
end;

procedure Tfrm_Password.btnEnterClick(Sender: TObject);
var
  Ini: TIniFile;
  Usuario, Senha: string;
begin
  Usuario := edtUser.Text;
  Ini := TIniFile.Create(ExtractFilePath(Application.ExeName) + 'usuario.ini');
  try
    Senha := Ini.ReadString('Usuarios', Usuario, '');
    if (Senha <> '') and (Senha = edtPassword.Text) then
    begin
      frm_Principal := Tfrm_Principal.Create(Self);
//      frm_Principal := Tfrm_Principal.Create(nil);
      frm_Principal.Show;
      Self.Hide;
//      frm_Password.Close;
    end
    else
      ShowMessage('Usuário ou Senha inválidos!');
  finally
    Ini.Free;
  end;
end;

procedure Tfrm_Password.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := TCloseAction.caFree;
  frm_Password := nil;
end;

end.
