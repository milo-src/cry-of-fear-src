
void FUN_1007a7f0(int *param_1)

{
  char *_Str;
  int iVar1;
  
  _Str = (char *)(*DAT_101b26a4)(1);
  if (*_Str == '\0') {
    param_1[1] = 0;
    *param_1 = 0;
    param_1[2] = 4;
    return;
  }
  iVar1 = _atoi(_Str);
  if (*param_1 == iVar1) {
    iVar1 = param_1[1];
    *param_1 = 0;
  }
  else {
    if (param_1[1] != iVar1) {
      return;
    }
    iVar1 = 0;
    param_1[1] = 0;
    if (*param_1 != 0) {
      return;
    }
  }
  if ((iVar1 == 0) && ((param_1[2] & 1U) != 0)) {
    param_1[2] = param_1[2] & 0xfffffffeU | 4;
    return;
  }
  return;
}

