
void FUN_10094580(undefined4 param_1)

{
  undefined4 uVar1;
  undefined1 local_108 [256];
  uint local_8;
  
  local_8 = DAT_10190600 ^ (uint)&stack0xfffffffc;
  uVar1 = 0x280;
  if (DAT_1018f430 < 0x280) {
    uVar1 = 0x140;
  }
  FUN_1000c900(local_108,param_1,uVar1);
  (*DAT_101b2608)(local_108);
  __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
  return;
}

