program SimpleTypesViewer;

uses
  System.StartUpCopy,
  FMX.Forms,
  SimpleTypesMain in 'SimpleTypesMain.pas' {Form26};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm26, Form26);
  Application.Run;
end.
