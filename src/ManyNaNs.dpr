program ManyNaNs;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils,
  SingleUtils in 'SingleUtils.pas';

function RandomNan: Single;
begin
  Result := Single.NaN;
  Result.Frac := Random(MaxInt) + 1;
end;

function DistinctNaN: Single;
begin
  Result := Single.NaN;
  Result.Sign := False;
  Result.Frac := $555555;
end;

begin
  try
    WritelnSingleDetails(DistinctNaN);
//    var value: single := 2;
//    WritelnSingleDetails(value);
//    Writeln('Default NaN');
//    WritelnSingleDetails(Single.NaN);
//
//    begin
//      Writeln('Positive Quiet NaN');
//      // 0 11111111 10000000000000000000000
//      // $7FC00000
////      var PositiveQuietNaN: Single := 0;
////      PositiveQuietNaN.Sign := False;
////      PositiveQuietNaN.Exp := 255;
////      PositiveQuietNaN.Frac := 4194304;
//      WritelnSingleDetails(SingleNaNQuietPositive);
//      Writeln(NaNDetails(SingleNaNQuietPositive));
//    end;
//
//    begin
//      Writeln('NegativeQuetNaN');
//      // 1 11111111 10000000000000000000000
//      // FFC00000
////      var NegativeQuetNaN: Single := 0;
////      NegativeQuetNaN.Sign := True;
////      NegativeQuetNaN.Exp := 255;
////      NegativeQuetNaN.Frac := 4194304;
//      WritelnSingleDetails(SingleNaNQuietNegative);
//      Writeln(NaNDetails(SingleNaNQuietNegative));
//    end;

    begin
//      Writeln('PositiveSignalingNaN');
//      // 0 11111111 00000000000000000000001
//      // $7F800001
//      var Value : single := SingleNaNSignalingPositive;
//
//       Writeln(NaNDetails(value));
//       MakeSignaling(Value);
//       Writeln(NaNDetails(value));

      //WritelnSingleDetails(value);
      //Writeln(NaNDetails(value));

//      writeln('************');
//      var PositiveSignalingNaN : Single := 0;
//      PositiveSignalingNaN.Sign := False;
//      PositiveSignalingNaN.Exp := 255;
//      PositiveSignalingNaN.Frac := 1;
//      WritelnSingleDetails(PositiveSignalingNaN);
//      Writeln(NaNDetails(PositiveSignalingNaN));
    end;

//    begin
//      Writeln('NegativeSignalingNaN');
//      // 1 11111111 00000000000000000000001
//      // $FF800001
////      var NegativeSignalingNaN: Single := 0;
////      NegativeSignalingNaN.Sign := True;
////      NegativeSignalingNaN.Exp := 255;
////      NegativeSignalingNaN.Frac := 1;
//      WritelnSingleDetails(SingleNaNSignalingNegative);
//      Writeln(NaNDetails(SingleNaNSignalingNegative));
//    end;

  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
      Readln;
end.
