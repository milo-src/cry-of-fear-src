
void FUN_10090dd0(float *param_1,float *param_2)

{
  float fVar1;
  float fVar2;
  double dVar3;
  double dVar4;
  double dVar5;
  double dVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  
  dVar3 = (double)(param_1[2] * 0.5);
  dVar4 = dVar3;
  FUN_100f8320();
  fVar1 = (float)dVar4;
  FUN_100f8160();
  fVar2 = (float)dVar3;
  dVar5 = (double)(param_1[1] * 0.5);
  dVar4 = dVar5;
  FUN_100f8320();
  FUN_100f8160();
  dVar6 = (double)(*param_1 * 0.5);
  dVar3 = dVar6;
  FUN_100f8320();
  FUN_100f8160();
  fVar8 = (float)dVar3 * (float)dVar5;
  fVar10 = (float)dVar3 * (float)dVar4;
  fVar7 = (float)dVar6 * (float)dVar4;
  fVar9 = (float)dVar6 * (float)dVar5;
  *param_2 = fVar8 * fVar2 - fVar7 * fVar1;
  param_2[1] = fVar7 * fVar2 + fVar8 * fVar1;
  param_2[2] = fVar9 * fVar1 - fVar10 * fVar2;
  param_2[3] = fVar10 * fVar1 + fVar9 * fVar2;
  return;
}

