
undefined4 * FUN_10093e20(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined4 *in_ECX;
  int iVar1;
  undefined4 *puVar2;
  float10 fVar3;
  undefined4 in_stack_0000001c;
  uint in_stack_00000020;
  undefined4 in_stack_00000024;
  undefined4 in_stack_00000028;
  undefined4 in_stack_0000002c;
  undefined4 in_stack_00000030;
  uint in_stack_00000034;
  undefined4 in_stack_00000038;
  undefined4 in_stack_0000003c;
  undefined4 in_stack_00000040;
  undefined4 local_20;
  undefined4 local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 *local_8;
  
  local_14 = 0;
  local_10 = 0;
  local_c = 0;
  *in_ECX = CSmokePuff::vftable;
  local_20 = 0;
  local_1c = 0;
  local_18 = 0;
  local_8 = in_ECX;
  FUN_100943d0(&stack0x00000010,&local_20,&local_14);
  puVar2 = in_ECX + 6;
  in_ECX[0x26] = in_stack_00000020;
  in_ECX[0x27] = in_stack_0000001c;
  in_ECX[0x28] = in_stack_00000038;
  in_ECX[0x29] = in_stack_0000003c;
  in_ECX[0x2a] = in_stack_00000040;
  iVar1 = 5;
  in_stack_00000020 = in_stack_00000034 ^ 0x80000000;
  do {
    puVar2[-3] = param_1;
    puVar2[-2] = param_2;
    puVar2[-1] = param_3;
    fVar3 = (float10)(*DAT_101b2714)(in_stack_0000002c,in_stack_00000030);
    puVar2[3] = (float)fVar3;
    *puVar2 = 0;
    puVar2[1] = 0;
    puVar2[2] = 0;
    fVar3 = (float10)(*DAT_101b2714)(in_stack_00000024,in_stack_00000028,&stack0x00000010,puVar2);
    FUN_10094770(puVar2,(float)fVar3);
    fVar3 = (float10)(*DAT_101b2714)(in_stack_00000020,in_stack_00000034,&local_14,puVar2);
    FUN_10094770(puVar2,(float)fVar3);
    fVar3 = (float10)(*DAT_101b2714)(in_stack_00000020,in_stack_00000034,&local_20,puVar2);
    FUN_10094770(puVar2,(float)fVar3);
    puVar2 = puVar2 + 7;
    iVar1 = iVar1 + -1;
  } while (iVar1 != 0);
  return local_8;
}

