
void FUN_1008f150(void)

{
  char cVar1;
  char *pcVar2;
  int in_ECX;
  int iVar3;
  int iVar4;
  int iVar5;
  char *pcVar6;
  int local_c;
  
  local_c = 0;
  iVar3 = *(int *)(in_ECX + 0x44);
  pcVar6 = (char *)(*(int *)(iVar3 + 0x90) + iVar3);
  *(undefined4 *)(in_ECX + 0x5c) = *(undefined4 *)(iVar3 + 0x8c);
  if (0 < *(int *)(iVar3 + 0x8c)) {
    iVar3 = in_ECX + 0x60;
    iVar4 = 0;
    do {
      pcVar2 = pcVar6;
      do {
        cVar1 = *pcVar2;
        pcVar2 = pcVar2 + 1;
        pcVar2[(iVar3 - (int)pcVar6) + -1] = cVar1;
      } while (cVar1 != '\0');
      iVar5 = in_ECX + 0x2860 + iVar4;
      FUN_10091190(*(int *)(in_ECX + 0x40a8) + iVar4,iVar5 + -0x1800);
      FUN_10091190(*(int *)(in_ECX + 0x40ac) + iVar4,iVar5);
      pcVar6 = pcVar6 + 0x70;
      local_c = local_c + 1;
      iVar3 = iVar3 + 0x20;
      iVar4 = iVar4 + 0x30;
    } while (local_c < *(int *)(*(int *)(in_ECX + 0x44) + 0x8c));
  }
  return;
}

