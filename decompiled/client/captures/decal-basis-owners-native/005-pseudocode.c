
void FUN_100692b0(void)

{
  int iVar1;
  int in_ECX;
  
  iVar1 = *(int *)(in_ECX + 0x28);
  if (iVar1 != 0) {
    FUN_100692b0();
    FUN_100b42a4(iVar1,0x2c);
  }
  return;
}

