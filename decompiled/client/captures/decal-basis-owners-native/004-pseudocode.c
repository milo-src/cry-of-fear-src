
void FUN_10069290(void)

{
  int iVar1;
  int in_ECX;
  
  iVar1 = *(int *)(in_ECX + 0x24);
  if (iVar1 != 0) {
    FUN_10069290();
    FUN_100b42a4(iVar1,0x28);
  }
  return;
}

