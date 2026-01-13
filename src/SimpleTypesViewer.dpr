program SimpleTypesViewer;

uses
  System.StartUpCopy,
  FMX.Forms,
  SimpleTypesMain in 'SimpleTypesMain.pas' {SimpleTypeViewForm},
  uByteFrame in 'uByteFrame.pas' {frmByte: TFrame};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TSimpleTypeViewForm, SimpleTypeViewForm);
  Application.Run;
end.
