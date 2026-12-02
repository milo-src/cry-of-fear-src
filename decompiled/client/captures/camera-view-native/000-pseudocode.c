
undefined4 FUN_100b3240(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  float10 fVar2;
  
  FUN_10080850(param_3,param_2);
  if (DAT_10542bc0 != 0) {
    iVar1 = FUN_100808b0();
    if (-1 < iVar1) {
      fVar2 = (float10)(*DAT_101b26e0)();
      *(float *)(DAT_10542bc0 + 0x30c) = (float)fVar2;
      *(int *)(DAT_10542bc0 + 0x2dc) = iVar1;
    }
    return 1;
  }
  return 1;
}

