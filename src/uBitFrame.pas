unit uBitFrame;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants, 
  FMX.Types, FMX.Graphics, FMX.Controls, FMX.Forms, FMX.Dialogs, FMX.StdCtrls, FMX.Controls.Presentation;

type
  TfrmBit = class(TFrame)
    btnAllOn: TButton;
    btnAllToggle: TButton;
    ckBit2: TCheckBox;
    ckBit3: TCheckBox;
    ckBit4: TCheckBox;
    ckBit5: TCheckBox;
    ckBit6: TCheckBox;
    ckBit7: TCheckBox;
    ckBit8: TCheckBox;
    ckBit1: TCheckBox;
    lblBitIndex: TLabel;
    Button1: TButton;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

{$R *.fmx}

end.
