=IF(
  SUMPRODUCT(
    ($D$2:$D$100=$A2)*
    (
      TEXT(
        IF(
          ISNUMBER($E$2:$E$100);
          INT($E$2:$E$100);
          IFERROR(DATE(MID(TRIM($E$2:$E$100);7;4);MID(TRIM($E$2:$E$100);4;2);LEFT(TRIM($E$2:$E$100);2));)
        );
        "yyyymmdd"
      )
      =
      TEXT(
        IF(
          ISNUMBER($B2);
          INT($B2);IFERROR(DATE(LEFT(TRIM($B2);4);MID(TRIM($B2);6;2);RIGHT(TRIM($B2);2));));"yyyymmdd")))>0;"OK";"НЕ СОВПАЃА")
