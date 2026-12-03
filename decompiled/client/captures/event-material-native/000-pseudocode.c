
void FUN_1004ea60(undefined4 param_1,int param_2,undefined4 param_3,undefined4 param_4,int param_5)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  int iVar4;
  char *pcVar5;
  undefined4 uVar6;
  char *pcVar7;
  undefined4 local_a4;
  undefined4 local_a0;
  undefined4 local_98;
  char local_94 [12];
  undefined1 local_88;
  char local_54 [64];
  uint local_14;
  void *local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_8 = 0xffffffff;
  puStack_c = &LAB_101347fe;
  local_10 = ExceptionList;
  local_14 = DAT_10190600 ^ (uint)&stack0xfffffffc;
  ExceptionList = &local_10;
  local_98 = 0x41a00000;
  local_a4 = 0x42480000;
  local_a0 = 0x41200000;
  if (param_5 == 0xd) {
    local_98 = 0x420c0000;
    local_a4 = 0x42820000;
    local_a0 = 0x40e00000;
  }
  else if (param_5 == 0xe) {
    local_98 = 0x41f00000;
    local_a4 = 0x42700000;
    local_a0 = 0x41700000;
  }
  iVar3 = (**(code **)(DAT_101b2758 + 0x20))(param_2,local_14);
  uVar2 = 0;
  if (iVar3 < 1) {
    if ((iVar3 == 0) &&
       (pcVar5 = (char *)(**(code **)(DAT_101b2758 + 0x4c))
                                   (*(undefined4 *)(param_2 + 0x30),param_3,param_4),
       pcVar5 != (char *)0x0)) {
      pcVar7 = pcVar5;
      do {
        cVar1 = *pcVar7;
        pcVar7 = pcVar7 + 1;
        pcVar7[(int)(local_54 + (-1 - (int)pcVar5))] = cVar1;
      } while (cVar1 != '\0');
      pcVar5 = local_54;
      if ((local_54[0] == '-') || (local_54[0] == '+')) {
        pcVar5 = local_54 + 2;
        local_54[0] = local_54[2];
      }
      if ((((local_54[0] == '{') || (local_54[0] == '!')) || (local_54[0] == '~')) ||
         (local_54[0] == ' ')) {
        pcVar5 = pcVar5 + 1;
      }
      pcVar7 = pcVar5;
      do {
        cVar1 = *pcVar7;
        pcVar7 = pcVar7 + 1;
        pcVar7[(int)(local_94 + (-1 - (int)pcVar5))] = cVar1;
      } while (cVar1 != '\0');
      local_88 = 0;
      uVar2 = FUN_10012340(local_94);
    }
  }
  else {
    iVar4 = (*DAT_101b2698)();
    if (iVar3 <= iVar4) {
      uVar2 = 0x46;
    }
  }
  iVar4 = (**(code **)(DAT_101b2758 + 0x24))(*(undefined4 *)(param_2 + 0x30));
  iVar3 = DAT_101b2754;
  switch(uVar2) {
  case 0x44:
  case 0x55:
    break;
  default:
    if ((iVar4 == 0) || (*(int *)(iVar4 + 0x60) != 4)) break;
    uVar6 = (*DAT_101b2718)(1,2,0x43480000,0xffffffce,0x32);
    (**(code **)(iVar3 + 0xa8))(param_2 + 0x14,param_2 + 0x20,5,uVar6);
    iVar3 = FUN_100b44cb(0xac);
    local_8 = 0;
    goto LAB_1004ef35;
  case 0x46:
    if (param_5 == 5) break;
  case 0x4a:
  case 0x4b:
    break;
  case 0x47:
    break;
  case 0x4d:
    if ((iVar4 == 0) || (*(int *)(iVar4 + 0x60) != 4)) break;
    iVar3 = FUN_100b44cb(0xac);
    local_8 = 1;
    goto LAB_1004ec5a;
  case 0x53:
    break;
  case 0x54:
    if ((iVar4 == 0) || (*(int *)(iVar4 + 0x60) != 4)) break;
    uVar6 = (*DAT_101b2718)(1,2,0x43480000,0xffffffce,0x32);
    (**(code **)(iVar3 + 0xa8))(param_2 + 0x14,param_2 + 0x20,5,uVar6);
    iVar3 = FUN_100b44cb(0xac);
    local_8 = 3;
LAB_1004ef35:
    if (iVar3 == 0) {
LAB_1004efd2:
      uVar6 = 0;
    }
    else {
      uVar6 = FUN_10093e20(*(undefined4 *)(param_2 + 0x14),*(undefined4 *)(param_2 + 0x18),
                           *(undefined4 *)(param_2 + 0x1c),*(undefined4 *)(param_2 + 0x20),
                           *(undefined4 *)(param_2 + 0x24),*(undefined4 *)(param_2 + 0x28),
                           0x3f4ccccd,0x3dcccccd,local_98,local_a4,0x41200000,0x41a00000,local_a0,
                           0x3f800000,0x3f800000,0x3f800000);
    }
LAB_1004efd4:
    local_8 = 0xffffffff;
    FUN_10094000(uVar6);
    break;
  case 0x56:
    if ((iVar4 == 0) || (*(int *)(iVar4 + 0x60) != 4)) break;
    iVar3 = FUN_100b44cb(0xac);
    local_8 = 2;
LAB_1004ec5a:
    if (iVar3 == 0) goto LAB_1004efd2;
    uVar6 = FUN_10093e20(*(undefined4 *)(param_2 + 0x14),*(undefined4 *)(param_2 + 0x18),
                         *(undefined4 *)(param_2 + 0x1c),*(undefined4 *)(param_2 + 0x20),
                         *(undefined4 *)(param_2 + 0x24),*(undefined4 *)(param_2 + 0x28),0x3f4ccccd,
                         0x3dcccccd,local_98,local_a4,0x41200000,0x41a00000,local_a0,0x3f800000,
                         0x3f800000,0x3f800000);
    goto LAB_1004efd4;
  case 0x57:
    if ((iVar4 == 0) || (*(int *)(iVar4 + 0x60) != 4)) break;
    iVar3 = FUN_100b44cb(0xac);
    local_8 = 4;
    if (iVar3 == 0) goto LAB_1004efd2;
    uVar6 = FUN_10093e20(*(undefined4 *)(param_2 + 0x14),*(undefined4 *)(param_2 + 0x18),
                         *(undefined4 *)(param_2 + 0x1c),*(undefined4 *)(param_2 + 0x20),
                         *(undefined4 *)(param_2 + 0x24),*(undefined4 *)(param_2 + 0x28),0x3f4ccccd,
                         0x3e4ccccd,local_98,local_a4,0x41200000,0x41a00000,local_a0,0x3ecccccd,
                         0x3e8a3d71,0x3e0f5c29);
    goto LAB_1004efd4;
  }
  ExceptionList = local_10;
  __security_check_cookie(local_14 ^ (uint)&stack0xfffffffc);
  return;
}

