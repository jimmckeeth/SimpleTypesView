unit SimpleTypesMain;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  System.Rtti, FMX.Grid.Style, FMX.Grid, FMX.ScrollBox, Generics.Collections, Generics.Defaults,
  FMX.Controls.Presentation, FMX.StdCtrls, FMX.Layouts, FMX.Objects, System.TypInfo,
  FMX.ListBox, FMX.TabControl, FMX.Memo.Types, FMX.Memo, uByteFrame;
  {$M+}

type
  TypeUnion = record
    const
      GuidIndex = 10;
      ShortStringIndex = 11;
      WideCharIndex = 12;
      Real48Index = 6;
      BytesIndex = 0;
//      AnsiShortStringIndex = 13;
//      AnsiLongStringIndex = 14;
    case byte of
      BytesIndex: (AsBytes: array [0..15] of Byte);
      1: (AsCardinal: Cardinal);
      2: (AsInteger: Integer);
      3: (AsInt64: Int64);
      4: (AsSingle: Single);
      5: (AsDouble: Double);
      Real48Index: (AsReal48: Real48);
      7: (AsExtended: Extended);
      8: (AsCurrency: Currency);
      9: (AsComp: Comp);
      GuidIndex: (AsGuid: TGUID);
      ShortStringIndex: (AsShortString: string[15]);
      WideCharIndex: (AsWideChar: array [0..7] of WideChar);
      //AnsiShortStringIndex: (AsAnsiString: AnsiString);
  end;
  type
  TSimpleTypeViewForm = class(TForm)
    SideLayout: TLayout;
    Line2: TLine;
    Line1: TLine;
    Line10: TLine;
    HexLayout: TLayout;
    Label1: TSpeedButton;
    Label2: TSpeedButton;
    Label3: TSpeedButton;
    Label4: TSpeedButton;
    Label5: TSpeedButton;
    Label6: TSpeedButton;
    Label7: TSpeedButton;
    Label8: TSpeedButton;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    SpeedButton12: TSpeedButton;
    SpeedButton13: TSpeedButton;
    SpeedButton14: TSpeedButton;
    SpeedButton15: TSpeedButton;
    TrackLayout: TLayout;
    TrackBar1: TTrackBar;
    Label25: TLabel;
    TrackBar2: TTrackBar;
    Label26: TLabel;
    TrackBar3: TTrackBar;
    Label27: TLabel;
    TrackBar4: TTrackBar;
    Label28: TLabel;
    TrackBar5: TTrackBar;
    Label29: TLabel;
    TrackBar6: TTrackBar;
    Label30: TLabel;
    TrackBar7: TTrackBar;
    Label31: TLabel;
    TrackBar8: TTrackBar;
    Label32: TLabel;
    TrackBar9: TTrackBar;
    Label33: TLabel;
    TrackBar10: TTrackBar;
    Label34: TLabel;
    TrackBar12: TTrackBar;
    Label35: TLabel;
    TrackBar11: TTrackBar;
    Label36: TLabel;
    TrackBar13: TTrackBar;
    Label37: TLabel;
    TrackBar14: TTrackBar;
    Label38: TLabel;
    TrackBar15: TTrackBar;
    Label39: TLabel;
    TrackBar16: TTrackBar;
    Label40: TLabel;
    Layout4: TLayout;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    ZeroLayout: TLayout;
    zero1: TSpeedButton;
    zero2: TSpeedButton;
    zero3: TSpeedButton;
    zero4: TSpeedButton;
    zero5: TSpeedButton;
    zero6: TSpeedButton;
    zero7: TSpeedButton;
    zero8: TSpeedButton;
    SpeedButton5: TSpeedButton;
    SpeedButton6: TSpeedButton;
    SpeedButton7: TSpeedButton;
    SpeedButton8: TSpeedButton;
    SpeedButton16: TSpeedButton;
    SpeedButton17: TSpeedButton;
    SpeedButton18: TSpeedButton;
    SpeedButton19: TSpeedButton;
    StringGrid1: TStringGrid;
    StringColumn1: TStringColumn;
    StringColumn2: TStringColumn;
    StringColumn3: TStringColumn;
    ToolBar1: TToolBar;
    SpeedButton9: TSpeedButton;
    SpeedButton10: TSpeedButton;
    SpeedButton11: TSpeedButton;
    SpeedButton21: TSpeedButton;
    FloatSize: TComboBox;
    FloatValue: TComboBox;
    Layout1: TLayout;
    pnlBytes: TLayout;
    procedure FormCreate(Sender: TObject);
    procedure TrackBar1Change(Sender: TObject);
    procedure TrackBar1MouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Single);
    procedure TrackBar1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Single);
    procedure zero1Click(Sender: TObject);
    procedure Label1Click(Sender: TObject);
    procedure StringGrid1EditingDone(Sender: TObject; const ACol,
      ARow: Integer);
    procedure StringGrid1CellClick(const Column: TColumn;
      const Row: Integer);
    procedure SpeedButton9Click(Sender: TObject);
    procedure SpeedButton10Click(Sender: TObject);
    procedure SpeedButton11Click(Sender: TObject);
    procedure SpeedButton21Click(Sender: TObject);
    procedure FloatValueChange(Sender: TObject);
    procedure ByteFrameChange(Sender: TObject);
  private
    { Private declarations }
    Trackers: TObjectList<TTrackBar>;
    HexDisplays: TObjectList<TSpeedButton>;
    ZeroButtons: TObjectList<TSpeedButton>;
    TheValue: TypeUnion;
    TrackerUpdating: Boolean;
    Brush: TStrokeBrush;
    FByteFrames: array [0..15] of TfrmByte;

    procedure TrackBarTracking(bar: TtrackBar; x, y: Single);
    procedure UpdateDisplay;
    procedure PopulateGrid;
    procedure UpdateTrackers;
    procedure RandomizeSliders;
    procedure AllMax;
    procedure AllZeros;
    function CountFrom(const Start, Increment: Single; Memo: TMemo; ShowLabel: TLabel): UInt64;
    procedure CreateFrames;
  end;

var
  SimpleTypeViewForm: TSimpleTypeViewForm;

implementation

{$R *.fmx}

const
  MinInteger = -2147483648;
  MaxInt64 = 9223372036854775807;
  MinInt64 = -9223372036854775808;

function BytesToHexString(const Bytes: array of byte): string;
var
  i: Integer;
begin
  Result := '';
  for i := 0 to High(Bytes) do
    Result := Result + IntToHex(Bytes[i], 2);
end;

procedure TSimpleTypeViewForm.PopulateGrid;
begin
  var ctx := TRttiContext.Create;
  try
    var TypeData := ctx.GetType(TypeInfo(TypeUnion));
    var Fields := TypeData.GetFields;
    StringGrid1.RowCount := Length(Fields);
    for var I := 0 to Pred(Length(Fields)) do
    begin
      StringGrid1.Cells[0,i] := Fields[i].Name;

      if Assigned(Fields[I].FieldType) then
      begin
        StringGrid1.Cells[2, i] := Fields[I].FieldType.TypeSize.ToString;
        case i of
          TheValue.GuidIndex : StringGrid1.Cells[1, i] := TheValue.AsGuid.ToString;
        else
          StringGrid1.Cells[1, i] := Fields[I].GetValue(@TheValue).ToString;
        end;
      end
      else
      begin
        case i of
          TheValue.BytesIndex: begin
            StringGrid1.Cells[1, I] := BytesToHexString(TheValue.AsBytes);
            StringGrid1.Cells[2, I] := Length(TheValue.AsBytes).ToString;
          end;
          TheValue.Real48Index: begin
            StringGrid1.Cells[1, I] := FloatToStr(TheValue.AsReal48);
            StringGrid1.Cells[2, I] := SizeOf(TheValue.AsReal48).ToString;
          end;
          TheValue.ShortStringIndex: begin
            StringGrid1.Cells[2, I] := (SizeOf(TheValue.AsShortString)*SizeOf(TheValue.AsShortString[1])).ToString;
            StringGrid1.Cells[1, i] := string(TheValue.AsShortString);
          end;
          TheValue.WideCharIndex: begin
            StringGrid1.Cells[2, I] := (Length(TheValue.AsWideChar)*SizeOf(TheValue.AsWideChar[1])).ToString;
            StringGrid1.Cells[1, i] := TheValue.AsWideChar;
          end;
        end;
      end;
    end;
  finally
    ctx.Free;
  end;

end;

function ControlXSort(const Left, Right: TControl): Integer;
begin
  if Left.Position.X < Right.Position.X then
    Result := -1
  else if Left.Position.X > Right.Position.X then
    Result := 1
  else
    Result := 0;
end;

function SpeedButtonSort(const Left, Right: TSpeedButton): Integer;
begin
  Result := ControlXSort(Left, Right);
end;

function TrackBarSort(const Left, Right: TTrackBar): Integer;
begin
  Result := ControlXSort(Left, Right);
end;

function TSimpleTypeViewForm.CountFrom(const Start, Increment: Single; Memo: TMemo; ShowLabel: TLabel): UInt64;
begin
  Result := 0;
  AllZeros;
  TheValue.AsSingle := Start;
  var lastValue: Single := Start - 1;

  while TheValue.AsSingle < Single.PositiveInfinity do
  begin
    if TheValue.AsSingle = lastValue then
    begin
      ShowLabel.Text := Format('%.8x = %e',[TheValue.AsCardinal, TheValue.AsSingle]);
      Memo.Lines.Add(ShowLabel.Text);
      Memo.Lines.Add(Result.ToString);
      Memo.GoToTextEnd;
      break;
    end;
    lastValue := TheValue.AsSingle;

    TheValue.AsSingle := TheValue.AsSingle + Increment;
    if TheValue.AsCardinal mod $FFF = 0 then
    begin
      ShowLabel.Text := Format('%.8x = %e',[TheValue.AsCardinal, TheValue.AsSingle]);
      Application.ProcessMessages;
    end;
    if TheValue.AsCardinal mod $FFFF = 0 then
    begin
      Memo.Lines.Add(ShowLabel.Text);
      Memo.GoToTextEnd;
      Application.ProcessMessages;
    end;
    Inc(Result);
  end;
  UpdateTrackers;
end;

procedure TSimpleTypeViewForm.FloatValueChange(Sender: TObject);
begin
  FillChar(TheValue, SizeOf(TheValue), #0);
  case FloatSize.ItemIndex of
    0: case FloatValue.ItemIndex of
         1: TheValue.AsSingle := Single.NaN;
         2: TheValue.AsSingle := Single.MinValue;
         3: TheValue.AsSingle := Single.MaxValue;
         4: TheValue.AsSingle := Single.PositiveInfinity;
         5: TheValue.AsSingle := Single.NegativeInfinity;
         6: TheValue.AsSingle := Single.Epsilon;
       end;
    1: case FloatValue.ItemIndex of
         1: TheValue.AsDouble := Double.NaN;
         2: TheValue.AsDouble := Double.MinValue;
         3: TheValue.AsDouble := Double.MaxValue;
         4: TheValue.AsDouble := Double.PositiveInfinity;
         5: TheValue.AsDouble := Double.NegativeInfinity;
         6: TheValue.AsDouble := Double.Epsilon;
       end;
    2: case FloatValue.ItemIndex of
         1: TheValue.AsExtended := Extended.NaN;
         2: TheValue.AsExtended := Extended.MinValue;
         3: TheValue.AsExtended := Extended.MaxValue;
         4: TheValue.AsExtended := Extended.PositiveInfinity;
         5: TheValue.AsExtended := Extended.NegativeInfinity;
         6: TheValue.AsExtended := Extended.Epsilon;
       end;
  end;
  UpdateTrackers;
end;

procedure TSimpleTypeViewForm.CreateFrames;
const
  FrameHeight = 38;
  FrameWidth = 114;
  FrameVSpace = 0;
  FrameHSpace = 15;
begin
  for var I := 1 to 16 do
  begin
    var LFrame := TfrmByte.Create(Self);
    LFrame.Parent := pnlBytes;
    LFrame.Name := 'frmByte' + I.ToString;

    LFrame.Height := FrameHeight;
    LFrame.Width := FrameWidth;
    LFrame.Position.X := ((I - 1) div 2) * (FrameWidth + FrameHSpace);
    LFrame.Position.Y := ((I - 1) mod 2) * FrameHeight;

    // Store in array and set properties
    FByteFrames[I - 1] := LFrame;
    LFrame.ByteIndex := I - 1;
    LFrame.Invert := not Odd(I);
    LFrame.OnChange := ByteFrameChange;
  end;
end;

procedure TSimpleTypeViewForm.FormCreate(Sender: TObject);
begin
  CreateFrames;

  TrackerUpdating := False;
  Brush :=  TStrokeBrush.Create(TBrushKind.Solid, TAlphaColors.Black);

  ZeroButtons := TObjectList<TSpeedButton>.Create;
  for var i := 0 to pred(ZeroLayout.ChildrenCount) do
  begin
    if ZeroLayout.Children[i] is TSpeedButton then
      ZeroButtons.Add(ZeroLayout.Children[i] as TSpeedButton);
  end;
  ZeroButtons.Sort(TComparer<TSpeedButton>.Construct(SpeedButtonSort));
  Trackers := TObjectList<TTrackBar>.Create;
  for var i := 0 to pred(TrackLayout.ChildrenCount) do
  begin
    if TrackLayout.Children[i] is TTrackBar then
      Trackers.Add(TrackLayout.Children[i] as TTrackBar);
  end;
  Trackers.Sort(TComparer<TTrackBar>.Construct(TrackBarSort));
  HexDisplays := TObjectList<TSpeedButton>.Create;
  for var i := 0 to pred(HexLayout.ChildrenCount) do
  begin
    if HexLayout.Children[i] is TSpeedButton then
      HexDisplays.Add(HexLayout.Children[i] as TSpeedButton);
  end;
  HexDisplays.Sort(TComparer<TSpeedButton>.Construct(SpeedButtonSort));

  FillChar(TheValue, SizeOf(TheValue), #0);

  PopulateGrid;
  RandomizeSliders;


end;

procedure TSimpleTypeViewForm.TrackBar1Change(Sender: TObject);
begin
  if TrackerUpdating then exit;
  UpdateDisplay;
end;

procedure TSimpleTypeViewForm.UpdateTrackers;
begin
  TrackerUpdating := True;
  try
    for var i := 0 to Pred(Trackers.Count) do
    begin
      Trackers[i].Value := 255 - TheValue.AsBytes[i];//inverted
    end;
  finally
    TrackerUpdating := False;
  end;
  UpdateDisplay;
end;

procedure TSimpleTypeViewForm.UpdateDisplay;
begin
  for var i := 0 to pred(Trackers.Count) do
  begin
    TheValue.AsBytes[i] := 255-Trunc(Trackers[i].Value);
    HexDisplays[i].Text := Format('$%x',[TheValue.AsBytes[i]]);
    // The Tracker's thumb is a child only after it renders on the screen. Before then it is nil
    if Trackers[i].ChildrenCount >= 1 then
    begin
      // The thumb is Children[0] after it renders, which changes the order
      var innerLabel := Trackers[i].Children[pred(Trackers[i].ChildrenCount)] as TLabel;
      innerLabel.Position.Y := (Trackers[i].Value/Trackers[i].Max) * Trackers[i].Height;
      // Make sure the thumb exists
      if Assigned(Trackers[i].Thumb) then
      begin
        if Trackers[i].Value < Trackers[i].Max/2 then
          innerLabel.Position.Y := innerLabel.Position.Y + Trackers[i].Thumb.Height/2
        else
          innerLabel.Position.Y := innerLabel.Position.Y - Trackers[i].Thumb.Height*2;
      end;

      innerLabel.Text := IntToStr(Round(255-Trackers[i].Value));
    end;
  end;
  PopulateGrid;
end;

procedure TSimpleTypeViewForm.StringGrid1EditingDone(Sender: TObject; const ACol, ARow: Integer);
begin
  var StringValue := StringGrid1.Cells[1, ARow];
  case ARow of
    TheValue.BytesIndex:;
    TheValue.Real48Index: TheValue.AsReal48 := StrToFloat(StringValue);
    TheValue.ShortStringIndex: TheValue.AsShortString := ShortString(StringValue);
    TheValue.WideCharIndex: begin
      for var i := 0 to pred(Length(TheValue.AsWideChar)) do
        if i < Length(StringValue) then
          TheValue.AsWideChar[i] := StringValue[i+1];
    end;
  end;
  var ctx := TRttiContext.Create;
  try
    var TypeData := ctx.GetType(TypeInfo(TypeUnion));
    var Fields := TypeData.GetFields;
    if Assigned(Fields[ARow].FieldType) then
    begin
      case Fields[ARow].FieldType.TypeKind of
        tkInteger, tkInt64: Fields[ARow].SetValue(@TheValue, StrToInt(StringValue));
        tkFloat: Fields[ARow].SetValue(@TheValue, StrToFloat(StringValue));
        tkString: Fields[ARow].SetValue(@TheValue, StringValue);
      end;
    end;
  finally
    ctx.Free;
  end;

  UpdateTrackers;
  UpdateDisplay;
end;

procedure TSimpleTypeViewForm.AllMax;
begin
  TrackerUpdating := True;
  try
    for var i := 0 to Pred(Trackers.Count) do
      Trackers[i].Value := Trackers[i].Min;//inverted.
  finally
    TrackerUpdating := False;
  end;
  UpdateDisplay;

end;

procedure TSimpleTypeViewForm.SpeedButton10Click(Sender: TObject);
begin
  AllMax;
end;

procedure TSimpleTypeViewForm.RandomizeSliders();
begin
  TrackerUpdating := True;
  try
    for var i := 0 to Pred(Trackers.Count) do
      Trackers[i].Value := Random(Trunc(Trackers[i].Max));
  finally
    TrackerUpdating := False;
  end;
  UpdateDisplay;
end;

procedure TSimpleTypeViewForm.SpeedButton11Click(Sender: TObject);
begin
  RandomizeSliders;
end;

procedure TSimpleTypeViewForm.SpeedButton21Click(Sender: TObject);
begin
  FillChar(TheValue, SizeOf(TheValue), #0);
  TheValue.AsInteger := MaxInt;
  UpdateTrackers;
end;

procedure TSimpleTypeViewForm.AllZeros;
begin
  TrackerUpdating := True;
  try
    for var i := 0 to Pred(Trackers.Count) do
      Trackers[i].Value := Trackers[i].Max; //inverted.
  finally
    TrackerUpdating := False;
  end;
  UpdateDisplay;
end;

procedure TSimpleTypeViewForm.ByteFrameChange(Sender: TObject);
begin
  if Sender is TfrmByte then
  begin
    var fb := TfrmByte(Sender);
    Trackers.Items[fb.Index].Value := $FF - fb.ByteValue;
  end;
end;

procedure TSimpleTypeViewForm.SpeedButton9Click(Sender: TObject);
begin
  AllZeros;
end;

procedure TSimpleTypeViewForm.StringGrid1CellClick(const Column: TColumn;
  const Row: Integer);
begin
  if Column.ReadOnly or (Row = TheValue.GuidIndex) then
    StringGrid1.Options := StringGrid1.Options - [TGridOption.Editing]
  else
    StringGrid1.Options := StringGrid1.Options + [TGridOption.Editing]
end;

procedure TSimpleTypeViewForm.Label1Click(Sender: TObject);
begin
  for var i := 0 to pred(HexDisplays.Count) do
  begin
    if Sender = HexDisplays[i] then
    begin
      Trackers[i].Value := Trackers[i].Min; //inverted.
      Exit;
    end;
  end;
end;

procedure TSimpleTypeViewForm.TrackBarTracking(bar: TtrackBar; x, y: Single);
begin
  y := y - bar.Position.Y;
  bar.Value := bar.Max * (y/bar.Height);
end;

procedure TSimpleTypeViewForm.zero1Click(Sender: TObject);
begin
  for var i := 0 to pred(ZeroButtons.Count) do
  begin
    if Sender = ZeroButtons[i] then
      Trackers[i].Value := Trackers[i].Max; // inverted.
  end;
end;

procedure TSimpleTypeViewForm.TrackBar1MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Single);
begin
  if ssLeft in Shift then
    TrackBarTracking(Sender as TTrackBar, X, Y);
end;

procedure TSimpleTypeViewForm.TrackBar1MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Single);
begin
  if ssLeft in Shift then
  begin
    var bar := (Sender as TTrackBar);
    TrackBarTracking(bar, x, y);
  end;
end;

end.
