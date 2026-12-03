
void FUN_1008bdd0(float param_1,int param_2,char *param_3,int param_4,byte param_5)

{
  int iVar1;
  uint uVar2;
  int in_ECX;
  float *pfVar3;
  uint uVar4;
  char *pcVar5;
  int iVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  
  iVar1 = *(int *)(in_ECX + 0x44);
  iVar6 = 0;
  if (0 < *(int *)(iVar1 + 0x94)) {
    pfVar3 = (float *)(*(int *)(iVar1 + 0x98) + iVar1 + 8);
    pcVar5 = param_3;
    do {
      fVar8 = pfVar3[3];
      if ((int)fVar8 < 4) {
        if (((uint)pfVar3[-1] & 0x8000) == 0) {
          fVar8 = ((1.0 - param_1) * (float)*(byte *)((int)fVar8 + param_4) +
                  (float)(byte)param_3[(int)fVar8] * param_1) / 255.0;
          fVar9 = 0.0;
          if (0.0 <= fVar8) {
            fVar9 = fVar8;
          }
          fVar7 = 1.0;
          if (fVar9 <= 1.0) {
            fVar7 = fVar9;
          }
          fVar8 = (1.0 - fVar7) * *pfVar3;
          fVar7 = pfVar3[1] * fVar7;
        }
        else {
          uVar2 = (uint)(byte)param_3[(int)fVar8] - (uint)*(byte *)((int)fVar8 + param_4);
          uVar4 = (int)uVar2 >> 0x1f;
          if ((int)((uVar2 ^ uVar4) - uVar4) < 0x81) {
            fVar7 = *pfVar3;
            fVar8 = ((1.0 - param_1) * (float)*(byte *)((int)fVar8 + param_4) +
                    (float)(byte)param_3[(int)fVar8] * param_1) * 1.40625;
          }
          else {
            fVar7 = *pfVar3;
            fVar8 = (((float)(byte)(pcVar5[param_4 - (int)param_3] + 0x80) * (1.0 - param_1) +
                     (float)(byte)(*pcVar5 + 0x80) * param_1) - 128.0) * 1.40625;
          }
        }
      }
      else {
        fVar7 = 1.0;
        if ((float)param_5 * 0.015625 <= 1.0) {
          fVar7 = (float)param_5 * 0.015625;
        }
        fVar8 = (1.0 - fVar7) * *pfVar3;
        fVar7 = pfVar3[1] * fVar7;
      }
      fVar8 = fVar8 + fVar7;
      switch((uint)pfVar3[-1] & 0x7fff) {
      case 8:
      case 0x10:
      case 0x20:
        fVar8 = fVar8 * 0.017453292;
      case 1:
      case 2:
      case 4:
        *(float *)(param_2 + iVar6 * 4) = fVar8;
      }
      iVar6 = iVar6 + 1;
      pcVar5 = pcVar5 + 1;
      pfVar3 = pfVar3 + 6;
    } while (iVar6 < *(int *)(iVar1 + 0x94));
  }
  return;
}

