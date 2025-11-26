program SimpleTypesViewer;

uses
  System.StartUpCopy,
  FMX.Forms,
  SimpleTypesMain in 'SimpleTypesMain.pas' {SimpleTypeViewForm},
  uBitFrame in 'uBitFrame.pas' {frmBit: TFrame};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TSimpleTypeViewForm, SimpleTypeViewForm);
  Application.Run;
end.
