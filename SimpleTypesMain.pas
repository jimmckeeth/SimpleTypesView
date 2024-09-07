unit SimpleTypesMain;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  System.Rtti, FMX.Grid.Style, FMX.Grid, FMX.ScrollBox, Generics.Collections, Generics.Defaults,
  FMX.Controls.Presentation, FMX.StdCtrls, FMX.Layouts, FMX.Objects, System.TypInfo,
  FMX.ListBox;
  {$M+}

type
  TypeUnion = record
    const
      GuidIndex = 10;
      ShortStringIndex = 11;
      WideCharIndex = 12;
      Real48Index = 6;
      BytesIndex = 0;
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
  end;
  type
  TSimpleTypeViewForm = class(TForm)
    TrackBar1: TTrackBar;
    StringGrid1: TStringGrid;
    StringColumn1: TStringColumn;
    TrackBar2: TTrackBar;
    TrackBar3: TTrackBar;
    TrackBar4: TTrackBar;
    StringColumn2: TStringColumn;
    TrackBar5: TTrackBar;
    TrackBar6: TTrackBar;
    TrackBar7: TTrackBar;
    TrackBar8: TTrackBar;
    HexLayout: TLayout;
    TrackLayout: TLayout;
    SideLayout: TLayout;
    Layout4: TLayout;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    ZeroLayout: TLayout;
    zero1: TSpeedButton;
    zero2: TSpeedButton;
    zero3: TSpeedButton;
    zero4: TSpeedButton;
    zero5: TSpeedButton;
    zero6: TSpeedButton;
    zero7: TSpeedButton;
    zero8: TSpeedButton;
    Label1: TSpeedButton;
    Label2: TSpeedButton;
    Label3: TSpeedButton;
    Label4: TSpeedButton;
    Label5: TSpeedButton;
    Label6: TSpeedButton;
    Label7: TSpeedButton;
    Label8: TSpeedButton;
    TrackBar9: TTrackBar;
    TrackBar10: TTrackBar;
    Label19: TLabel;
    Label20: TLabel;
    Line10: TLine;
    TrackBar12: TTrackBar;
    TrackBar11: TTrackBar;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    Label17: TLabel;
    Label18: TLabel;
    SpeedButton5: TSpeedButton;
    SpeedButton6: TSpeedButton;
    SpeedButton7: TSpeedButton;
    SpeedButton8: TSpeedButton;
    StringColumn3: TStringColumn;
    ToolBar1: TToolBar;
    SpeedButton9: TSpeedButton;
    SpeedButton10: TSpeedButton;
    SpeedButton11: TSpeedButton;
    Line1: TLine;
    Line2: TLine;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    SpeedButton12: TSpeedButton;
    SpeedButton13: TSpeedButton;
    SpeedButton14: TSpeedButton;
    SpeedButton15: TSpeedButton;
    TrackBar13: TTrackBar;
    TrackBar14: TTrackBar;
    TrackBar15: TTrackBar;
    TrackBar16: TTrackBar;
    SpeedButton16: TSpeedButton;
    SpeedButton17: TSpeedButton;
    SpeedButton18: TSpeedButton;
    SpeedButton19: TSpeedButton;
    SpeedButton21: TSpeedButton;
    FloatSize: TComboBox;
    FloatValue: TComboBox;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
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
  private
    { Private declarations }
    Trackers: TObjectList<TTrackBar>;
    HexDisplays: TObjectList<TSpeedButton>;
    ZeroButtons: TObjectList<TSpeedButton>;
    TheValue: TypeUnion;
    TrackerUpdating: Boolean;
    Brush: TStrokeBrush;

    procedure TrackBarTracking(bar: TTrackBar; x, y: Single);
    procedure UpdateDisplay;
    procedure PopulateGrid;
    procedure UpdateTrackers;
    procedure RandomizeSliders;
    procedure AllMax;
  public
    { Public declarations }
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

procedure TSimpleTypeViewForm.FloatValueChange(Sender: TObject);
begin
  case FloatSize.ItemIndex of
    0: case FloatValue.ItemIndex of
         0: TheValue.AsSingle := Single.NaN;
         1: TheValue.AsSingle := Single.MinValue;
         2: TheValue.AsSingle := Single.MaxValue;
         3: TheValue.AsSingle := Single.PositiveInfinity;
         4: TheValue.AsSingle := Single.NegativeInfinity;
         5: TheValue.AsSingle := Single.Epsilon;
       end;
    1: case FloatValue.ItemIndex of
         0: TheValue.AsDouble := Double.NaN;
         1: TheValue.AsDouble := Double.MinValue;
         2: TheValue.AsDouble := Double.MaxValue;
         3: TheValue.AsDouble := Double.PositiveInfinity;
         4: TheValue.AsDouble := Double.NegativeInfinity;
         5: TheValue.AsDouble := Double.Epsilon;
       end;
    2: case FloatValue.ItemIndex of
         0: TheValue.AsExtended := Extended.NaN;
         1: TheValue.AsExtended := Extended.MinValue;
         2: TheValue.AsExtended := Extended.MaxValue;
         3: TheValue.AsExtended := Extended.PositiveInfinity;
         4: TheValue.AsExtended := Extended.NegativeInfinity;
         5: TheValue.AsExtended := Extended.Epsilon;
       end;
  end;
  UpdateTrackers;
end;

procedure TSimpleTypeViewForm.FormCreate(Sender: TObject);
begin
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
  TheValue.AsInteger := MaxInt;
  UpdateTrackers;
end;

procedure TSimpleTypeViewForm.SpeedButton9Click(Sender: TObject);
begin
  TrackerUpdating := True;
  try
    for var i := 0 to Pred(Trackers.Count) do
      Trackers[i].Value := Trackers[i].Max;//inverted.
  finally
    TrackerUpdating := False;
  end;
  UpdateDisplay;
end;

procedure TSimpleTypeViewForm.StringGrid1CellClick(const Column: TColumn;
  const Row: Integer);
begin
  if Column.ReadOnly or (Row = TheValue.BytesIndex) or (Row = TheValue.GuidIndex) then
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

procedure TSimpleTypeViewForm.TrackBarTracking(bar: TTrackBar; x,y: Single);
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
  if not (sender is TTrackBar) then ShowMessage((Sender as TControl).Name);
  if ssLeft in Shift then
    TrackBarTracking(Sender as TTrackBar, X, Y);
end;

procedure TSimpleTypeViewForm.TrackBar1MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Single);
begin
  if not (sender is TTrackBar) then ShowMessage((Sender as TControl).Name);

  if ssLeft in Shift then
  begin
    var bar := (Sender as TTrackBar);
    TrackBarTracking(bar, x, y);
  end;
end;

end.
