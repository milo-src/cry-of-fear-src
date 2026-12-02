
void FUN_10077540(int param_1,int param_2)

{
  char cVar1;
  uint uVar2;
  int iVar3;
  undefined4 uVar4;
  int in_ECX;
  
  uVar2 = DAT_10190600 ^ (uint)&stack0xfffffffc;
  if (param_1 == -1) {
    param_1 = DAT_105593b8;
  }
  if (param_2 == -1) {
    param_2 = (int)*(float *)(*(int *)(in_ECX + 0xf10) + 0xc);
  }
  *(float *)(*(int *)(in_ECX + 0xf10) + 0xc) = (float)param_2;
  if (param_1 - 1U < 6) {
    if (param_1 != DAT_105593b8) {
      iVar3 = (*DAT_101b2768)();
      if (iVar3 != 0) {
        if ((DAT_105593bc == 0) && (param_1 != 3)) {
          uVar4 = (*DAT_101b26dc)(*(undefined4 *)(in_ECX + 0x1274));
          cVar1 = FUN_10076e40(uVar4);
          if (cVar1 == '\0') {
            FUN_10076860(0);
          }
          else {
            DAT_105593bc = *(int *)(in_ECX + 0x1274);
            DAT_105593c0 = *(undefined4 *)(in_ECX + 0x1278);
          }
        }
                    /* WARNING: Could not recover jumptable at 0x100775fc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (*(code *)(&PTR_LAB_100777d8)[param_1 - 1U])();
        return;
      }
    }
  }
  else {
    (*DAT_101b26a8)("Invalid spectator mode.\n");
  }
  __security_check_cookie(uVar2 ^ (uint)&stack0xfffffffc);
  return;
}

