
void FUN_10069210(char *param_1,undefined4 param_2)

{
  char cVar1;
  int in_ECX;
  int iVar2;
  
  *(undefined4 *)(in_ECX + 0x20) = param_2;
  iVar2 = in_ECX - (int)param_1;
  do {
    cVar1 = *param_1;
    param_1 = param_1 + 1;
    param_1[iVar2 + -1] = cVar1;
  } while (cVar1 != '\0');
  *(int *)(in_ECX + 0x24) = DAT_104e1148;
  DAT_104e1148 = in_ECX;
  return;
}

