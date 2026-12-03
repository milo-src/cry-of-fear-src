
undefined4 FUN_10091750(int param_1,float *param_2)

{
  int iVar1;
  
  iVar1 = 0;
  param_1 = param_1 - (int)param_2;
  do {
    if (*(float *)(param_1 + (int)param_2) != *param_2) {
      return 0;
    }
    iVar1 = iVar1 + 1;
    param_2 = param_2 + 1;
  } while (iVar1 < 3);
  return 1;
}

