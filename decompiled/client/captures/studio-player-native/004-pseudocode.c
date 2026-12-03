
void FUN_1008ea00(int param_1,int *param_2,float *param_3)

{
  float fVar1;
  float fVar2;
  float fVar3;
  
  fVar1 = *param_3;
  *param_2 = (int)(fVar1 * 3.0);
  fVar3 = (float)(int)(fVar1 * 3.0);
  fVar1 = *(float *)(param_1 + 0x88);
  if (fVar3 < fVar1) {
    *param_3 = *param_3 - fVar1 / 3.0;
    *param_2 = 0;
    return;
  }
  fVar2 = *(float *)(param_1 + 0x90);
  if (fVar2 < fVar3) {
    *param_3 = *param_3 - fVar2 / 3.0;
    *param_2 = 0xff;
    return;
  }
  if (fVar2 - fVar1 < 0.1) {
    *param_2 = 0x7f;
    *param_3 = 0.0;
    return;
  }
  *param_2 = (int)(((fVar3 - fVar1) * 255.0) / (fVar2 - fVar1));
  *param_3 = 0.0;
  return;
}

