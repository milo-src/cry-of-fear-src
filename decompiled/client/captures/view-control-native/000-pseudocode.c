
undefined4 FUN_10072710(void)

{
  int iVar1;
  int *piVar2;
  
  iVar1 = (*DAT_101b26d4)();
  if ((iVar1 != 0) && (DAT_1018d280 != 0)) {
    piVar2 = (int *)(*DAT_101b26d4)();
    if (DAT_1018d280 != *piVar2) {
      return 1;
    }
  }
  return 0;
}

