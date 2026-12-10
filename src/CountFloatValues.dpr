program CountFloatValues;

{$APPTYPE CONSOLE}

uses
  SysUtils,
  TypInfo,
  SingleUtils;

function NextAfter(value, target: Single): Single;
var
  AsUInt32: UInt32 absolute Result; // Use signed 32-bit integer for bit manipulation
begin
  // Handle NaN cases
  if value.IsNan or target.IsNan then
    Exit(Single.NaN);

  // If value equals target, return value (no movement required)
  if value = target then
    Exit(value);

  // Handle transition from zero explicitly (moving toward target)
  if value = 0 then
  begin
    if target > 0 then
      Result := Single.Epsilon  // Smallest positive subnormal number
    else
      Result := -Single.Epsilon; // Smallest negative subnormal number
    Exit;
  end;

  var sign := Value.Sign;

  Result := Abs(Value);

  // Move towards target by incrementing or decrementing the bit pattern
  Inc(AsUInt32);


  Result.Sign := sign;


  // If the result is infinite, return the target instead
  if not target.IsInfinity and  Result.IsInfinity then
  begin
    writeln;
    writeln('-----');
    writeln('Next value is Infinite!');
    writeln('-----');
    Exit(target);
  end;
end;


procedure DisplaySingle(value: Single);
begin
  Writeln(value);
end;

function CountBetween(const Start, Finish: Single): UInt64;
begin
  Writeln('Counting from ',Start,' to ',Finish, ' (32-bit Single precision)');
  Result := 0;
  {$IFDEF DEBUG}
  Writeln('------------');
  Writeln('Start Value');
  DisplaySingle(Start);
  Writeln('------------');
  Writeln('Finish Value ');
  DisplaySingle(Finish);
  Writeln('------------');
  {$ENDIF}

  if Start = Finish then exit;

  var value := start;
  //var previous: Single;
  repeat
    var previous := value;
    value := Nextafter(value, finish);
    Inc(Result);
    {$IFDEF DEBUG}
    if Result mod 10000 = 0 then Write(result, ' = ',Value,#$D);
    {$ENDIF}
    if (previous = Value) or (Value.IsNan) or (Value.IsInfinity) then
    begin
      writeln;
      if (previous = Value) then
        Writeln('break on infinite loop!')
      else if Value.IsNan then
        Writeln('Break on NaN')
      else if Value.IsPositiveInfinity then
        Writeln('Break on +Inf')
      else if Value.IsNegativeInfinity then
        Writeln('Break on -Inf')
      else
        Writeln('Break on other inifinity....');
      break;
    end;

  until value >= finish;
  Writeln(result, ' = ',value);
  Writeln;
end;

procedure Spacing;
begin
  Writeln;
  Writeln('------------------------------------');
  Writeln;
end;

begin
  WriteLn('Distinct values : ', CountBetween(1,2));  // 8388608
  Spacing;
  WriteLn('Distinct values : ', CountBetween(0,1));   // 1065353216
  Spacing;
  WriteLn('Distinct values : ', CountBetween(1, Single.PositiveInfinity));  // 1073741824
  Spacing;
  WriteLn('Distinct values : ', CountBetween(0, Single.PositiveInfinity));  // 2139095040
  Spacing;
  WriteLn('Distinct values : ', CountBetween(2, Single.PositiveInfinity));  // 1065353216
  Spacing;
  WriteLn('Distinct values : ', CountBetween(Single.Epsilon, Single.PositiveInfinity));  // 1065353216
  Spacing;
  WriteLn('Distinct values : ', CountBetween(-0.0, 0));  // 0
  Spacing;
  WriteLn('Distinct values : ', CountBetween(-1, 0));  // 1073741824 -- Infinity
  Spacing;
  WriteLn('Distinct values : ', CountBetween(-1, 0.0));  // 1073741824  -- Infinity
  Spacing;
  WriteLn('Distinct values : ', CountBetween(-2, -1));  // 1073741824  -- Infinity

  ReadLn;
end.

