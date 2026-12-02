
uint FUN_10077b40(char param_1)

{
  uint uVar1;
  int in_ECX;
  
  uVar1 = (int)*(float *)(*(int *)(in_ECX + 0xf10) + 0xc) + 1;
  if (DAT_105593b8 < 5) {
    if (4 < (int)uVar1) {
      uVar1 = 3;
      if (param_1 != '\0') {
        uVar1 = 0;
      }
      return uVar1;
    }
    if (uVar1 == 1) {
      return 3;
    }
  }
  else if (2 < (int)uVar1) {
    uVar1 = (uint)(param_1 == '\0');
  }
  return uVar1;
}

