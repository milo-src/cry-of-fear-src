
void FUN_1004e5f0(int param_1,undefined4 param_2,float *param_3,float *param_4,int param_5,
                 float *param_6,float *param_7,float param_8,int param_9,undefined4 param_10,
                 undefined4 param_11,float param_12,float param_13)

{
  float10 fVar1;
  float fVar2;
  float fVar3;
  undefined1 local_60 [12];
  int local_54;
  float local_50;
  float local_1c;
  float local_18;
  float local_14;
  int local_10;
  float local_c;
  float local_8;
  
  if (0 < param_5) {
    local_10 = param_1 + -1;
    do {
      if (param_9 == 4) {
        do {
          fVar1 = (float10)(*DAT_101b2714)(0xbf000000,0x3f000000);
          local_8 = (float)fVar1;
          fVar1 = (float10)(*DAT_101b2714)(0xbf000000,0x3f000000);
          local_c = (float)(fVar1 + (float10)local_8);
          fVar1 = (float10)(*DAT_101b2714)(0xbf000000,0x3f000000);
          local_8 = (float)fVar1;
          fVar1 = (float10)(*DAT_101b2714)(0xbf000000,0x3f000000);
          local_8 = (float)(fVar1 + (float10)local_8);
        } while (1.0 < local_8 * local_8 + local_c * local_c);
        fVar2 = local_c * param_12;
        fVar3 = local_8 * param_13;
        local_1c = (fVar2 * *param_3 + *param_7 + fVar3 * *param_4) * param_8 + *param_6;
        local_18 = (fVar2 * param_3[1] + param_7[1] + param_4[1] * fVar3) * param_8 + param_6[1];
        local_14 = (fVar2 * param_3[2] + param_7[2] + fVar3 * param_4[2]) * param_8 + param_6[2];
      }
      else {
        local_1c = (*param_3 * param_12 + *param_7 + *param_4 * param_13) * param_8 + *param_6;
        local_18 = (param_3[1] * param_12 + param_7[1] + param_4[1] * param_13) * param_8 +
                   param_6[1];
        local_14 = (param_3[2] * param_12 + param_7[2] + param_4[2] * param_13) * param_8 +
                   param_6[2];
      }
      (**(code **)(DAT_101b2758 + 0x28))(0,1);
      (**(code **)(DAT_101b2758 + 0x2c))();
      (**(code **)(DAT_101b2758 + 0x34))(local_10);
      (**(code **)(DAT_101b2758 + 0x38))(2);
      (**(code **)(DAT_101b2758 + 0x3c))(param_6,&local_1c,2,0xffffffff,local_60);
      if ((local_50 != 1.0) && (local_54 == 0)) {
        if (param_9 == 4) {
          FUN_1004e5b0(local_60,4);
        }
        else {
          FUN_1004ea60(param_1,local_60,param_6,&local_1c,param_9);
          FUN_1004e5b0(local_60,param_9);
        }
      }
      (**(code **)(DAT_101b2758 + 0x30))();
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  return;
}

