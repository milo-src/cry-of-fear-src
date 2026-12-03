
void FUN_1004e390(void)

{
  int iVar1;
  
  iVar1 = FUN_1004e3c0();
  if (iVar1 != 0) {
    *(uint *)(iVar1 + 0x2ec) = *(uint *)(iVar1 + 0x2ec) | 2;
  }
  return;
}

