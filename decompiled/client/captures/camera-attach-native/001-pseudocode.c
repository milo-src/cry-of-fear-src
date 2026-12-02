
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_1006f890(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  int iVar2;
  
  FUN_10080850(param_4,param_3);
  iVar1 = FUN_10080a10();
  DAT_10542bc4 = FUN_100808b0();
  _DAT_10542bc8 = FUN_100808b0();
  iVar2 = FUN_100809b0();
  _DAT_105431b4 = CONCAT44(_DAT_105431b8,(float)iVar2);
  iVar2 = FUN_100809b0();
  _DAT_105431b4 = CONCAT44((float)iVar2,_DAT_105431b4);
  FUN_100809b0();
  _DAT_10542bc8 = 1;
  _DAT_105431b4 = _DAT_105595cc;
  _DAT_105431bc = DAT_105595d4;
  _DAT_10542bcc = 0x40000000;
  _DAT_10542bd4 = 0x40000000;
  _DAT_10542bd0 = 0x41080000;
  DAT_10542bb3 = 0;
  DAT_10559514 = 0;
  if (iVar1 < 1) {
    if (DAT_10542bc0 != 0) {
      _DAT_10542bc8 = 2;
      _DAT_105431b4 = _DAT_10550324;
      _DAT_105431bc = DAT_1055032c;
      _DAT_10542bcc = 0x40200000;
    }
    DAT_10542bc0 = 0;
    return 1;
  }
  DAT_10542bc0 = (*DAT_101b26dc)(iVar1);
  _DAT_105431cc = _DAT_105595cc;
  _DAT_105431d4 = DAT_105595d4;
  (*DAT_101b2690)(&DAT_105431c0);
  return 1;
}

