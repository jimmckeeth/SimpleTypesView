unit uByteFrame;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Graphics, FMX.Controls, FMX.Forms, FMX.Dialogs, FMX.StdCtrls,
  FMX.Controls.Presentation, FMX.Objects;

type
  TfrmByte = class(TFrame)


  private
    btnAllOn: TButton;
    btnAllToggle: TButton;
    ckBit1: TCheckBox;
    ckBit2: TCheckBox;
    ckBit3: TCheckBox;
    ckBit4: TCheckBox;
    ckBit5: TCheckBox;
    ckBit6: TCheckBox;
    ckBit7: TCheckBox;
    ckBit8: TCheckBox;
    lblByteIndex: TLabel;
    btnRandom: TButton;
    lblByteValue: TLabel;
    FOnChange: TNotifyEvent;
    FMouseButtons: TShiftState;
    FBits: array [1..8] of TCheckBox;
    FInvert: Boolean;
    function GetByteIndex: Integer;
    function GetValue: Byte;
    procedure SetByteIndex(const Value: Integer);
    procedure SetValue(const Value: Byte);
    procedure btnAllOnClick(Sender: TObject);
    procedure btnAllToggleClick(Sender: TObject);
    procedure btnRandomClick(Sender: TObject);
    procedure ckBitChange(Sender: TObject);
    procedure ckBitMouseEnter(Sender: TObject);
    procedure ckBitMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Single);
    procedure SetInvert(const Value: Boolean);
    procedure DoChange;

  public

    procedure Show; override;
    constructor Create(AOwner: TComponent); override;

  published
    { Public declarations }
    property Invert: Boolean read FInvert write SetInvert;
    property ByteIndex: Integer read GetByteIndex write SetByteIndex;
    property ByteValue: Byte read GetValue write SetValue;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

implementation

{$R *.fmx}

{ TfrmByte }

procedure TfrmByte.btnAllOnClick(Sender: TObject);
begin
  // If value is already 255 (All On), switch to 0 (All Off).
  // Otherwise, switch to 255.
  if ByteValue = $FF then
    ByteValue := $00
  else
    ByteValue := $FF;
  DoChange;
end;

procedure TfrmByte.btnAllToggleClick(Sender: TObject);
begin
  // Invert the current bits (NOT operation)
  ByteValue := not ByteValue;
  DoChange;
end;

procedure TfrmByte.btnRandomClick(Sender: TObject);
begin
  // Generate a random byte (0..255)
  ByteValue := Random($100);
  DoChange;
end;

procedure TfrmByte.ckBitChange(Sender: TObject);
begin
  DoChange;
  lblByteValue.Text := '$'+IntToHex(GetValue, 1);
end;

constructor TfrmByte.Create(AOwner: TComponent);
begin
  inherited;

  FInvert := False;

  btnAllOn := TButton.Create(Self);
  btnAllToggle := TButton.Create(Self);
  ckBit1 := TCheckBox.Create(Self);
  ckBit2 := TCheckBox.Create(Self);
  ckBit3 := TCheckBox.Create(Self);
  ckBit4 := TCheckBox.Create(Self);
  ckBit5 := TCheckBox.Create(Self);
  ckBit6 := TCheckBox.Create(Self);
  ckBit7 := TCheckBox.Create(Self);
  ckBit8 := TCheckBox.Create(Self);
  FBits[1] := ckBit1;
  FBits[2] := ckBit2;
  FBits[3] := ckBit3;
  FBits[4] := ckBit4;
  FBits[5] := ckBit5;
  FBits[6] := ckBit6;
  FBits[7] := ckBit7;
  FBits[8] := ckBit8;

  lblByteIndex := TLabel.Create(Self);
  btnRandom := TButton.Create(Self);
  lblByteValue := TLabel.Create(Self);

  for var I := 1 to 8 do
  begin
    FBits[i].Name := 'ckBit' + IntToStr(I);
    FBits[i].TabOrder := I + 1;
    FBits[i].Text := '';
    FBits[i].Hint := 'Bit ' + IntToStr(I);
    FBits[i].ShowHint := True;
    FBits[i].OnChange := ckBitChange;
    FBits[i].OnMouseMove := ckBitMouseMove;
    FBits[i].OnMouseEnter := ckBitMouseEnter;
    FBits[i].Position.X := (I - 1) * 12;
    FBits[i].Position.Y := 22;
    FBits[i].Width := 15;
    FBits[i].Parent := Self;
  end;
  Width := 8 * 12 + 4;

  const BtnWidth = 18;
  const BtnSpace = 0;
  const BtnHeight = 20;

  btnRandom.Name := 'btnRandom';
  btnRandom.Hint := 'Random';
  btnRandom.TabOrder := 2;
  btnRandom.Text := 'r';
  btnRandom.OnClick := btnRandomClick;
  btnRandom.Width := BtnWidth;
  btnRandom.Height := BtnHeight;
  btnRandom.Position.X := width - BtnWidth;
  btnRandom.Position.Y := 1;
  btnRandom.Parent := Self;

  btnAllToggle.Name := 'btnAllToggle';
  btnAllToggle.Hint := 'Toggle';
  btnAllToggle.TabOrder := 1;
  btnAllToggle.Text := 't';
  btnAllToggle.OnClick := btnAllToggleClick;
  btnAllToggle.Width := BtnWidth;
  btnAllToggle.Height := BtnHeight;
  btnAllToggle.Position.X := btnRandom.Position.X - BtnWidth - BtnSpace;
  btnAllToggle.Position.Y := 1;
  btnAllToggle.Parent := Self;

  btnAllOn.Name := 'btnAllOn';
  btnAllOn.Hint := 'All on/off';
  btnAllOn.TabOrder := 0;
  btnAllOn.Text := 'a';
  btnAllOn.OnClick := btnAllOnClick;
  btnAllOn.Width := BtnWidth;
  btnAllOn.Height := BtnHeight;
  btnAllOn.Position.X := btnAllToggle.Position.X - BtnWidth - BtnSpace;
  btnAllOn.Position.Y := 1;
  btnAllOn.Parent := Self;

  lblByteIndex.Name := 'lblByteIndex';
  lblByteIndex.Text := '0';
  lblByteIndex.Hint := 'Index';
  lblByteIndex.ShowHint := True;
  lblByteIndex.HitTest := True;
  lblByteIndex.Position.X := 2;
  lblByteIndex.Position.Y := 3;
  lblByteIndex.Parent := Self;

  lblByteValue.Name := 'lblByteValue';
  lblByteValue.AutoSize := True;
  lblByteValue.Text := '$00';
  lblByteValue.Hint := 'Value';
  lblByteValue.ShowHint := True;
  lblByteValue.HitTest := True;
  lblByteValue.Position.X := 20;
  lblByteValue.Position.Y := 3;
  lblByteValue.Parent := Self;
end;

procedure TfrmByte.DoChange;
begin
  if Assigned(FOnChange) then
    FOnChange(Self);
end;

procedure TfrmByte.SetInvert(const Value: Boolean);
begin
  FInvert := Value;

  if FInvert then
  begin
    for var I := 1 to 8 do
      FBits[i].Position.Y := 0;

    btnAllOn.Position.Y := 21;
    btnRandom.Position.Y := 21;
    btnAllToggle.Position.Y := 21;
    lblByteIndex.Position.Y := 23;
    lblByteValue.Position.Y := 23;
  end
  else
  begin
    for var I := 1 to 8 do
      FBits[i].Position.Y := 22;

    btnAllOn.Position.Y := 1;
    btnRandom.Position.Y := 1;
    btnAllToggle.Position.Y := 1;
    lblByteIndex.Position.Y := 3;
    lblByteValue.Position.Y := 3;
  end;
end;

procedure TfrmByte.ckBitMouseEnter(Sender: TObject);
begin
  if ssLeft in FMouseButtons  then
    (Sender as TCheckBox).IsChecked := not (Sender as TCheckBox).IsChecked;
end;

procedure TfrmByte.ckBitMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Single);
begin
  FMouseButtons := Shift;
end;

function TfrmByte.GetByteIndex: Integer;
begin
  // Returns 0 if text is invalid, otherwise returns the index number
  Result := lblByteIndex.Tag;
end;

function TfrmByte.GetValue: Byte;
begin
  Result := 0;
  // Construct the byte from the 8 checkboxes
  // assuming ckBit1 is LSB (1) and ckBit8 is MSB (128)
  if ckBit1.IsChecked then Result := Result or $01;
  if ckBit2.IsChecked then Result := Result or $02;
  if ckBit3.IsChecked then Result := Result or $04;
  if ckBit4.IsChecked then Result := Result or $08;
  if ckBit5.IsChecked then Result := Result or $10;
  if ckBit6.IsChecked then Result := Result or $20;
  if ckBit7.IsChecked then Result := Result or $40;
  if ckBit8.IsChecked then Result := Result or $80;
end;

procedure TfrmByte.SetByteIndex(const Value: Integer);
begin
  lblByteIndex.Text := Value.ToHexString(1);
  Tag := Value;
end;

procedure TfrmByte.SetValue(const Value: Byte);
begin
  var OldChange := FOnChange;
  FOnChange := nil;
  try
    // Update the checkboxes based on the byte bits
    ckBit1.IsChecked := (Value and $01) <> 0;
    ckBit2.IsChecked := (Value and $02) <> 0;
    ckBit3.IsChecked := (Value and $04) <> 0;
    ckBit4.IsChecked := (Value and $08) <> 0;
    ckBit5.IsChecked := (Value and $10) <> 0;
    ckBit6.IsChecked := (Value and $20) <> 0;
    ckBit7.IsChecked := (Value and $40) <> 0;
    ckBit8.IsChecked := (Value and $80) <> 0;
  finally
    FOnChange := OldChange;
  end;
  lblByteValue.Text := '$'+IntToHex(Value, 1);
end;

procedure TfrmByte.Show;
begin
  inherited;
end;

end.
