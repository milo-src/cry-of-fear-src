
undefined4 * FUN_10057950(void)

{
  int iVar1;
  
  iVar1 = DAT_101bf350 * 8;
  if (DAT_101bf348 < 0x400) {
    DAT_101bf348 = DAT_101bf348 + 1;
  }
  DAT_101bf350 = DAT_101bf350 + 1;
  if (DAT_101bf350 == 0x400) {
    DAT_101bf350 = 0;
  }
  return &DAT_101c1368 + iVar1;
}

