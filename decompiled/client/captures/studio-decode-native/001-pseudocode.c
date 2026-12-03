
void FUN_1008c200(int param_1,undefined4 param_2,int param_3,int param_4,int param_5,
                 undefined4 param_6)

{
  ushort uVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  float *pfVar5;
  byte *pbVar6;
  byte *pbVar7;
  ushort *puVar8;
  byte bVar9;
  byte bVar10;
  float fVar11;
  float fVar12;
  float local_54 [3];
  uint local_48;
  float local_44 [4];
  int local_34;
  float *local_30;
  ushort *local_2c;
  undefined1 local_28 [16];
  undefined1 local_18 [16];
  uint local_8;
  
  local_8 = DAT_10190600 ^ (uint)&stack0xfffffffc;
  local_30 = (float *)(param_3 + 0x4c);
  local_44[3] = (float)param_6;
  local_2c = (ushort *)(param_4 + 6);
  local_34 = 0;
  do {
    uVar1 = *local_2c;
    if (uVar1 == 0) {
      fVar11 = *local_30;
      pfVar5 = local_30;
      puVar8 = local_2c;
      fVar12 = fVar11;
    }
    else {
      bVar10 = *(byte *)(param_4 + (uint)uVar1);
      pbVar7 = (byte *)(param_4 + (uint)uVar1);
      uVar2 = (uint)pbVar7[1];
      local_48 = uVar2;
      iVar4 = 0;
      if (bVar10 <= pbVar7[1]) {
        iVar4 = param_1;
      }
      pbVar6 = pbVar7;
      bVar9 = bVar10;
      if ((int)uVar2 <= iVar4) {
        do {
          pbVar7 = pbVar6 + (uint)bVar9 * 2 + 2;
          iVar3 = iVar4 - uVar2;
          bVar10 = *pbVar7;
          uVar2 = (uint)pbVar6[(uint)bVar9 * 2 + 3];
          iVar4 = 0;
          if (bVar10 <= pbVar6[(uint)bVar9 * 2 + 3]) {
            iVar4 = iVar3;
          }
          pbVar6 = pbVar7;
          bVar9 = bVar10;
        } while ((int)uVar2 <= iVar4);
      }
      iVar3 = iVar4 + 1;
      if (iVar4 < (int)(uint)bVar10) {
        fVar11 = (float)(int)*(short *)(pbVar7 + iVar4 * 2 + 2);
        *(float *)((int)local_44 + local_34) = fVar11;
        fVar12 = fVar11;
        if (iVar3 < (int)(uint)*pbVar7) {
          iVar4 = (int)*(short *)(pbVar7 + iVar4 * 2 + 4);
        }
        else {
          if (iVar3 < (int)(uint)pbVar7[1]) goto LAB_1008c2f6;
          iVar4 = (int)*(short *)(pbVar7 + (uint)*pbVar7 * 2 + 4);
        }
LAB_1008c2ec:
        fVar11 = (float)iVar4;
      }
      else {
        fVar11 = (float)(int)*(short *)(pbVar7 + (uint)bVar10 * 2);
        *(float *)((int)local_44 + local_34) = fVar11;
        fVar12 = fVar11;
        if ((int)(uint)pbVar7[1] <= iVar3) {
          iVar4 = (int)*(short *)(pbVar7 + (uint)*pbVar7 * 2 + 4);
          goto LAB_1008c2ec;
        }
      }
LAB_1008c2f6:
      *(float *)((int)local_54 + local_34) = fVar11;
      fVar11 = fVar11 * local_30[6] + *local_30;
      fVar12 = fVar12 * local_30[6] + *local_30;
      pfVar5 = local_30;
      puVar8 = local_2c;
    }
    *(float *)((int)local_44 + local_34) = fVar12;
    *(float *)((int)local_54 + local_34) = fVar11;
    fVar12 = pfVar5[-6];
    if (fVar12 != -NAN) {
      *(float *)((int)local_44 + local_34) =
           *(float *)((int)local_44 + local_34) + *(float *)(param_5 + (int)fVar12 * 4);
      *(float *)((int)local_54 + local_34) =
           *(float *)(param_5 + (int)fVar12 * 4) + *(float *)((int)local_54 + local_34);
    }
    local_34 = local_34 + 4;
    local_2c = puVar8 + 1;
    local_30 = pfVar5 + 1;
    if (0xb < local_34) {
      iVar4 = FUN_10091750(local_44,local_54);
      if (iVar4 != 0) {
        FUN_10090dd0(local_44,local_44[3]);
        __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
        return;
      }
      FUN_10090dd0(local_44,local_28);
      FUN_10090dd0(local_54,local_18);
      FUN_100913f0(local_28,local_18,param_2,local_44[3]);
      __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
      return;
    }
  } while( true );
}

