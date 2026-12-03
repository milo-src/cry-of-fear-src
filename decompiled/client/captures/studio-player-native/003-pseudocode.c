
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_1008efe0(void)

{
  float fVar1;
  int in_ECX;
  int iVar2;
  
  (*DAT_10545844)(0);
  fVar1 = *(float *)(*(int *)(in_ECX + 0x2c) + 0xc);
  if (fVar1 == 2.0) {
    (*DAT_10545820)();
  }
  else if (fVar1 == 3.0) {
    (*DAT_10545818)();
  }
  else {
    iVar2 = 0;
    if (0 < *(int *)(*(int *)(in_ECX + 0x44) + 0xcc)) {
      do {
        (*DAT_10545800)(iVar2,in_ECX + 0x48,in_ECX + 0x4c);
        (*DAT_10545814)();
        iVar2 = iVar2 + 1;
      } while (iVar2 < *(int *)(*(int *)(in_ECX + 0x44) + 0xcc));
    }
  }
  iVar2 = *(int *)(in_ECX + 0x2c);
  if (*(float *)(iVar2 + 0xc) == 4.0) {
    (**(code **)(DAT_101b2750 + 4))(5);
    (*DAT_10545818)();
    (**(code **)(DAT_101b2750 + 4))(0);
    iVar2 = *(int *)(in_ECX + 0x2c);
  }
  if (*(float *)(iVar2 + 0xc) == 5.0) {
    (*DAT_1054581c)();
  }
                    /* WARNING: Could not recover jumptable at 0x1008f0aa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*_DAT_10545848)();
  return;
}

