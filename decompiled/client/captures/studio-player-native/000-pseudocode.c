
void FUN_1008dad0(uint param_1,int param_2)

{
  undefined4 uVar1;
  undefined4 uVar2;
  char cVar3;
  int iVar4;
  int iVar5;
  undefined4 uVar6;
  int *in_ECX;
  undefined4 *puVar7;
  undefined4 *puVar8;
  float fVar9;
  float fVar10;
  undefined1 local_bf4 [12];
  undefined1 local_be8 [20];
  undefined1 *local_bd4;
  undefined4 local_bd0;
  undefined4 local_bcc;
  undefined4 local_bc8;
  float local_bc4;
  undefined4 local_bc0 [750];
  uint local_8;
  
  local_8 = DAT_10190600 ^ (uint)&stack0xfffffffc;
  cVar3 = FUN_10072710();
  if ((cVar3 != '\0') || (DAT_10542bc0 != 0)) {
LAB_1008e147:
    __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
    return;
  }
  iVar4 = (*DAT_105457c8)();
  in_ECX[0xc] = iVar4;
  (*DAT_105457d8)(in_ECX + 8,in_ECX + 2,in_ECX + 4);
  (*DAT_105457e0)(in_ECX + 0x1023,in_ECX + 0x101a,in_ECX + 0x101d,in_ECX + 0x1020);
  (*DAT_105457ec)(in_ECX + 0x1018,in_ECX + 0x1019);
  local_bc4 = *(float *)(in_ECX[0xc] + 0xb54);
  *(undefined4 *)(in_ECX[0xc] + 0xb54) = 0;
  *(undefined4 *)(in_ECX[0xc] + 0x2cc) = 0;
  *(undefined4 *)(in_ECX[0xc] + 0x178) = 0;
  *(undefined4 *)(in_ECX[0xc] + 0xb28) = 0;
  iVar4 = *(int *)(param_2 + 4) + -1;
  in_ECX[0xf] = iVar4;
  if (iVar4 < 0) goto LAB_1008e147;
  iVar5 = (*DAT_101b2698)();
  if (iVar5 <= iVar4) goto LAB_1008e147;
  iVar4 = (*DAT_1054582c)(iVar4);
  in_ECX[0xd] = iVar4;
  if (iVar4 == 0) goto LAB_1008e147;
  iVar4 = (*DAT_105457c0)(iVar4);
  in_ECX[0x11] = iVar4;
  (*DAT_1054583c)(iVar4);
  (*DAT_10545840)(in_ECX[0xd]);
  if ((*(float *)(DAT_104cd508 + 0xc) != 0.0) && (*(float *)(DAT_104cd538 + 0xc) != 0.0)) {
    FUN_10068c80();
  }
  if (*(int *)(param_2 + 0xb8) == 0) {
    fVar10 = 0.0;
    if (0.0 <= local_bc4 + 30.0) {
      fVar10 = local_bc4 + 30.0;
    }
    *(undefined1 *)(in_ECX[0xc] + 0x318) = 0x7f;
    fVar9 = 60.0;
    if (fVar10 <= 60.0) {
      fVar9 = fVar10;
    }
    *(undefined1 *)(in_ECX[0xc] + 0x319) = 0x7f;
    *(undefined1 *)(in_ECX[0xc] + 0x31a) = 0x7f;
    *(undefined1 *)(in_ECX[0xc] + 0xb3c) = *(undefined1 *)(in_ECX[0xc] + 0x318);
    *(undefined1 *)(in_ECX[0xc] + 0xb3d) = *(undefined1 *)(in_ECX[0xc] + 0x319);
    *(undefined1 *)(in_ECX[0xc] + 0xb3e) = *(undefined1 *)(in_ECX[0xc] + 0x31a);
    fVar10 = 1.0;
    if (fVar9 / 60.0 <= 1.0) {
      fVar10 = fVar9 / 60.0;
    }
    if (fVar10 < -1.0) {
      fVar10 = 1.0;
    }
    fVar9 = 255.0 - fVar10 * 255.0;
    fVar10 = 255.0;
    if (fVar9 <= 255.0) {
      fVar10 = fVar9;
    }
    fVar9 = 0.0;
    if (0.0 <= fVar10) {
      fVar9 = fVar10;
    }
    *(char *)(in_ECX[0xc] + 0x31b) = (char)(int)fVar9;
    *(undefined1 *)(in_ECX[0xc] + 0xb3f) = *(undefined1 *)(in_ECX[0xc] + 0x31b);
    iVar4 = (*DAT_105457cc)(in_ECX[0xf]);
    in_ECX[0xe] = iVar4;
    *(undefined4 *)(iVar4 + 0x17c) = 0;
    (**(code **)(*in_ECX + 0x14))(0);
  }
  else {
    iVar4 = (*DAT_105457cc)(in_ECX[0xf]);
    in_ECX[0xe] = iVar4;
    iVar4 = in_ECX[0xc];
    local_bc8 = *(undefined4 *)(iVar4 + 0xb54);
    local_bcc = *(undefined4 *)(iVar4 + 0xb58);
    local_bd0 = *(undefined4 *)(iVar4 + 0xb5c);
    (**(code **)(*in_ECX + 0x60))(param_2);
    fVar10 = 0.0;
    if (0.0 <= local_bc4 + 30.0) {
      fVar10 = local_bc4 + 30.0;
    }
    *(undefined4 *)(in_ECX[0xe] + 0x17c) = *(undefined4 *)(param_2 + 0xb8);
    in_ECX[0xe] = 0;
    fVar9 = 60.0;
    if (fVar10 <= 60.0) {
      fVar9 = fVar10;
    }
    fVar10 = 1.0;
    if (fVar9 / 60.0 <= 1.0) {
      fVar10 = fVar9 / 60.0;
    }
    if (fVar10 < -1.0) {
      fVar10 = 1.0;
    }
    fVar9 = 255.0 - fVar10 * 255.0;
    fVar10 = 255.0;
    if (fVar9 <= 255.0) {
      fVar10 = fVar9;
    }
    fVar9 = 0.0;
    if (0.0 <= fVar10) {
      fVar9 = fVar10;
    }
    *(char *)(in_ECX[0xc] + 0x31b) = (char)(int)fVar9;
    *(undefined1 *)(in_ECX[0xc] + 0xb3f) = *(undefined1 *)(in_ECX[0xc] + 0x31b);
    (**(code **)(*in_ECX + 0x14))(0);
    *(undefined4 *)(in_ECX[0xc] + 0xb54) = local_bc8;
    *(undefined4 *)(in_ECX[0xc] + 0xb58) = local_bcc;
    *(undefined4 *)(in_ECX[0xc] + 0xb5c) = local_bd0;
  }
  if ((param_1 & 1) != 0) {
    iVar4 = (*DAT_10545804)();
    if (iVar4 == 0) goto LAB_1008e147;
    *(int *)in_ECX[0x1027] = *(int *)in_ECX[0x1027] + 1;
    *(int *)in_ECX[0x1026] = *(int *)in_ECX[0x1026] + 1;
    if (*(int *)(in_ECX[0x11] + 0xcc) == 0) goto LAB_1008e12f;
  }
  iVar4 = (*DAT_105457cc)(in_ECX[0xf]);
  in_ECX[0xe] = iVar4;
  (**(code **)(*in_ECX + 0x18))();
  (**(code **)(*in_ECX + 0x20))();
  *(int *)(in_ECX[0xe] + 0x178) = in_ECX[8];
  in_ECX[0xe] = 0;
  if ((param_1 & 2) != 0) {
    (**(code **)(*in_ECX + 0x1c))();
    (*DAT_10545830)();
    if (0 < *(int *)in_ECX[0xc]) {
      iVar5 = (*DAT_101b26dc)(*(int *)in_ECX[0xc]);
      iVar4 = in_ECX[0xc];
      uVar6 = *(undefined4 *)(iVar4 + 0xb64);
      uVar1 = *(undefined4 *)(iVar4 + 0xb68);
      uVar2 = *(undefined4 *)(iVar4 + 0xb6c);
      *(undefined4 *)(iVar5 + 0xb60) = *(undefined4 *)(iVar4 + 0xb60);
      *(undefined4 *)(iVar5 + 0xb64) = uVar6;
      *(undefined4 *)(iVar5 + 0xb68) = uVar1;
      *(undefined4 *)(iVar5 + 0xb6c) = uVar2;
      uVar6 = *(undefined4 *)(iVar4 + 0xb74);
      uVar1 = *(undefined4 *)(iVar4 + 0xb78);
      uVar2 = *(undefined4 *)(iVar4 + 0xb7c);
      *(undefined4 *)(iVar5 + 0xb70) = *(undefined4 *)(iVar4 + 0xb70);
      *(undefined4 *)(iVar5 + 0xb74) = uVar6;
      *(undefined4 *)(iVar5 + 0xb78) = uVar1;
      *(undefined4 *)(iVar5 + 0xb7c) = uVar2;
      uVar6 = *(undefined4 *)(iVar4 + 0xb84);
      uVar1 = *(undefined4 *)(iVar4 + 0xb88);
      uVar2 = *(undefined4 *)(iVar4 + 0xb8c);
      *(undefined4 *)(iVar5 + 0xb80) = *(undefined4 *)(iVar4 + 0xb80);
      *(undefined4 *)(iVar5 + 0xb84) = uVar6;
      *(undefined4 *)(iVar5 + 0xb88) = uVar1;
      *(undefined4 *)(iVar5 + 0xb8c) = uVar2;
    }
  }
  if ((param_1 & 1) != 0) {
    if ((*(float *)(DAT_104cd508 + 0xc) == 0.0) || (*(float *)(DAT_104cd538 + 0xc) == 0.0)) {
      local_bd4 = local_bf4;
      (*DAT_10545808)(in_ECX[0xc],local_be8);
      (*DAT_1054580c)(local_be8);
      (*DAT_10545810)(local_be8);
    }
    else {
      FUN_100678d0();
    }
    iVar5 = (*DAT_105457cc)(in_ECX[0xf]);
    in_ECX[0xe] = iVar5;
    iVar4 = *(int *)(iVar5 + 0x170);
    in_ECX[0x14] = iVar4;
    iVar5 = *(int *)(iVar5 + 0x174);
    in_ECX[0x15] = iVar5;
    if (iVar4 < 0) {
      in_ECX[0x14] = 0;
      iVar4 = 0;
    }
    else if (0x168 < iVar4) {
      in_ECX[0x14] = 0x168;
      iVar4 = 0x168;
    }
    if (iVar5 < 0) {
      in_ECX[0x15] = 0;
      iVar5 = 0;
    }
    else if (0x168 < iVar5) {
      in_ECX[0x15] = 0x168;
      iVar5 = 0x168;
    }
    (*DAT_10545828)(iVar4,iVar5);
    (**(code **)(*in_ECX + 0x48))();
    in_ECX[0xe] = 0;
    if (*(int *)(param_2 + 0xb4) != 0) {
      FUN_1008b3f0(in_ECX[0xc]);
      uVar6 = (*DAT_105457c4)(*(undefined4 *)(param_2 + 0xb4));
      iVar4 = (*DAT_105457c0)(uVar6);
      in_ECX[0x11] = iVar4;
      (*DAT_1054583c)(iVar4);
      if ((*(float *)(DAT_104cd508 + 0xc) != 0.0) && (*(float *)(DAT_104cd538 + 0xc) != 0.0)) {
        FUN_10068c80();
      }
      (**(code **)(*in_ECX + 0x24))(uVar6);
      if ((*(float *)(DAT_104cd508 + 0xc) == 0.0) || (*(float *)(DAT_104cd538 + 0xc) == 0.0)) {
        (*DAT_10545810)(local_be8);
      }
      else {
        FUN_100678d0();
      }
      (**(code **)(*in_ECX + 0x48))();
      (**(code **)(*in_ECX + 0x1c))();
      if ((DAT_101ba474 != 0) && (DAT_101ba47c == *(int *)in_ECX[0xc])) {
        DAT_101ba474 = 0;
        FUN_10090130(uVar6,0,0,0x3f800000);
      }
      puVar7 = local_bc0;
      puVar8 = (undefined4 *)in_ECX[0xc];
      for (iVar4 = 0x2ee; iVar4 != 0; iVar4 = iVar4 + -1) {
        *puVar8 = *puVar7;
        puVar7 = puVar7 + 1;
        puVar8 = puVar8 + 1;
      }
    }
  }
  *(float *)(in_ECX[0xc] + 0xb54) = local_bc4;
  *(float *)(in_ECX[0xc] + 0x2cc) = local_bc4;
  *(float *)(in_ECX[0xc] + 0x178) = local_bc4;
  *(float *)(in_ECX[0xc] + 0xb28) = local_bc4;
LAB_1008e12f:
  __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
  return;
}

