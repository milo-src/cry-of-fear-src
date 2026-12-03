
void FUN_1008e270(int param_1)

{
  int iVar1;
  int iVar2;
  int in_ECX;
  float10 fVar3;
  float fVar4;
  float fVar5;
  float local_18;
  float local_14;
  float local_10;
  undefined8 local_c;
  
  fVar4 = (float)(*(double *)(in_ECX + 8) - *(double *)(in_ECX + 0x10));
  if (fVar4 < 0.0) goto LAB_1008e49c;
  local_c._4_4_ = 1.0;
  if (fVar4 <= 1.0) {
    local_c._4_4_ = fVar4;
  }
  if ((local_c._4_4_ == 0.0) ||
     (iVar2 = *(int *)(in_ECX + 0x38), *(int *)(iVar2 + 0x178) == *(int *)(in_ECX + 0x20)))
  goto LAB_1008e49c;
  if (*(int *)(in_ECX + 0x1c) == 0) {
    local_18 = *(float *)(param_1 + 0x70);
    local_14 = *(float *)(param_1 + 0x74);
    local_10 = *(float *)(param_1 + 0x78);
    fVar3 = (float10)FUN_10094510(&local_18);
    *(float *)(in_ECX + 0x40) = (float)(fVar3 * (float10)local_c._4_4_);
LAB_1008e3c5:
    if ((local_14 != 0.0) || (local_18 != 0.0)) {
      local_c = (double)local_18;
      fVar3 = (float10)FUN_100f7c30();
      *(float *)(*(int *)(in_ECX + 0x38) + 0x184) =
           (float)(((double)fVar3 * 180.0) / 3.141592653589793);
      iVar2 = *(int *)(in_ECX + 0x38);
      if (180.0 < *(float *)(iVar2 + 0x184)) {
        *(undefined4 *)(iVar2 + 0x184) = 0x43340000;
        iVar2 = *(int *)(in_ECX + 0x38);
      }
      if (-180.0 < *(float *)(iVar2 + 0x184) || *(float *)(iVar2 + 0x184) == -180.0) {
        return;
      }
      *(undefined4 *)(iVar2 + 0x184) = 0xc3340000;
      return;
    }
  }
  else {
    iVar1 = *(int *)(in_ECX + 0x30);
    local_18 = *(float *)(iVar1 + 0xb48) - *(float *)(iVar2 + 0x188);
    local_14 = *(float *)(iVar1 + 0xb4c) - *(float *)(iVar2 + 0x18c);
    local_10 = *(float *)(iVar1 + 0xb50) - *(float *)(iVar2 + 400);
    *(undefined4 *)(iVar2 + 0x188) = *(undefined4 *)(iVar1 + 0xb48);
    *(undefined4 *)(*(int *)(in_ECX + 0x38) + 0x18c) =
         *(undefined4 *)(*(int *)(in_ECX + 0x30) + 0xb4c);
    *(undefined4 *)(*(int *)(in_ECX + 0x38) + 400) =
         *(undefined4 *)(*(int *)(in_ECX + 0x30) + 0xb50);
    fVar3 = (float10)FUN_10094510(&local_18);
    *(float *)(in_ECX + 0x40) = (float)fVar3;
    if ((0.0 < local_c._4_4_) && (5.0 <= (float)fVar3 / local_c._4_4_)) goto LAB_1008e3c5;
    *(undefined4 *)(in_ECX + 0x40) = 0;
  }
  fVar4 = *(float *)(*(int *)(in_ECX + 0x38) + 0x184);
  fVar5 = *(float *)(*(int *)(in_ECX + 0x30) + 0xb58) - fVar4;
  fVar5 = fVar5 - (float)((int)(fVar5 / 360.0) * 0x168);
  if (180.0 < fVar5) {
    fVar5 = fVar5 - 360.0;
  }
  if (fVar5 < -180.0) {
    fVar5 = fVar5 + 360.0;
  }
  if (local_c._4_4_ < 0.25) {
    local_c._4_4_ = local_c._4_4_ * 4.0;
  }
  *(float *)(*(int *)(in_ECX + 0x38) + 0x184) = local_c._4_4_ * fVar5 + fVar4;
  fVar4 = *(float *)(*(int *)(in_ECX + 0x38) + 0x184);
  *(float *)(*(int *)(in_ECX + 0x38) + 0x184) = fVar4 - (float)((int)(fVar4 / 360.0) * 0x168);
LAB_1008e49c:
  *(undefined4 *)(in_ECX + 0x40) = 0;
  return;
}

