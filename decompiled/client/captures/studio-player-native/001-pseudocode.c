
void FUN_1008bd20(void)

{
  int in_ECX;
  int iVar1;
  int iVar2;
  int local_8;
  
  iVar2 = *(int *)(in_ECX + 0x44);
  if (*(int *)(iVar2 + 0xd4) < 5) {
    iVar1 = 0;
    if (0 < *(int *)(iVar2 + 0xd4)) {
      iVar2 = *(int *)(iVar2 + 0xd8) + 0x28 + iVar2;
      local_8 = 0;
      do {
        FUN_10091790(iVar2,*(int *)(iVar2 + -4) * 0x30 + *(int *)(in_ECX + 0x40ac),
                     *(int *)(in_ECX + 0x30) + 0xb60 + local_8);
        iVar1 = iVar1 + 1;
        local_8 = local_8 + 0xc;
        iVar2 = iVar2 + 0x58;
      } while (iVar1 < *(int *)(*(int *)(in_ECX + 0x44) + 0xd4));
    }
    iVar2 = (*DAT_101b2698)();
    if (1 < iVar2) {
      FUN_10065260();
    }
    return;
  }
  (*DAT_101b26ac)("Too many attachments on %s\n",*(undefined4 *)(*(int *)(in_ECX + 0x30) + 0xb94));
                    /* WARNING: Subroutine does not return */
  _exit(-1);
}

