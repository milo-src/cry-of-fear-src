
void FUN_10090c30(float *param_1,float *param_2)

{
  float fVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  double dVar6;
  double dVar7;
  float fVar8;
  
  dVar6 = (double)(param_1[1] * 0.017453292);
  dVar7 = dVar6;
  FUN_100f8320();
  fVar1 = (float)dVar7;
  FUN_100f8160();
  fVar2 = (float)dVar6;
  dVar6 = (double)(*param_1 * 0.017453292);
  dVar7 = dVar6;
  FUN_100f8320();
  fVar3 = (float)dVar7;
  FUN_100f8160();
  fVar4 = (float)dVar6;
  dVar6 = (double)(param_1[2] * 0.017453292);
  dVar7 = dVar6;
  FUN_100f8320();
  fVar5 = (float)dVar7;
  FUN_100f8160();
  fVar8 = (float)dVar6;
  *param_2 = fVar4 * fVar2;
  param_2[4] = fVar4 * fVar1;
  param_2[8] = -fVar3;
  param_2[1] = fVar5 * fVar3 * fVar2 - fVar8 * fVar1;
  param_2[5] = fVar5 * fVar3 * fVar1 + fVar8 * fVar2;
  param_2[9] = fVar5 * fVar4;
  param_2[2] = fVar8 * fVar3 * fVar2 - -fVar1 * fVar5;
  param_2[3] = 0.0;
  param_2[7] = 0.0;
  param_2[0xb] = 0.0;
  param_2[10] = fVar8 * fVar4;
  param_2[6] = fVar8 * fVar3 * fVar1 - fVar5 * fVar2;
  return;
}

