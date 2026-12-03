
void FUN_10058fc0(byte *param_1)

{
  byte bVar1;
  byte *pbVar2;
  uint uVar3;
  int iVar4;
  byte *pbVar5;
  byte *pbVar6;
  int iVar7;
  bool bVar8;
  undefined1 local_108 [256];
  uint local_8;
  
  local_8 = DAT_10190600 ^ (uint)&stack0xfffffffc;
  iVar7 = 0;
  if (0 < DAT_101be944) {
    pbVar5 = &DAT_101be948;
    pbVar2 = param_1;
    pbVar6 = pbVar5;
LAB_10058ff4:
    do {
      bVar1 = *pbVar5;
      bVar8 = bVar1 < *pbVar2;
      if (bVar1 == *pbVar2) {
        if (bVar1 != 0) {
          bVar1 = pbVar5[1];
          bVar8 = bVar1 < pbVar2[1];
          if (bVar1 != pbVar2[1]) goto LAB_10059014;
          pbVar5 = pbVar5 + 2;
          pbVar2 = pbVar2 + 2;
          if (bVar1 != 0) goto LAB_10058ff4;
        }
        uVar3 = 0;
      }
      else {
LAB_10059014:
        uVar3 = -(uint)bVar8 | 1;
      }
      if (uVar3 == 0) {
        __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
        return;
      }
      iVar7 = iVar7 + 1;
      pbVar5 = pbVar6 + 0x14;
      pbVar2 = param_1;
      pbVar6 = pbVar5;
    } while (iVar7 < DAT_101be944);
  }
  if (0x7f < DAT_101be944) {
    FUN_1007d400("Too many entries in decal info file (%d max)\n",0x80);
    __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
    return;
  }
  FUN_1000c900(local_108,"gfx/decals/%s.tga",param_1);
  iVar7 = FUN_10069630(local_108,1,0);
  if (iVar7 != 0) {
    iVar4 = DAT_101be944 * 0x14 - (int)param_1;
    do {
      bVar1 = *param_1;
      param_1 = param_1 + 1;
      param_1[iVar4 + 0x101be947] = bVar1;
    } while (bVar1 != 0);
    (&DAT_101be958)[DAT_101be944 * 5] = iVar7;
    DAT_101be944 = DAT_101be944 + 1;
    __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
    return;
  }
  FUN_1007d400("Missing decal texture %s!\n",local_108);
  __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
  return;
}

