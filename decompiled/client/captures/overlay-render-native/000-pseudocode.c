
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_1008bab0(void)

{
  float fVar1;
  float10 fVar2;
  
  fVar2 = (float10)(*DAT_101b26e0)();
  fVar1 = (float)fVar2;
  if ((DAT_1018d578 == 0) || (DAT_105458b0 != 3)) {
    if (DAT_105458b0 == 7) {
      if (DAT_1018a3fc == '\0') {
        return 0;
      }
      return 1;
    }
  }
  else if ((DAT_1018d578 != 0) && (*(int *)(DAT_1018d578 + 0x9c) != 0xf)) {
    return 0;
  }
  if (DAT_1054586c != 0) {
    if (DAT_1054586c != 2) {
      if (DAT_1054586c == 3) {
        if (fVar1 <= _DAT_105458b8) {
          return 1;
        }
        DAT_1054586c = 1;
      }
      return 0;
    }
    if (_DAT_105458b8 < fVar1) {
      DAT_1054586c = 0;
      DAT_10550624 = 2;
      _DAT_10550654 = fVar1;
      if (DAT_105458b0 != 2) {
        DAT_10550624 = 0;
      }
    }
  }
  return 1;
}

