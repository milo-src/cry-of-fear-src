
undefined * FUN_1004e530(int param_1)

{
  int iVar1;
  
  if (*(int *)(param_1 + 0x8c) == 1) {
    iVar1 = (*DAT_101b2718)(0,2);
    FUN_1000c900(&DAT_101ba510,"{break%i",iVar1 + 1);
    return &DAT_101ba510;
  }
  if (*(int *)(param_1 + 0x68) != 0) {
    FUN_1000c900(&DAT_101ba510,"{bproof1");
    return &DAT_101ba510;
  }
  iVar1 = (*DAT_101b2718)(0,4);
  FUN_1000c900(&DAT_101ba510,"{shot%i",iVar1 + 1);
  return &DAT_101ba510;
}

