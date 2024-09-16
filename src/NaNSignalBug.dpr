// The compiler sets the quiet flag on NaN values when they are returned from a function
// More information on IEEE 754 NaN
// https://en.wikipedia.org/wiki/NaN#Quiet_NaN
program NaNSignalBug;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;//, SingleUtils in 'SingleUtils.pas';

function is_Signaling(const NaN: Single): Boolean;
begin
  Result := NaN.IsNan and (NaN.Frac and $400000 = 0);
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
  NaN.Exp := 255;
  NaN.Frac := NaN.Frac and not (1 shl 22);
  Assert(is_Signaling(NaN));
  Writeln('Correct: ',NaNDetails(NaN),#9, '// Line 33');
end;

// When a NaN is returned from a function the Signal bit is set
function SignalingNaN: Single;
begin
  Result := Single.NaN;
  Result.Frac := 1;
  MakeSignaling(Result);
  Assert(is_Signaling(Result));
  Writeln(#9,'SignalingNaN Returning',#9'// Line 43');
end;

function NestedNaN: Single;
begin
  var NaN : Single := SignalingNaN;
  // The quiet bit was set
  Writeln('WRONG!!: ',NaNDetails(NaN),#9#9, '// Line 50');
  // without returning it from a function it works fine
  MakeSignaling(NaN);
  Writeln('Correct: ',NaNDetails(NaN),#9, '// Line 53');
  Assert(is_Signaling(NaN));
  Writeln(#9,'NestedNaN Returning ',#9,'// Line 55');
  Exit(NaN);
end;


begin
  try
    var NaN : Single := NestedNaN;
    // The quiet bit was set
    Writeln('WRONG!!: ',NaNDetails(NaN),#9#9,'// Line 53');
    // without returning it from a function it works fine
    MakeSignaling(NaN);
    Writeln('Correct: ',NaNDetails(NaN),#9,'// Line 53');
    Assert(is_Signaling(NaN));

//    Writeln;
//    Writeln('-----------------');
//    Writeln;
//    Writeln('Default NaN');
//    WritelnSingleDetails(Single.NaN);
//    Writeln('-----------------');
//    Writeln;
//    Writeln('Singnaling NaN');
//    WritelnSingleDetails(NaN);
//    Writeln('-----------------');
//    Writeln;
//    Writeln('Returned from Function');
//    WritelnSingleDetails(SignalingNaN);
//    Writeln('-----------------');

  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
  readln;
end.
