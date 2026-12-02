
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_10090670(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  byte bVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  byte *pbVar5;
  uint uVar6;
  char *pcVar7;
  bool bVar8;
  float10 fVar9;
  
  FUN_10080850(param_3,param_2);
  iVar2 = FUN_100808b0();
  pcVar7 = "models/null.mdl";
  pbVar5 = &DAT_10545870;
  do {
    bVar1 = *pbVar5;
    bVar8 = bVar1 < (byte)*pcVar7;
    if (bVar1 != *pcVar7) {
LAB_100906b5:
      uVar6 = -(uint)bVar8 | 1;
      goto LAB_100906ba;
    }
    if (bVar1 == 0) break;
    bVar1 = pbVar5[1];
    bVar8 = bVar1 < (byte)pcVar7[1];
    if (bVar1 != pcVar7[1]) goto LAB_100906b5;
    pbVar5 = pbVar5 + 2;
    pcVar7 = pcVar7 + 2;
  } while (bVar1 != 0);
  uVar6 = 0;
LAB_100906ba:
  DAT_105458b0 = -(uint)(uVar6 != 0) & 3;
  DAT_1054586c = (uint)(uVar6 == 0);
  fVar9 = (float10)(*DAT_101b26e0)();
  _DAT_10550654 = (float)fVar9;
  DAT_10550624 = iVar2;
  uVar3 = (*DAT_105457bc)(&DAT_10545870,1);
  iVar4 = (*DAT_105457c0)(uVar3);
  iVar4 = *(int *)(iVar4 + 0xa8) + iVar2 * 0xb0 + iVar4;
  fVar9 = (float10)(*DAT_101b26e0)();
  _DAT_105458b8 =
       (float)(fVar9 + (float10)((float)*(int *)(iVar4 + 0x38) / *(float *)(iVar4 + 0x20)));
  return 1;
}

