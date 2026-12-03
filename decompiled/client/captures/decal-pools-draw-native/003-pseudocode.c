
void FUN_100586c0(void)

{
  int iVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined *puVar4;
  
  DAT_101bf358 = 0;
  DAT_101bf35c = 0;
  FUN_10057cc0();
  if (((DAT_101bf348 != 0) || (DAT_101bf34c != 0)) && (*(float *)(DAT_101bf360 + 0xc) != 0.0)) {
    (*DAT_101be698)(0xbe2);
    (*DAT_101be650)(0x306,0x300);
    (*DAT_101be67c)(0);
    (*DAT_101be6ec)(0xbf800000,0xbf800000);
    (*DAT_101be698)(0x8037);
    FUN_10062f10(1,0,0,0);
    iVar2 = 0;
    if (0 < DAT_101bf348) {
      puVar3 = &DAT_101c1368;
      do {
        iVar1 = FUN_100587d0(puVar3);
        if (iVar1 != 0) {
          DAT_101bf358 = DAT_101bf358 + 1;
        }
        iVar2 = iVar2 + 1;
        puVar3 = puVar3 + 8;
      } while (iVar2 < DAT_101bf348);
    }
    iVar2 = 0;
    if (0 < DAT_101bf34c) {
      puVar4 = &DAT_101bf368;
      do {
        iVar1 = FUN_100587d0(puVar4);
        if (iVar1 != 0) {
          DAT_101bf35c = DAT_101bf35c + 1;
        }
        iVar2 = iVar2 + 1;
        puVar4 = puVar4 + 0x20;
      } while (iVar2 < DAT_101bf34c);
    }
    (*DAT_101be688)(0x8037);
  }
  return;
}

