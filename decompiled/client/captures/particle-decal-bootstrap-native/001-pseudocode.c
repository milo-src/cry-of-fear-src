
void FUN_10094470(void)

{
  int iVar1;
  int *in_ECX;
  
  iVar1 = *in_ECX;
  while (iVar1 != 0) {
    iVar1 = *(int *)(*in_ECX + 8);
    FUN_100b42a4(*in_ECX,0xc);
    *in_ECX = iVar1;
  }
  in_ECX[1] = 0;
  return;
}

