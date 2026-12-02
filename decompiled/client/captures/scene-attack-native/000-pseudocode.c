
void FUN_10078ae0(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined1 local_a0 [12];
  float local_94;
  float local_90;
  float local_8c;
  undefined1 local_88 [64];
  undefined1 local_48 [64];
  uint local_8;
  
  local_8 = DAT_10190600 ^ (uint)&stack0xfffffffc;
  if (DAT_10543340 != '\0') {
    (*DAT_101b2654)("ironsightzoomin");
    __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
    return;
  }
  if (DAT_101b2600 != 0) {
    if ((*(int *)(DAT_101b2600 + 0x142c) != 0) &&
       (*(char *)(*(int *)(DAT_101b2600 + 0x142c) + 0x39c) != '\0')) {
      (*DAT_101b2654)("readylobby");
      __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
      return;
    }
    iVar1 = *(int *)(DAT_101b2600 + 0x1488);
    if ((iVar1 != 0) && ((*(char *)(iVar1 + 0xbc) != '\0' && (*(char *)(iVar1 + 0xbd) == '\0')))) {
      DAT_101b27b8 = 0;
      *(undefined1 *)(*(int *)(DAT_101b2600 + 0x1488) + 0xbe) = 1;
      *(undefined1 *)(*(int *)(DAT_101b2600 + 0x1488) + 0xcc) = 0;
      (**(code **)(**(int **)(*(int *)(DAT_101b2600 + 0x1488) + 0x2b4) + 0x120))
                (0xff,0xff,0xff,0xff);
    }
  }
  if (DAT_10542bc0 != 0) {
    (*DAT_101b2654)("attack1pressed");
  }
  if ((DAT_101b2f10 < 1) || (5 < DAT_101b2f10)) {
    if (DAT_10542bb8 != 0) {
      iVar1 = (int)DAT_105458dc;
      iVar3 = (int)DAT_105458e0;
      iVar2 = (int)DAT_105458e4;
      (*DAT_101b2668)(&DAT_105595c0,&local_94,local_a0,0);
      FUN_1000c900(local_48,"wheelchairendvec %i %i %i",(int)(local_94 * 4096.0 + DAT_105458dc),
                   (int)(local_90 * 4096.0 + DAT_105458e0),(int)(local_8c * 4096.0 + DAT_105458e4));
      (*DAT_101b2654)(local_48);
      FUN_1000c900(local_88,"wheelchairfire1 %i %i %i",iVar1,iVar3,iVar2);
      (*DAT_101b2654)(local_88);
    }
    if (DAT_105436d8 != 0) {
      (*DAT_101b2654)("telescopecancel");
    }
    FUN_1007a780(&DAT_10543498);
    FUN_10076a20(1);
  }
  __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
  return;
}

