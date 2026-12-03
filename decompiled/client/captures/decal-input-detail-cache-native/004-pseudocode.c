
void FUN_1006a030(byte *param_1,int *param_2,undefined4 *param_3,undefined4 *param_4)

{
  byte bVar1;
  uint uVar2;
  byte *pbVar3;
  byte *pbVar4;
  undefined4 extraout_EDX;
  int iVar5;
  byte *pbVar6;
  byte *pbVar7;
  bool bVar8;
  undefined1 local_108 [256];
  uint local_8;
  
  local_8 = DAT_10190600 ^ (uint)&stack0xfffffffc;
  *param_2 = 0;
  iVar5 = 0;
  if (0 < DAT_104e8150) {
    pbVar6 = &DAT_104e1150;
    pbVar3 = param_1;
    pbVar7 = pbVar6;
LAB_1006a080:
    do {
      bVar1 = *pbVar6;
      bVar8 = bVar1 < *pbVar3;
      if (bVar1 == *pbVar3) {
        if (bVar1 != 0) {
          bVar1 = pbVar6[1];
          bVar8 = bVar1 < pbVar3[1];
          if (bVar1 != pbVar3[1]) goto LAB_1006a0a0;
          pbVar6 = pbVar6 + 2;
          pbVar3 = pbVar3 + 2;
          if (bVar1 != 0) goto LAB_1006a080;
        }
        uVar2 = 0;
      }
      else {
LAB_1006a0a0:
        uVar2 = -(uint)bVar8 | 1;
      }
      if (uVar2 == 0) {
        if (iVar5 * 0x38 != -0x104e1150) {
          pbVar3 = &DAT_104e1160 + iVar5 * 0x38;
          *param_3 = (&DAT_104e1180)[iVar5 * 0xe];
          *param_4 = (&DAT_104e1184)[iVar5 * 0xe];
          pbVar7 = DAT_104e1148;
          do {
            pbVar6 = pbVar3;
            pbVar4 = pbVar7;
            if (pbVar7 == (byte *)0x0) {
              FUN_1000c900(local_108,"gfx/%s.tga",pbVar3);
              iVar5 = FUN_10069630(local_108,1,0);
              *param_2 = iVar5;
              if (iVar5 == 0) {
                FUN_1007d400("Detail texture %s not found!\n",local_108);
                __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
                return;
              }
              iVar5 = FUN_100b44cb(0x28);
              if (iVar5 != 0) {
                FUN_10069210(pbVar3,*param_2);
              }
              FUN_1007d4d0("Loaded detail texture %s\n",pbVar3);
              __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc,extraout_EDX,param_3,iVar5);
              return;
            }
            do {
              bVar1 = *pbVar4;
              bVar8 = bVar1 < *pbVar6;
              if (bVar1 != *pbVar6) {
LAB_1006a124:
                uVar2 = -(uint)bVar8 | 1;
                goto LAB_1006a129;
              }
              if (bVar1 == 0) break;
              bVar1 = pbVar4[1];
              bVar8 = bVar1 < pbVar6[1];
              if (bVar1 != pbVar6[1]) goto LAB_1006a124;
              pbVar6 = pbVar6 + 2;
              pbVar4 = pbVar4 + 2;
            } while (bVar1 != 0);
            uVar2 = 0;
LAB_1006a129:
            if (uVar2 == 0) {
              *param_2 = *(int *)(pbVar7 + 0x20);
              __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
              return;
            }
            pbVar7 = *(byte **)(pbVar7 + 0x24);
          } while( true );
        }
        break;
      }
      iVar5 = iVar5 + 1;
      pbVar6 = pbVar7 + 0x38;
      pbVar3 = param_1;
      pbVar7 = pbVar6;
    } while (iVar5 < DAT_104e8150);
  }
  __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
  return;
}

