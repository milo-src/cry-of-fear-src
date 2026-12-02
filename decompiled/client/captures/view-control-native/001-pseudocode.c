
void FUN_10076a20(uint param_1)

{
  int iVar1;
  int in_ECX;
  int iVar2;
  int iVar3;
  float10 fVar4;
  
  fVar4 = (float10)(*DAT_101b26e0)();
  iVar2 = DAT_105593b8;
  iVar3 = (int)*(float *)(*(int *)(in_ECX + 0xf10) + 0xc);
  if (((DAT_101b2600 != 0) && (DAT_1018f648 == 0)) && (DAT_105593b8 != 0)) {
    iVar1 = (**(code **)(DAT_101b275c + 4))();
    if ((iVar1 != 0) && (iVar1 = (*DAT_101b2768)(), iVar1 == 0)) {
      return;
    }
    if ((double)*(float *)(in_ECX + 0x1268) <= (double)fVar4) {
      if ((param_1 & 0x20) != 0) {
        iVar3 = FUN_10077b40(1);
      }
      iVar1 = (*DAT_101b2768)();
      if (iVar1 != 0) {
        if ((param_1 & 2) != 0) {
          if (DAT_105593b8 == 1) {
            iVar2 = 2;
          }
          else if (DAT_105593b8 == 2) {
            iVar2 = 4;
          }
          else if (DAT_105593b8 == 4) {
            iVar2 = 3;
          }
          else if (DAT_105593b8 == 3) {
            iVar2 = 5;
          }
          else {
            iVar2 = (uint)(DAT_105593b8 == 5) * 4 + 2;
          }
        }
        if ((param_1 & 0x801) != 0) {
          FUN_10076860((byte)(param_1 >> 0xb) & 1);
          if (DAT_105593b8 == 3) {
            if (DAT_1018d27c == '\0') {
              (*DAT_101b2694)(&DAT_1055954c);
            }
            DAT_1055b5d4 = 1;
          }
          *(undefined4 *)(*(int *)(in_ECX + 0xf0c) + 0xc) = 0;
        }
      }
      FUN_10077540(iVar2,iVar3);
      if (DAT_105593b8 == 5) {
        if ((param_1 & 8) != 0) {
          *(undefined4 *)(in_ECX + 0x126c) = 0x3c23d70a;
        }
        if ((param_1 & 0x10) != 0) {
          *(undefined4 *)(in_ECX + 0x126c) = 0xbc23d70a;
        }
        if ((param_1 & 0x200) != 0) {
          *(undefined4 *)(in_ECX + 0x1270) = 0xc1400000;
        }
        if ((param_1 & 0x400) != 0) {
          *(undefined4 *)(in_ECX + 0x1270) = 0x41400000;
        }
      }
      *(float *)(in_ECX + 0x1268) = (float)((double)fVar4 + 0.2);
    }
  }
  return;
}

