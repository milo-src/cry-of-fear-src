
void FUN_10059500(void)

{
  int iVar1;
  undefined4 uVar2;
  float local_1c;
  float local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  
  iVar1 = (*DAT_101b26a0)();
  if (iVar1 < 2) {
    (*DAT_101b26a8)("usage: pastedecal <decal name>\n");
    return;
  }
  (*DAT_101b2668)(&DAT_105595f0,&local_1c,0,0);
  local_8 = local_1c * 1024.0;
  local_c = local_18 * 1024.0;
  local_10 = local_14 * 1024.0;
  uVar2 = (*DAT_101b26a4)(1,0);
  FUN_100584f0(DAT_105595cc,DAT_105595d0,DAT_105595d4,local_8 + DAT_105595cc,local_c + DAT_105595d0,
               local_10 + DAT_105595d4,uVar2);
  return;
}

