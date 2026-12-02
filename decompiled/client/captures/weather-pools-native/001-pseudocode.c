
void FUN_100860e0(void)

{
  int iVar1;
  int iVar2;
  
  if (1 < DAT_10190230) {
    iVar1 = 1;
    *DAT_1019022c = 0;
    DAT_10190238 = 1;
    if (1 < DAT_10190230) {
      iVar2 = 0x28;
      do {
        iVar1 = iVar1 + 1;
        *(int *)(iVar2 + (int)DAT_1019022c) = iVar1;
        iVar2 = iVar2 + 0x28;
      } while (iVar1 < DAT_10190230);
    }
  }
  if (1 < DAT_10190240) {
    iVar1 = 1;
    *DAT_1019023c = 0;
    DAT_10190248 = 1;
    if (1 < DAT_10190240) {
      iVar2 = 0x34;
      do {
        iVar1 = iVar1 + 1;
        *(int *)(iVar2 + (int)DAT_1019023c) = iVar1;
        iVar2 = iVar2 + 0x34;
      } while (iVar1 < DAT_10190240);
    }
  }
  DAT_10545048 = 0;
  DAT_1054504c = 0;
  FUN_10085850();
  return;
}

