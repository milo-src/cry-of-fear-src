
void FUN_10057920(void)

{
  int iVar1;
  int in_ECX;
  
  thunk_FUN_100f7be4(*(undefined4 *)(in_ECX + 0x14));
  iVar1 = *(int *)(in_ECX + 0x10);
  if (iVar1 != 0) {
    FUN_10057920();
    FUN_100b42a4(iVar1,0x1c);
  }
  return;
}

