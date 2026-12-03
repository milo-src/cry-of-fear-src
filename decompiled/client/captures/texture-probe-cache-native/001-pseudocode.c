
undefined4 FUN_1006a1f0(byte *param_1,undefined4 param_2,int param_3)

{
  byte bVar1;
  byte *pbVar2;
  uint uVar3;
  int iVar4;
  byte *pbVar5;
  byte *pbVar6;
  int iVar7;
  bool bVar8;
  
  iVar7 = 0;
  if (0 < DAT_104e8154) {
    pbVar5 = &DAT_104e8158;
    pbVar2 = param_1;
    pbVar6 = pbVar5;
LAB_1006a214:
    do {
      bVar1 = *pbVar5;
      bVar8 = bVar1 < *pbVar2;
      if (bVar1 == *pbVar2) {
        if (bVar1 != 0) {
          bVar1 = pbVar5[1];
          bVar8 = bVar1 < pbVar2[1];
          if (bVar1 != pbVar2[1]) goto LAB_1006a234;
          pbVar5 = pbVar5 + 2;
          pbVar2 = pbVar2 + 2;
          if (bVar1 != 0) goto LAB_1006a214;
        }
        uVar3 = 0;
      }
      else {
LAB_1006a234:
        uVar3 = -(uint)bVar8 | 1;
      }
      if (uVar3 == 0) {
        return (&DAT_104e8198)[iVar7 * 0x11];
      }
      iVar7 = iVar7 + 1;
      pbVar5 = pbVar6 + 0x44;
      pbVar2 = param_1;
      pbVar6 = pbVar5;
    } while (iVar7 < DAT_104e8154);
    if (iVar7 == 0x100) {
      if (DAT_104ec558 != 0) {
        return 0;
      }
      FUN_1007d400("Error: LoadCacheTexture failed: MAX_CACHED_TEXTURES exceeded!\n");
      DAT_104ec558 = 1;
      return 0;
    }
  }
  iVar4 = FUN_10069630(param_1,param_2,0);
  (&DAT_104e8198)[iVar7 * 0x11] = iVar4;
  if (iVar4 == 0) {
    return 0;
  }
  iVar4 = iVar7 * 0x44 - (int)param_1;
  do {
    bVar1 = *param_1;
    param_1 = param_1 + 1;
    param_1[iVar4 + 0x104e8157] = bVar1;
  } while (bVar1 != 0);
  DAT_104e8154 = DAT_104e8154 + 1;
  if (param_3 != 0) {
    (*DAT_101be738)(0xde1,0x2802,0x2900);
    (*DAT_101be738)(0xde1,0x2803,0x2900);
  }
  return (&DAT_104e8198)[iVar7 * 0x11];
}

