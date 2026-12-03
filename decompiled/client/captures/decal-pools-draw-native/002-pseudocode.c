
void FUN_10057cc0(void)

{
  int iVar1;
  undefined4 *puVar2;
  
  iVar1 = (*DAT_101b26dc)(0);
  if (*(int *)(iVar1 + 0xb94) != 0) {
    iVar1 = 0;
    if (0 < DAT_101bf354) {
      puVar2 = &DAT_101c937c;
      do {
        FUN_10057da0(puVar2[-5],puVar2[-4],puVar2[-3],puVar2[-2],puVar2[-1],*puVar2,puVar2 + 1,
                     puVar2[5]);
        iVar1 = iVar1 + 1;
        puVar2 = puVar2 + 0xb;
      } while (iVar1 < DAT_101bf354);
    }
    DAT_101bf354 = 0;
  }
  return;
}

