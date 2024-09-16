program SimpleTypesViewer;

uses
  System.StartUpCopy,
  FMX.Forms,
  SimpleTypesMain in 'SimpleTypesMain.pas' {SimpleTypeViewForm};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TSimpleTypeViewForm, SimpleTypeViewForm);
  Application.Run;
end.
