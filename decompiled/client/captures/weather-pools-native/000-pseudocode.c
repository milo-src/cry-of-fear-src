
void FUN_10001180(void)

{
  int iVar1;
  int iVar2;
  
  DAT_1019023c = (undefined4 *)FUN_100b42b2(0x32cb4);
  if (DAT_1019023c == (undefined4 *)0x0) {
    DAT_1019023c = (undefined4 *)0x0;
    DAT_10190240 = 1;
    DAT_10190248 = 1;
  }
  else if (1 < DAT_10190240) {
    *DAT_1019023c = 0;
    iVar1 = 1;
    DAT_10190248 = 1;
    if (1 < DAT_10190240) {
      iVar2 = 0x34;
      do {
        iVar1 = iVar1 + 1;
        *(int *)(iVar2 + (int)DAT_1019023c) = iVar1;
        iVar2 = iVar2 + 0x34;
      } while (iVar1 < DAT_10190240);
      _atexit((_func_4879 *)&LAB_10139370);
      return;
    }
  }
  _atexit((_func_4879 *)&LAB_10139370);
  return;
}

