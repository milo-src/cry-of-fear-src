
void FUN_10052aa0(int param_1)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = *(undefined4 *)(param_1 + 4);
  iVar2 = (*DAT_101b26dc)(uVar1);
  if ((iVar2 != 0) && (*(int *)(iVar2 + 0x364) != 0)) {
    iVar2 = (*DAT_101b26dc)(*(int *)(iVar2 + 0x364));
    if (iVar2 != 0) {
      DAT_101ba474 = 1;
      DAT_101ba478 = *(undefined4 *)(param_1 + 0x38);
      DAT_101ba484 = *(undefined4 *)(param_1 + 0x18);
      DAT_101ba488 = *(undefined4 *)(param_1 + 0x1c);
      DAT_101ba480 = *(undefined4 *)(param_1 + 0x14);
      DAT_101ba47c = uVar1;
    }
  }
  return;
}

