
void FUN_1004e250(int param_1,float *param_2,float *param_3)

{
  undefined4 uVar1;
  int iVar2;
  float local_10;
  float local_c;
  float local_8;
  
  local_10 = 0.0;
  local_c = 0.0;
  uVar1 = *(undefined4 *)(param_1 + 4);
  local_8 = 28.0;
  iVar2 = FUN_1004e370(uVar1);
  if (iVar2 != 0) {
    iVar2 = FUN_1004e310(uVar1);
    if (((iVar2 == 0) || (DAT_105593b8 == 4)) ||
       ((DAT_105593b8 != 0 && (*(float *)(DAT_1018e998 + 0xc) == 2.0)))) {
      if (*(int *)(param_1 + 0x2c) == 1) {
        local_8 = 12.0;
      }
    }
    else {
      (**(code **)(DAT_101b2758 + 0x18))(&local_10);
    }
  }
  *param_2 = *param_3 + local_10;
  param_2[1] = param_3[1] + local_c;
  param_2[2] = param_3[2] + local_8;
  return;
}

