
void FUN_10058d20(float *param_1,float *param_2,float *param_3,float *param_4,undefined4 *param_5)

{
  float fVar1;
  float local_10;
  float local_c;
  float local_8;
  
  local_10 = *param_2 - *param_1;
  local_c = param_2[1] - param_1[1];
  local_8 = param_2[2] - param_1[2];
  fVar1 = local_10 * *param_3 + local_c * param_3[1] + local_8 * param_3[2];
  if (fVar1 != 0.0) {
    FUN_10094770(param_1,((param_4[1] - param_1[1]) * param_3[1] + (*param_4 - *param_1) * *param_3
                         + (param_4[2] - param_1[2]) * param_3[2]) / fVar1,&local_10,param_5);
    return;
  }
  *param_5 = 0;
  param_5[1] = 0;
  param_5[2] = 0;
  return;
}

