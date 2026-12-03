
void FUN_1004e5b0(int param_1)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = (**(code **)(DAT_101b2758 + 0x24))(*(undefined4 *)(param_1 + 0x30));
  if (((*(int *)(param_1 + 0xc) == 0) && (iVar1 != 0)) && (*(int *)(iVar1 + 0x60) == 4)) {
    uVar2 = FUN_1004e530(iVar1);
    FUN_1004e890(param_1,uVar2);
  }
  return;
}

