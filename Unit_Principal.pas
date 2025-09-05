unit Unit_Principal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Buttons, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls, Vcl.Menus, Vcl.StdCtrls, System.ImageList, Vcl.ImgList;

type
  Tfrm_Principal = class(TForm)
    mmPrincipal: TMainMenu;
    pnlBotoes: TPanel;
    imgButton: TImage;
    btnMembos: TSpeedButton;
    btnCelulas: TSpeedButton;
    btnEventos: TSpeedButton;
    btnFinancas: TSpeedButton;
    btnPatrimonio: TSpeedButton;
    btnVoluntariado: TSpeedButton;
    btnPermissoes: TSpeedButton;
    btnNotificacoes: TSpeedButton;
    btnIndicadores: TSpeedButton;
    ilProjeto: TImageList;
    btnteste: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frm_Principal: Tfrm_Principal;

implementation

{$R *.dfm}

procedure Tfrm_Principal.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := TCloseAction.caFree;
  frm_Principal := nil;
end;

end.
