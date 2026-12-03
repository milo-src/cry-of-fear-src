
void FUN_1008eae0(int param_1)

{
  int iVar1;
  int iVar2;
  undefined1 uVar3;
  int *in_ECX;
  int iVar4;
  float fVar5;
  float fVar6;
  undefined1 local_c [4];
  float local_8;
  
  iVar4 = in_ECX[0xc];
  iVar2 = in_ECX[0x11];
  if (*(int *)(iVar2 + 0xa4) <= *(int *)(iVar4 + 0x2dc)) {
    *(undefined4 *)(iVar4 + 0x2dc) = 0;
    iVar4 = in_ECX[0xc];
    iVar2 = in_ECX[0x11];
  }
  (**(code **)(*in_ECX + 0x58))
            (*(int *)(iVar4 + 0x2dc) * 0xb0 + *(int *)(iVar2 + 0xa8) + iVar2,local_c,iVar4 + 0xb54);
  *(undefined4 *)(in_ECX[0xc] + 0xb28) = *(undefined4 *)(in_ECX[0xc] + 0xb54);
  *(undefined1 *)(in_ECX[0xc] + 0x31c) = local_c[0];
  *(undefined1 *)(in_ECX[0xc] + 0xb40) = *(undefined1 *)(in_ECX[0xc] + 0x31c);
  *(undefined1 *)(in_ECX[0xc] + 0xb18) = *(undefined1 *)(in_ECX[0xc] + 0x31c);
  fVar5 = (float)(*(double *)(in_ECX + 2) - *(double *)(in_ECX + 4));
  local_8 = 0.0;
  if ((0.0 <= fVar5) && (local_8 = 1.0, fVar5 <= 1.0)) {
    local_8 = fVar5;
  }
  (**(code **)(*in_ECX + 0x5c))(param_1);
  fVar5 = *(float *)(in_ECX[0xe] + 0x184);
  fVar6 = *(float *)(in_ECX[0xc] + 0xb58) - fVar5;
  fVar6 = fVar6 - (float)((int)(fVar6 / 360.0) * 0x168);
  if (fVar6 < -180.0) {
    fVar6 = fVar6 + 360.0;
  }
  if (180.0 < fVar6) {
    fVar6 = fVar6 - 360.0;
  }
  if (fVar6 <= 120.0) {
    if (-120.0 <= fVar6) goto LAB_1008ec42;
    fVar5 = fVar5 + 180.0;
    fVar6 = fVar6 + 180.0;
  }
  else {
    fVar5 = fVar5 - 180.0;
    fVar6 = fVar6 - 180.0;
  }
  *(float *)(in_ECX[0xe] + 0x184) = fVar5;
  in_ECX[0x10] = in_ECX[0x10] ^ 0x80000000;
LAB_1008ec42:
  uVar3 = (undefined1)(int)((fVar6 * 0.25 + 30.0) / 0.23529412);
  *(undefined1 *)(in_ECX[0xc] + 0x318) = uVar3;
  *(undefined1 *)(in_ECX[0xc] + 0x319) = uVar3;
  *(undefined1 *)(in_ECX[0xc] + 0x31a) = uVar3;
  *(undefined1 *)(in_ECX[0xc] + 0xb3c) = *(undefined1 *)(in_ECX[0xc] + 0x318);
  *(undefined1 *)(in_ECX[0xc] + 0xb3d) = *(undefined1 *)(in_ECX[0xc] + 0x319);
  *(undefined1 *)(in_ECX[0xc] + 0xb3e) = *(undefined1 *)(in_ECX[0xc] + 0x31a);
  *(undefined4 *)(in_ECX[0xc] + 0xb58) = *(undefined4 *)(in_ECX[0xe] + 0x184);
  iVar4 = in_ECX[0xc];
  if (*(float *)(iVar4 + 0xb58) < 0.0) {
    *(float *)(iVar4 + 0xb58) = *(float *)(iVar4 + 0xb58) + 360.0;
    iVar4 = in_ECX[0xc];
  }
  *(undefined4 *)(iVar4 + 0xb2c) = *(undefined4 *)(iVar4 + 0xb58);
  iVar4 = in_ECX[0x11];
  iVar2 = *(int *)(param_1 + 0xb8);
  if (*(int *)(iVar4 + 0xa4) <= iVar2) {
    *(undefined4 *)(param_1 + 0xb8) = 0;
    iVar2 = 0;
    iVar4 = in_ECX[0x11];
  }
  iVar1 = in_ECX[0xe];
  iVar4 = *(int *)(iVar4 + 0xa8) + iVar2 * 0xb0 + iVar4;
  if (*(float *)(iVar4 + 0x4c) <= 0.0) {
    *(float *)(iVar1 + 0x180) = *(float *)(iVar4 + 0x20) * local_8 + *(float *)(iVar1 + 0x180);
  }
  else {
    *(float *)(iVar1 + 0x180) =
         ((float)in_ECX[0x10] / *(float *)(iVar4 + 0x4c)) * (float)*(int *)(iVar4 + 0x38) +
         *(float *)(iVar1 + 0x180);
  }
  fVar5 = *(float *)(in_ECX[0xe] + 0x180);
  *(float *)(in_ECX[0xe] + 0x180) =
       fVar5 - (float)((int)(fVar5 / (float)*(int *)(iVar4 + 0x38)) * *(int *)(iVar4 + 0x38));
  fVar5 = *(float *)(in_ECX[0xe] + 0x180);
  if (fVar5 < 0.0) {
    *(float *)(in_ECX[0xe] + 0x180) = (float)*(int *)(iVar4 + 0x38) + fVar5;
  }
  return;
}

