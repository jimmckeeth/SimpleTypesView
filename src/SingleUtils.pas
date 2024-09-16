unit SingleUtils;

interface

uses
  SysUtils,
  TypInfo;

function SingleNaNQuietPositive: Single;
function SingleNaNQuietNegative: Single;
function SingleNaNSignalingPositive: Single;
function SingleNaNSignalingNegative: Single;

procedure MakeSignaling(var NaN: Single);

function SingleToHex(const Value: Single): string;
procedure WritelnSingleDetails(const Value: Single);
function ByteToBinaryStr(const value: Byte): string;
function is_Signaling(const NaN: Single): Boolean;
function NaNDetails(const Value: Single): string;

implementation

function SingleNaNQuietPositive: Single;
begin
  // 0 11111111 10000000000000000000000
  // $7FC00000
  Result := 0;
  Result.Sign := False;
  Result.Exp := 255;
  Result.Frac := 4194304;
end;

function SingleNaNQuietNegative: Single;
begin
  // 1 11111111 10000000000000000000000
  // $FFC00000
  Result := 0;
  Result.Sign := True;
  Result.Exp := 255;
  Result.Frac := 4194304;
end;

function SingleNaNSignalingPositive: Single;
begin
  // 0 11111111 00000000000000000000001
  // $7F800001
  Result := 0.0;
  Result.Sign := False;
  Result.Exp := 255;
  Result.Frac := 1;
  Assert(Result.Frac = 1);
  Assert(is_Signaling(Result));
  Assert(Result.IsNan);
end;

function SingleNaNSignalingNegative: Single;
begin
  // 1 11111111 00000000000000000000001
  // $FF800001
  Result := 0.0;
  Result.Sign := True;
  Result.Exp := 255;
  Result.Frac := 1;
  Assert(Result.Frac = 1);
  Assert(is_Signaling(Result));
  Assert(Result.IsNan);
end;

function NaNDetails(const Value: Single): string;
begin
  if value.IsNan then
  begin
    if is_Signaling(value) then
      Result := 'NaN is Signaling'
    else
      Result := 'NaN is Quiet';
  end else
    Result := 'Not a NaN';
end;

procedure MakeSignaling(var NaN: Single);
begin
  NaN.Frac := NaN.Frac and not (1 shl 22);
end;

function is_Signaling(const NaN: Single): Boolean;
begin
  Result := NaN.IsNan and (NaN.Frac and $400000 = 0);
end;

function ByteToBinaryStr(const value: Byte): string;
begin
  Result := '';
  for var idx := 7 downto 0 do
  begin
    if (value and (1 shl idx)) <> 0 then
      Result := Result + '1'
    else
      Result := Result + '0';
  end;
end;

function Int32ToBinaryStr(const value: Int32): string;
begin
  Result := '';
  for var idx := 32 downto 0 do
  begin
    if (value and (1 shl value)) <> 0 then
      Result := Result + '1'
    else
      Result := Result + '0';
  end;
end;

function UInt64ToBinaryStr(const value: UInt64): string;
begin
  Result := '';
  for var idx := 64 downto 0 do
  begin
    if (value and (1 shl value)) <> 0 then
      Result := Result + '1'
    else
      Result := Result + '0';
  end;
end;

function SingleToHex(const Value: Single): string;
// Reverses Delphi's default of Little Endian (LSB) to Big Endian (MSB)
begin
  Result := '';
  for var i := pred(Value.Size) downto 0 do
  begin
    Result := Result + Value.Bytes[i].ToHexString;
  end;
end;

function ExponentToBinaryStr(const Value: Single): string;
begin
  var Exponent := Value.Exp;
  // Convert exponent to binary string (8 bits)
  Result := '';
  for var i := 7 downto 0 do
    Result := Result + IntToStr((Exponent shr i) and 1);
end;

function FractionToBinaryStr(const Value: Single): string;
begin
  var Fraction := Value.Frac;
  // Convert fraction to binary string (23 bits)
  Result := '';
  for var i := 22 downto 0 do
    Result := Result + IntToStr((Fraction shr i) and 1);
end;

function SingleToBinaryStr(Value: Single): string;
begin
   // Convert exponent to binary string (8 bits)
  var ExponentStr := ExponentToBinaryStr(Value);
  var FractionStr := FractionToBinaryStr(Value);

  // Build the final result: Sign | Exponent | Fraction
  Result := IntToStr(Ord(Value.Sign)) + ' | ' + ExponentStr + ' | ' + FractionStr;
end;

procedure WritelnSingleDetails(const Value: Single);
begin
  Writeln('Value of: ',sLineBreak, Value);
  Writeln('Special  '#9': ', GetEnumName(TypeInfo(TFloatSpecial), Ord(Value.SpecialType)));
  Writeln('Sign     '#9': ', Value.Sign, ' / ',Ord(Value.Sign));
  Writeln(Format('Exponent '#9': %0:d / $%0:x / %s', [Value.Exp, ExponentToBinaryStr(Value)]));
  Writeln(Format('Fraction '#9': %0:d / $%0:x / %s', [Value.Frac, FractionToBinaryStr(Value)]));
  Writeln(Format('Size     '#9': %d bytes / %d bits', [Value.Size, Value.Size * 8]));
  Writeln('Hex(BE MSB)'#9': $', SingleToHex(Value));
  Writeln(SingleToBinaryStr(Value));
end;

end.
