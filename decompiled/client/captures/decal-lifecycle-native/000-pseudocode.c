
void FUN_10057890(char *param_1,uint param_2,undefined4 param_3)

{
  char cVar1;
  undefined4 uVar2;
  int in_ECX;
  int iVar3;
  
  iVar3 = in_ECX - (int)param_1;
  do {
    cVar1 = *param_1;
    param_1 = param_1 + 1;
    param_1[iVar3 + -1] = cVar1;
  } while (cVar1 != '\0');
  uVar2 = FUN_100b42b2(-(uint)((int)((ulonglong)param_2 * 0x10 >> 0x20) != 0) |
                       (uint)((ulonglong)param_2 * 0x10));
  *(uint *)(in_ECX + 0x18) = param_2;
  *(undefined4 *)(in_ECX + 0x14) = uVar2;
  FUN_100d31f0(uVar2,param_3,param_2 << 4);
  *(int *)(in_ECX + 0x10) = DAT_101be940;
  DAT_101be940 = in_ECX;
  return;
}

