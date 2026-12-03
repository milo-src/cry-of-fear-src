
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_10090130(byte *param_1,int param_2,char param_3,float param_4)

{
  byte bVar1;
  uint uVar2;
  undefined4 *puVar3;
  undefined4 uVar4;
  float in_ECX;
  byte *pbVar5;
  int iVar6;
  char *pcVar7;
  byte *pbVar8;
  int iVar9;
  bool bVar10;
  float10 fVar11;
  undefined1 local_b4 [12];
  undefined1 local_a8 [12];
  undefined1 local_9c [12];
  undefined4 local_90;
  undefined4 uStack_8c;
  undefined4 uStack_88;
  undefined4 uStack_84;
  undefined8 local_78;
  undefined4 local_70;
  float local_6c;
  float local_68;
  float local_64;
  uint local_60;
  int local_5c;
  byte *local_58;
  undefined4 local_54;
  byte local_4d;
  int local_4c;
  float local_48;
  undefined4 local_44 [3];
  undefined1 local_38 [36];
  uint local_14;
  
  local_14 = DAT_10190600 ^ (uint)&stack0xfffffff0;
  local_5c = param_2;
  iVar9 = *(int *)((int)in_ECX + 0x44);
  local_58 = param_1;
  if (4 < *(int *)(iVar9 + 0xd4)) {
    (*DAT_101b26ac)("Too many attachments on %s\n",param_1);
                    /* WARNING: Subroutine does not return */
    _exit(-1);
  }
  local_4c = 0;
  local_48 = in_ECX;
  if (0 < *(int *)(iVar9 + 0xd4)) {
    puVar3 = local_44;
    iVar9 = *(int *)(iVar9 + 0xd8) + 0x28 + iVar9;
    do {
      FUN_10091790(iVar9,*(int *)(iVar9 + -4) * 0x30 + *(int *)((int)local_48 + 0x40ac),puVar3);
      puVar3 = puVar3 + 3;
      local_4c = local_4c + 1;
      iVar9 = iVar9 + 0x58;
    } while (local_4c < *(int *)(*(int *)((int)local_48 + 0x44) + 0xd4));
  }
  pbVar8 = local_58;
  if (local_58 != (byte *)0x0) {
    local_4d = 0;
    iVar9 = FUN_100d3cf0(local_58,"models/cs/");
    local_60 = (uint)local_4d;
    if (iVar9 != 0) {
      local_60 = 1;
    }
    local_58 = (byte *)(*DAT_101b26d4)();
    if (local_58 != (byte *)0x0) {
      local_4c = (*DAT_101b26f8)("models/flash1.mdl",&local_54);
      pcVar7 = "police/models/weapons/m16/p_m16.mdl";
      pbVar5 = pbVar8;
      do {
        bVar1 = *pbVar5;
        bVar10 = bVar1 < (byte)*pcVar7;
        if (bVar1 != *pcVar7) {
LAB_10090245:
          uVar2 = -(uint)bVar10 | 1;
          goto LAB_1009024a;
        }
        if (bVar1 == 0) break;
        bVar1 = pbVar5[1];
        bVar10 = bVar1 < (byte)pcVar7[1];
        if (bVar1 != pcVar7[1]) goto LAB_10090245;
        pbVar5 = pbVar5 + 2;
        pcVar7 = pcVar7 + 2;
      } while (bVar1 != 0);
      uVar2 = 0;
LAB_1009024a:
      if (uVar2 == 0) {
        local_4c = (*DAT_101b26f8)("models/flash2.mdl",&local_54);
      }
      pcVar7 = "police/models/weapons/rifle/p_rifle.mdl";
      pbVar5 = pbVar8;
      do {
        bVar1 = *pbVar5;
        bVar10 = bVar1 < (byte)*pcVar7;
        if (bVar1 != *pcVar7) {
LAB_10090290:
          uVar2 = -(uint)bVar10 | 1;
          goto LAB_10090295;
        }
        if (bVar1 == 0) break;
        bVar1 = pbVar5[1];
        bVar10 = bVar1 < (byte)pcVar7[1];
        if (bVar1 != pcVar7[1]) goto LAB_10090290;
        pbVar5 = pbVar5 + 2;
        pcVar7 = pcVar7 + 2;
      } while (bVar1 != 0);
      uVar2 = 0;
LAB_10090295:
      local_48 = 3.0;
      if (uVar2 == 0) {
        local_4c = (*DAT_101b26f8)("models/flash2.mdl",&local_54);
        local_48 = 4.0;
      }
      pcVar7 = "police/models/weapons/tmp/p_tmp.mdl";
      do {
        bVar1 = *pbVar8;
        bVar10 = bVar1 < (byte)*pcVar7;
        if (bVar1 != *pcVar7) {
LAB_100902e1:
          uVar2 = -(uint)bVar10 | 1;
          goto LAB_100902e6;
        }
        if (bVar1 == 0) break;
        bVar1 = pbVar8[1];
        bVar10 = bVar1 < (byte)pcVar7[1];
        if (bVar1 != pcVar7[1]) goto LAB_100902e1;
        pbVar8 = pbVar8 + 2;
        pcVar7 = pcVar7 + 2;
      } while (bVar1 != 0);
      uVar2 = 0;
LAB_100902e6:
      if (uVar2 == 0) {
        local_4c = (*DAT_101b26f8)("models/flash1.mdl",&local_54);
        local_48 = 2.0;
      }
      if (param_3 != '\0') {
        local_4c = (*DAT_101b26f8)("models/flash3.mdl",&local_54);
      }
      if ((char)local_60 != '\0') {
        local_48 = 2.0;
      }
      local_90 = 0x3f800000;
      uStack_8c = 0;
      uStack_88 = 0;
      uStack_84 = 0;
      fVar11 = (float10)(*DAT_101b2714)(0xbf800000,0x3f800000);
      iVar9 = local_5c;
      pbVar8 = local_58;
      puVar3 = &DAT_105499a0;
      for (iVar6 = 0x2ee; iVar6 != 0; iVar6 = iVar6 + -1) {
        *puVar3 = *(undefined4 *)pbVar8;
        pbVar8 = pbVar8 + 4;
        puVar3 = puVar3 + 1;
      }
      local_48 = (float)(fVar11 + (float10)local_48);
      _DAT_10549c90 = local_48 * param_4;
      _DAT_1054a534 = local_4c;
      _DAT_10549c78 = local_54;
      _DAT_1054a4ec = local_44[local_5c * 3 + 1];
      _DAT_1054a4f0 = local_44[local_5c * 3 + 2];
      _DAT_1054a4e8 = local_44[local_5c * 3];
      DAT_105499a4 = 0;
      DAT_1054a4f8 = *(float *)(local_58 + 0xb58);
      _DAT_1054a4fc = *(float *)(local_58 + 0xb5c);
      _DAT_1054a4f4 = *(undefined4 *)(local_58 + 0xb54);
      fVar11 = (float10)(*DAT_101b2714)(0x3f800000,0x43b38000);
      _DAT_10549c98 = 5;
      _DAT_1054a4fc = (float)fVar11;
      _DAT_10549c9c = 100;
      if (param_3 != '\0') {
        DAT_1054a4f8 = DAT_1054a4f8 + 90.0;
      }
      (*DAT_101b26fc)(0,&DAT_105499a0);
      if (param_3 == '\0') {
        FUN_1004bb80(local_44 + iVar9 * 3);
      }
      else {
        puVar3 = (undefined4 *)(**(code **)(DAT_101b2754 + 0x100))(0);
        iVar6 = local_5c;
        *puVar3 = local_44[iVar9 * 3];
        puVar3[1] = local_44[local_5c * 3 + 1];
        puVar3[2] = local_44[local_5c * 3 + 2];
        puVar3[3] = 0x43000000;
        *(undefined2 *)(puVar3 + 4) = 0x60e1;
        *(undefined1 *)((int)puVar3 + 0x12) = 0;
        fVar11 = (float10)(*DAT_101b26e0)();
        puVar3[5] = (float)(fVar11 + (float10)0.06);
        puVar3 = (undefined4 *)FUN_1005c0f0(0);
        *puVar3 = local_44[iVar6 * 3];
        puVar3[1] = local_44[iVar6 * 3 + 1];
        uVar4 = local_44[iVar6 * 3 + 2];
        local_64 = 0.0;
        *(ulonglong *)(puVar3 + 4) = CONCAT44(0x3ebd70a4,local_90);
        puVar3[2] = uVar4;
        puVar3[3] = 0x43000000;
        puVar3[6] = 0;
        fVar11 = (float10)(*DAT_101b26e0)();
        puVar3[7] = (float)(fVar11 + (float10)0.06);
      }
      local_78 = *(undefined8 *)(local_58 + 0xb54);
      local_70 = *(undefined4 *)(local_58 + 0xb5c);
      (*DAT_101b2668)(&local_78,local_b4,local_a8,local_9c);
      if (DAT_101ba478 == 3) {
        uVar4 = (**(code **)(DAT_101b2758 + 0xc))("models/shell.mdl");
        local_6c = DAT_101ba480 / 20.0;
        local_68 = DAT_101ba484 / 20.0;
        local_64 = DAT_101ba488 / 20.0;
        FUN_1004e000(local_38,&local_6c,0,uVar4,1);
      }
    }
  }
  __security_check_cookie(local_14 ^ (uint)&stack0xfffffff0);
  return;
}

