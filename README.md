# Delphi Simple Types Viewer
_View and edit the value of simple types in Delphi_

How well do you know the simple types in Delphi? This makes use of a variant record to store multiple simple types in the same memory. This lets you see how each type is stored in memory, and see how a value in one type looks when converted into a different type.

![Simple Types View User Interface](https://github.com/user-attachments/assets/e28f24cb-7831-4fb4-b7bf-c967440688ac)

```Delphi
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
```

The Bytes and GUID rows are not editable. A variant record can't contain a normal string, so it is an array of WideChar instead.
