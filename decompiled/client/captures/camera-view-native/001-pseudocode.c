
void FUN_100945e0(float *param_1,float *param_2)

{
  float10 fVar1;
  float fVar2;
  float fVar3;
  
  if ((param_1[1] == 0.0) && (*param_1 == 0.0)) {
    fVar3 = 0.0;
    if (param_1[2] <= 0.0) {
      fVar2 = 270.0;
    }
    else {
      fVar2 = 90.0;
    }
  }
  else {
    fVar1 = (float10)FUN_100f7c30();
    fVar3 = (float)(((double)fVar1 * 180.0) / 3.141592653589793);
    if (fVar3 < 0.0) {
      fVar3 = fVar3 + 360.0;
    }
    if (*param_1 * *param_1 + param_1[1] * param_1[1] < 0.0) {
      __libm_sse2_sqrt_precise();
    }
    fVar1 = (float10)FUN_100f7c30();
    fVar2 = (float)(((double)fVar1 * 180.0) / 3.141592653589793);
    if (fVar2 < 0.0) {
      fVar2 = fVar2 + 360.0;
    }
  }
  *param_2 = fVar2;
  param_2[1] = fVar3;
  param_2[2] = 0.0;
  return;
}

