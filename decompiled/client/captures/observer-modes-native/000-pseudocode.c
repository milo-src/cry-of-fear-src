
void FUN_10076860(byte param_1)

{
  int iVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  int in_ECX;
  int iVar5;
  bool bVar6;
  undefined1 local_28 [32];
  uint local_8;
  
  local_8 = DAT_10190600 ^ (uint)&stack0xfffffffc;
  iVar3 = (*DAT_101b2768)();
  iVar5 = DAT_105593bc;
  if (iVar3 != 0) {
    bVar6 = DAT_105593bc != 0;
    DAT_105593bc = 0;
    iVar3 = 1;
    if (bVar6) {
      iVar3 = iVar5;
    }
    FUN_100a8f80();
    iVar5 = iVar3;
    do {
      iVar5 = iVar5 + (param_1 ^ 1) * 2 + -1;
      if (iVar5 < 0x41) {
        if (iVar5 < 1) {
          iVar5 = 0x40;
        }
      }
      else {
        iVar5 = 1;
      }
      iVar4 = (*DAT_101b26dc)(iVar5);
      cVar2 = FUN_10076e40(iVar4);
      iVar1 = iVar5;
    } while ((cVar2 == '\0') && (iVar1 = DAT_105593bc, iVar5 != iVar3));
    DAT_105593bc = iVar1;
    if (DAT_105593bc == 0) {
      (*DAT_101b26ac)("No observer targets.\n");
      DAT_10559540 = *(undefined4 *)(in_ECX + 0xf18);
      DAT_10559544 = *(undefined4 *)(in_ECX + 0xf1c);
      DAT_10559548 = *(undefined4 *)(in_ECX + 0xf20);
      DAT_1055954c = *(undefined4 *)(in_ECX + 0xf24);
      DAT_10559550 = *(undefined4 *)(in_ECX + 0xf28);
      DAT_10559554 = *(undefined4 *)(in_ECX + 0xf2c);
    }
    else {
      DAT_10559540 = *(undefined4 *)(iVar4 + 0xb48);
      DAT_10559544 = *(undefined4 *)(iVar4 + 0xb4c);
      DAT_10559548 = *(undefined4 *)(iVar4 + 0xb50);
      DAT_1055954c = *(undefined4 *)(iVar4 + 0xb54);
      DAT_10559550 = *(undefined4 *)(iVar4 + 0xb58);
      DAT_10559554 = *(undefined4 *)(iVar4 + 0xb5c);
    }
    DAT_1055b5d4 = 1;
    __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
    return;
  }
  FUN_1000c900(local_28,"follownext %i",param_1);
  (*DAT_101b2654)(local_28);
  __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
  return;
}

