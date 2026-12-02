
void FUN_100911c0(float *param_1,float *param_2)

{
  float fVar1;
  float fVar2;
  
  fVar1 = param_1[1];
  fVar2 = param_1[2];
  *param_2 = (1.0 - (fVar1 + fVar1) * fVar1) - (fVar2 + fVar2) * fVar2;
  param_2[4] = (*param_1 + *param_1) * param_1[1] + (param_1[3] + param_1[3]) * param_1[2];
  param_2[8] = (*param_1 + *param_1) * param_1[2] - (param_1[3] + param_1[3]) * param_1[1];
  param_2[1] = (*param_1 + *param_1) * param_1[1] - (param_1[3] + param_1[3]) * param_1[2];
  fVar1 = *param_1;
  fVar2 = param_1[2];
  param_2[5] = (1.0 - (fVar1 + fVar1) * fVar1) - (fVar2 + fVar2) * fVar2;
  param_2[9] = (param_1[3] + param_1[3]) * *param_1 + (param_1[1] + param_1[1]) * param_1[2];
  param_2[2] = (*param_1 + *param_1) * param_1[2] + (param_1[3] + param_1[3]) * param_1[1];
  param_2[6] = (param_1[1] + param_1[1]) * param_1[2] - (param_1[3] + param_1[3]) * *param_1;
  fVar1 = *param_1;
  fVar2 = param_1[1];
  param_2[10] = (1.0 - (fVar1 + fVar1) * fVar1) - (fVar2 + fVar2) * fVar2;
  return;
}

