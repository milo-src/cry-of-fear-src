
void FUN_100913f0(float *param_1,float *param_2,float param_3,float *param_4)

{
  double dVar1;
  double dVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  double dVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  double dVar11;
  float fStack_20;
  float local_10;
  
  fVar9 = *param_1;
  fVar10 = param_1[2];
  fVar3 = *param_2;
  fVar6 = param_2[1];
  fVar4 = param_1[1];
  fVar5 = param_2[2];
  local_10 = param_1[3];
  fVar8 = param_2[3];
  if ((fVar3 + fVar9) * (fVar3 + fVar9) + 0.0 + (fVar6 + fVar4) * (fVar6 + fVar4) +
      (fVar5 + fVar10) * (fVar5 + fVar10) + (param_2[3] + param_1[3]) * (param_2[3] + param_1[3]) <
      (fVar9 - fVar3) * (fVar9 - fVar3) + 0.0 + (fVar4 - fVar6) * (fVar4 - fVar6) +
      (fVar10 - fVar5) * (fVar10 - fVar5) + (local_10 - fVar8) * (local_10 - fVar8)) {
    *param_2 = -*param_2;
    param_2[1] = -param_2[1];
    param_2[2] = -param_2[2];
    param_2[3] = -param_2[3];
    fVar9 = *param_1;
    fVar3 = *param_2;
    local_10 = param_1[3];
    fVar6 = param_2[1];
    fVar4 = param_1[1];
    fVar10 = param_1[2];
    fVar5 = param_2[2];
    fVar8 = param_2[3];
  }
  dVar7 = 1.0 - (double)param_3;
  dVar11 = (double)(fVar6 * fVar4 + fVar9 * fVar3 + fVar5 * fVar10 + fVar8 * local_10);
  if (dVar11 + 1.0 <= 1e-06) {
    dVar7 = dVar7 * 1.5707963267948966;
    *param_4 = -fVar6;
    fVar9 = *param_2;
    param_4[1] = fVar9;
    fStack_20 = param_2[3];
    param_4[2] = -fStack_20;
    fStack_20 = -fStack_20;
    param_4[3] = param_2[2];
    FUN_100f8320();
    fVar3 = (float)dVar7;
    dVar7 = (double)param_3 * 1.5707963267948966;
    FUN_100f8320();
    fVar4 = (float)dVar7;
    *param_4 = -fVar6 * fVar4 + *param_1 * fVar3;
    param_4[1] = param_1[1] * fVar3 + fVar9 * fVar4;
    param_4[2] = param_1[2] * fVar3 + fStack_20 * fVar4;
    return;
  }
  if (1e-06 < 1.0 - dVar11) {
    FUN_100f7c40();
    dVar1 = (double)(float)dVar11;
    dVar2 = dVar1;
    FUN_100f8320();
    dVar11 = (double)((float)dVar11 * param_3);
    FUN_100f8320();
    param_3 = (float)(dVar11 / (double)(float)dVar2);
    dVar7 = dVar7 * dVar1;
    FUN_100f8320();
    dVar7 = dVar7 / (double)(float)dVar2;
  }
  fVar6 = (float)dVar7;
  *param_4 = fVar3 * param_3 + fVar9 * fVar6;
  param_4[1] = param_2[1] * param_3 + fVar6 * param_1[1];
  param_4[2] = param_2[2] * param_3 + param_1[2] * fVar6;
  param_4[3] = param_2[3] * param_3 + fVar6 * param_1[3];
  return;
}

