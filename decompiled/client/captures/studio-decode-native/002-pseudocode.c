
void FUN_1008c040(int param_1,float param_2,int param_3,int param_4,int param_5,int param_6)

{
  ushort uVar1;
  uint uVar2;
  int iVar3;
  float *pfVar4;
  int iVar5;
  byte bVar6;
  byte bVar7;
  byte *pbVar8;
  byte *pbVar9;
  float fVar10;
  int local_8;
  
  pfVar4 = (float *)(param_3 + 0x58);
  local_8 = 0;
  do {
    fVar10 = pfVar4[-6];
    *(float *)(param_6 + local_8 * 4) = fVar10;
    uVar1 = *(ushort *)(param_4 + local_8 * 2);
    if (uVar1 != 0) {
      pbVar9 = (byte *)(param_4 + (uint)uVar1);
      bVar7 = *pbVar9;
      uVar2 = (uint)pbVar9[1];
      iVar5 = 0;
      if (bVar7 <= pbVar9[1]) {
        iVar5 = param_1;
      }
      pbVar8 = pbVar9;
      bVar6 = bVar7;
      if ((int)uVar2 <= iVar5) {
        do {
          pbVar9 = pbVar8 + (uint)bVar6 * 2 + 2;
          iVar3 = iVar5 - uVar2;
          bVar7 = *pbVar9;
          uVar2 = (uint)pbVar8[(uint)bVar6 * 2 + 3];
          iVar5 = 0;
          if (bVar7 <= pbVar8[(uint)bVar6 * 2 + 3]) {
            iVar5 = iVar3;
          }
          pbVar8 = pbVar9;
          bVar6 = bVar7;
        } while ((int)uVar2 <= iVar5);
      }
      uVar2 = (uint)bVar7;
      if (iVar5 < (int)uVar2) {
        if (iVar5 + 1 < (int)uVar2) {
          fVar10 = ((float)(int)*(short *)(pbVar9 + iVar5 * 2 + 4) * param_2 +
                   (1.0 - param_2) * (float)(int)*(short *)(pbVar9 + iVar5 * 2 + 2)) * *pfVar4 +
                   fVar10;
        }
        else {
          fVar10 = fVar10 + (float)(int)*(short *)(pbVar9 + iVar5 * 2 + 2) * *pfVar4;
        }
      }
      else if (iVar5 + 1 < (int)(uint)pbVar9[1]) {
        fVar10 = fVar10 + (float)(int)*(short *)(pbVar9 + uVar2 * 2) * *pfVar4;
      }
      else {
        fVar10 = ((float)(int)*(short *)(pbVar9 + uVar2 * 2 + 4) * param_2 +
                 (1.0 - param_2) * (float)(int)*(short *)(pbVar9 + uVar2 * 2)) * *pfVar4 + fVar10;
      }
      *(float *)(param_6 + local_8 * 4) = fVar10;
    }
    if ((pfVar4[-0xc] != -NAN) && (param_5 != 0)) {
      *(float *)(param_6 + local_8 * 4) = *(float *)(param_5 + (int)pfVar4[-0xc] * 4) + fVar10;
    }
    local_8 = local_8 + 1;
    pfVar4 = pfVar4 + 1;
  } while (local_8 < 3);
  return;
}

