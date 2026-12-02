
int FUN_1008e6e0(int param_1,int param_2)

{
  int iVar1;
  int iVar2;
  int in_ECX;
  int iVar3;
  
  iVar1 = *(int *)(in_ECX + 0x44);
  iVar2 = *(int *)(param_2 + 0x9c);
  iVar3 = *(int *)(iVar1 + 0xb0) + iVar2 * 0x68 + iVar1;
  if (iVar2 == 0) {
    return *(int *)(iVar3 + 100) + *(int *)(param_2 + 0x7c) + iVar1;
  }
  iVar1 = *(int *)(param_1 + 0x7c);
  if (iVar1 == 0) {
    iVar1 = (*DAT_105457b0)(0x10,4);
    *(int *)(param_1 + 0x7c) = iVar1;
    iVar2 = *(int *)(param_2 + 0x9c);
  }
  iVar2 = (*DAT_105457b4)(iVar1 + iVar2 * 4);
  if (iVar2 == 0) {
    iVar3 = iVar3 + 0x20;
    (*DAT_101b26ac)("loading %s\n",iVar3);
    (*DAT_105457b8)(iVar3,iVar1 + *(int *)(param_2 + 0x9c) * 4);
  }
  return *(int *)(iVar1 + *(int *)(param_2 + 0x9c) * 4) + *(int *)(param_2 + 0x7c);
}

