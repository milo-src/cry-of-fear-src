
void FUN_10069250(char *param_1)

{
  char cVar1;
  int in_ECX;
  int iVar2;
  
  iVar2 = in_ECX - (int)param_1;
  do {
    cVar1 = *param_1;
    param_1 = param_1 + 1;
    param_1[iVar2 + -1] = cVar1;
  } while (cVar1 != '\0');
  *(int *)(in_ECX + 0x28) = DAT_104e114c;
  DAT_104e114c = in_ECX;
  return;
}

