
bool FUN_1004e410(int param_1,float *param_2,undefined4 param_3,float *param_4,float *param_5,
                 undefined4 param_6,int param_7,int *param_8)

{
  bool bVar1;
  int iVar2;
  float local_10;
  float local_c;
  float local_8;
  
  if (0 < param_1) {
    iVar2 = (*DAT_101b2698)();
    bVar1 = true;
    if (param_1 <= iVar2) goto LAB_1004e436;
  }
  bVar1 = false;
LAB_1004e436:
  if (param_7 != 0) {
    iVar2 = *param_8;
    *param_8 = iVar2 + 1;
    if (iVar2 % param_7 == 0) {
      local_10 = *param_2;
      if (bVar1) {
        local_10 = *param_5 + *param_5 + local_10 + 0.0 + *param_4 * 16.0;
        local_c = param_5[1] + param_5[1] + param_2[1] + 0.0 + param_4[1] * 16.0;
        local_8 = param_5[2] + param_5[2] + (param_2[2] - 4.0) + param_4[2] * 16.0;
      }
      else {
        local_c = param_2[1];
        local_8 = param_2[2];
      }
      FUN_1004dfe0(&local_10,param_3);
      return param_7 != 1;
    }
  }
  return false;
}

