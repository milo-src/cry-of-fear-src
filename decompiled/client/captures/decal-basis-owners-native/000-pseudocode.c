
void FUN_10058e40(float param_1,float param_2,float param_3,float *param_4,float *param_5)

{
  float fVar1;
  float fVar2;
  float fVar3;
  
  *param_4 = 0.0;
  param_4[1] = 0.0;
  param_4[2] = 0.0;
  if ((param_1 == 0.0) && (param_2 == 0.0)) {
    fVar3 = 1.0;
    fVar2 = 0.0;
    *param_4 = 1.0;
  }
  else {
    fVar2 = 1.0;
    fVar3 = 0.0;
    param_4[2] = 1.0;
  }
  *param_5 = fVar2 * param_2 - param_3 * 0.0;
  param_5[1] = fVar3 * param_3 - fVar2 * param_1;
  param_5[2] = param_1 * 0.0 - fVar3 * param_2;
  FUN_100947c0(param_5);
  fVar2 = param_5[2];
  fVar3 = param_5[1];
  fVar1 = *param_5;
  *param_4 = fVar2 * param_2 - fVar3 * param_3;
  param_4[1] = fVar1 * param_3 - fVar2 * param_1;
  param_4[2] = fVar3 * param_1 - fVar1 * param_2;
  FUN_100947c0(param_4);
  return;
}

