
void FUN_1004e050(int param_1,float *param_2,float *param_3,float *param_4,float *param_5,
                 float *param_6,float *param_7,float *param_8,float param_9,float param_10,
                 float param_11)

{
  float fVar1;
  float fVar2;
  undefined4 uVar3;
  int iVar4;
  float10 fVar5;
  float local_14;
  float local_10;
  float local_c;
  
  local_14 = 0.0;
  local_10 = 0.0;
  uVar3 = *(undefined4 *)(param_1 + 4);
  local_c = 28.0;
  iVar4 = FUN_1004e370(uVar3);
  if (iVar4 != 0) {
    iVar4 = FUN_1004e310(uVar3);
    if (iVar4 == 0) {
      if (*(int *)(param_1 + 0x2c) == 1) {
        local_c = 12.0;
      }
    }
    else {
      (**(code **)(DAT_101b2758 + 0x18))(&local_14);
    }
  }
  fVar5 = (float10)(*DAT_101b2714)(0x42a00000,0x42f00000);
  fVar1 = (float)fVar5;
  fVar5 = (float10)(*DAT_101b2714)(0x41200000,0x41f00000);
  fVar2 = (float)fVar5;
  *param_4 = *param_7 * fVar1 + *param_3 + *param_8 * fVar2 + *param_6 * 25.0;
  *param_5 = *param_8 * param_10 + *param_2 + local_14 + *param_6 * param_9 + *param_7 * param_11;
  param_4[1] = param_7[1] * fVar1 + param_3[1] + param_8[1] * fVar2 + param_6[1] * 25.0;
  param_5[1] = param_2[1] + local_10 + param_8[1] * param_10 + param_6[1] * param_9 +
               param_7[1] * param_11;
  param_4[2] = param_7[2] * fVar1 + param_3[2] + param_8[2] * fVar2 + param_6[2] * 25.0;
  param_5[2] = param_2[2] + local_c + param_8[2] * param_10 + param_6[2] * param_9 +
               param_7[2] * param_11;
  return;
}

