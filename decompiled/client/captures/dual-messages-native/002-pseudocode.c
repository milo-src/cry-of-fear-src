
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_10090780(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  char cVar1;
  byte bVar2;
  char *pcVar3;
  int iVar4;
  byte *pbVar5;
  undefined4 uVar6;
  char *pcVar7;
  uint uVar8;
  bool bVar9;
  
  FUN_10080850(param_3,param_2);
  pcVar3 = (char *)FUN_10080a60();
  pcVar7 = pcVar3;
  do {
    cVar1 = *pcVar7;
    pcVar7 = pcVar7 + 1;
    pcVar7[0x1054586f - (int)pcVar3] = cVar1;
  } while (cVar1 != '\0');
  _DAT_105458b4 = FUN_100808b0();
  DAT_10545864 = FUN_100808b0();
  DAT_10545868 = FUN_100808b0();
  DAT_105457a8 = FUN_10080a10();
  iVar4 = FUN_100ae780();
  if (iVar4 != 0) {
    DAT_10559518 = iVar4;
  }
  pbVar5 = &DAT_10545870;
  pcVar7 = "models/null.mdl";
  do {
    bVar2 = *pbVar5;
    bVar9 = bVar2 < (byte)*pcVar7;
    if (bVar2 != *pcVar7) {
LAB_10090815:
      uVar8 = -(uint)bVar9 | 1;
      goto LAB_1009081a;
    }
    if (bVar2 == 0) break;
    bVar2 = pbVar5[1];
    bVar9 = bVar2 < (byte)pcVar7[1];
    if (bVar2 != pcVar7[1]) goto LAB_10090815;
    pbVar5 = pbVar5 + 2;
    pcVar7 = pcVar7 + 2;
  } while (bVar2 != 0);
  uVar8 = 0;
LAB_1009081a:
  DAT_105458b0 = -(uint)(uVar8 != 0) & 3;
  DAT_1054586c = (uint)(uVar8 == 0);
  uVar6 = (*DAT_105457bc)(&DAT_10545870,1);
  (*DAT_105457c0)(uVar6);
  return 1;
}

