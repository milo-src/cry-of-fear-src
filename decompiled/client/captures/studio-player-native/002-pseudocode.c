
void FUN_1008e780(undefined4 param_1)

{
  undefined4 uVar1;
  int iVar2;
  int *in_ECX;
  int *piVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  float10 fVar7;
  undefined *local_48;
  undefined4 *local_44;
  int local_3c;
  undefined1 local_38 [12];
  undefined4 local_2c;
  undefined4 local_1c;
  undefined4 local_c;
  uint local_8;
  
  local_8 = DAT_10190600 ^ (uint)&stack0xfffffffc;
  iVar6 = in_ECX[0xc];
  iVar5 = in_ECX[0x11];
  if (*(int *)(iVar5 + 0xa4) <= *(int *)(iVar6 + 0x2dc)) {
    *(undefined4 *)(iVar6 + 0x2dc) = 0;
    iVar6 = in_ECX[0xc];
    iVar5 = in_ECX[0x11];
  }
  iVar5 = *(int *)(iVar6 + 0x2dc) * 0xb0 + *(int *)(iVar5 + 0xa8) + iVar5;
  fVar7 = (float10)(**(code **)(*in_ECX + 0x2c))(iVar5);
  uVar1 = (**(code **)(*in_ECX + 0x10))(param_1,iVar5);
  (**(code **)(*in_ECX + 0x44))(&DAT_10555548,&DAT_10555b48,iVar5,uVar1,(float)fVar7);
  iVar6 = in_ECX[0x11];
  iVar5 = 0;
  if (0 < *(int *)(iVar6 + 0x8c)) {
    local_48 = &DAT_10555b48;
    local_3c = 0;
    piVar3 = (int *)(*(int *)(iVar6 + 0x90) + 0x20 + iVar6);
    local_44 = &DAT_1055554c;
    do {
      iVar6 = in_ECX[0x17];
      iVar4 = 0;
      if (iVar6 < 1) {
LAB_1008e8b9:
        if (iVar6 <= iVar4) goto LAB_1008e8c1;
      }
      else {
        iVar6 = 0;
        do {
          iVar2 = __stricmp((char *)(piVar3 + -8),(char *)((int)in_ECX + iVar6 + 0x60));
          if (iVar2 == 0) {
            FUN_10091190(in_ECX + iVar4 * 0xc + 0x418,in_ECX[0x102a] + local_3c);
            FUN_10091190(in_ECX + iVar4 * 0xc + 0xa18,in_ECX[0x102b] + local_3c);
            iVar6 = in_ECX[0x17];
            goto LAB_1008e8b9;
          }
          iVar4 = iVar4 + 1;
          iVar6 = iVar6 + 0x20;
        } while (iVar4 < in_ECX[0x17]);
LAB_1008e8c1:
        FUN_100911c0(local_48,local_38);
        local_2c = local_44[-1];
        local_1c = *local_44;
        local_c = local_44[1];
        if (*piVar3 == -1) {
          iVar6 = (*DAT_10545850)();
          if (iVar6 == 0) {
            FUN_10090f10(in_ECX[0x1029],local_38,in_ECX[0x102a] + local_3c);
            FUN_10090f10(in_ECX[0x1028],local_38,in_ECX[0x102b] + local_3c);
          }
          else {
            FUN_10090f10(in_ECX[0x1028],local_38,in_ECX[0x102a] + local_3c);
            FUN_10091190(in_ECX[0x102a] + local_3c,in_ECX[0x102b] + local_3c);
          }
          (**(code **)(*in_ECX + 0x30))(in_ECX[0xc],in_ECX[0x102a] + local_3c);
        }
        else {
          FUN_10090f10(*piVar3 * 0x30 + in_ECX[0x102a],local_38,local_3c + in_ECX[0x102a]);
          FUN_10090f10(*piVar3 * 0x30 + in_ECX[0x102b],local_38,local_3c + in_ECX[0x102b]);
        }
      }
      local_44 = local_44 + 3;
      iVar5 = iVar5 + 1;
      local_48 = local_48 + 0x10;
      local_3c = local_3c + 0x30;
      piVar3 = piVar3 + 0x1c;
    } while (iVar5 < *(int *)(in_ECX[0x11] + 0x8c));
  }
  __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
  return;
}

