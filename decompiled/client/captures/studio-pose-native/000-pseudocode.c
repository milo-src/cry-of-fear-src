
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_1008f210(int param_1)

{
  int iVar1;
  int in_ECX;
  float fVar2;
  float fVar3;
  float fVar4;
  float local_28;
  float local_24;
  float local_20;
  float local_1c;
  float local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  
  fVar4 = 0.0;
  iVar1 = *(int *)(in_ECX + 0x30);
  local_1c = *(float *)(iVar1 + 0x2d4);
  local_8 = *(float *)(iVar1 + 0xb48);
  local_c = *(float *)(iVar1 + 0xb4c);
  local_10 = *(float *)(iVar1 + 0xb50);
  local_18 = *(float *)(iVar1 + 0x2d0);
  local_14 = *(float *)(iVar1 + 0x2cc);
  if (*(int *)(iVar1 + 0x308) == 4) {
    fVar2 = *(float *)(iVar1 + 0x30c);
    if (((double)(fVar2 + 1.0) <= *(double *)(in_ECX + 8)) || (fVar2 == *(float *)(iVar1 + 0xb10)))
    {
      fVar2 = 0.0;
    }
    else {
      fVar2 = (float)((*(double *)(in_ECX + 8) - (double)fVar2) /
                     (double)(fVar2 - *(float *)(iVar1 + 0xb10)));
    }
    if (*(int *)(in_ECX + 0x18) != 0) {
      fVar4 = fVar2 - 1.0;
    }
    fVar2 = 1.0;
    if (fVar4 <= 1.0) {
      fVar2 = fVar4;
    }
    fVar3 = *(float *)(iVar1 + 0xb54) - *(float *)(iVar1 + 0xb28);
    fVar4 = -1.0;
    if (-1.0 <= fVar2) {
      fVar4 = fVar2;
    }
    local_8 = (*(float *)(iVar1 + 0xb48) - *(float *)(iVar1 + 0xb1c)) * fVar4 + local_8;
    local_c = (*(float *)(iVar1 + 0xb4c) - *(float *)(iVar1 + 0xb20)) * fVar4 + local_c;
    local_10 = (*(float *)(iVar1 + 0xb50) - *(float *)(iVar1 + 0xb24)) * fVar4 + local_10;
    if (fVar3 <= 180.0) {
      if (fVar3 < -180.0) {
        fVar3 = fVar3 + 360.0;
      }
    }
    else {
      fVar3 = fVar3 - 360.0;
    }
    fVar2 = *(float *)(iVar1 + 0xb58) - *(float *)(iVar1 + 0xb2c);
    local_28 = fVar3 * fVar4 + local_14;
    if (fVar2 <= 180.0) {
      if (fVar2 < -180.0) {
        fVar2 = fVar2 + 360.0;
      }
    }
    else {
      fVar2 = fVar2 - 360.0;
    }
    local_24 = fVar2 * fVar4 + local_18;
    fVar2 = *(float *)(iVar1 + 0xb5c) - *(float *)(iVar1 + 0xb30);
    if (fVar2 <= 180.0) {
      if (fVar2 < -180.0) {
        fVar2 = fVar2 + 360.0;
      }
      local_20 = fVar2 * fVar4 + local_1c;
    }
    else {
      local_20 = (fVar2 - 360.0) * fVar4 + local_1c;
    }
  }
  else {
    local_28 = local_14;
    local_24 = local_18;
    local_20 = local_1c;
    if (*(int *)(iVar1 + 0x308) != 0) {
      local_24 = *(float *)(iVar1 + 0xb58);
      local_28 = *(float *)(iVar1 + 0xb54);
      local_20 = *(float *)(iVar1 + 0xb5c);
    }
  }
  local_28 = -local_28;
  FUN_10090c30(&local_28,*(undefined4 *)(in_ECX + 0x40a0));
  iVar1 = (*DAT_10545850)();
  if (iVar1 == 0) {
    _DAT_10550f18 = *(undefined4 *)(in_ECX + 0x4074);
    _DAT_10550f1c = *(undefined4 *)(in_ECX + 0x4078);
    _DAT_10550f20 = *(undefined4 *)(in_ECX + 0x407c);
    _DAT_10550f28 = *(undefined4 *)(in_ECX + 0x4068);
    _DAT_10550f2c = *(undefined4 *)(in_ECX + 0x406c);
    _DAT_10550f30 = *(undefined4 *)(in_ECX + 0x4070);
    FUN_10094730(&DAT_10550f28);
    _DAT_10550f38 = *(undefined4 *)(in_ECX + 0x4080);
    _DAT_10550f3c = *(undefined4 *)(in_ECX + 0x4084);
    _DAT_10550f40 = *(undefined4 *)(in_ECX + 0x4088);
    *(float *)(*(int *)(in_ECX + 0x40a0) + 0xc) = local_8 - *(float *)(in_ECX + 0x408c);
    *(float *)(*(int *)(in_ECX + 0x40a0) + 0x1c) = local_c - *(float *)(in_ECX + 0x4090);
    *(float *)(*(int *)(in_ECX + 0x40a0) + 0x2c) = local_10 - *(float *)(in_ECX + 0x4094);
    FUN_10090f10(&DAT_10550f18,*(undefined4 *)(in_ECX + 0x40a0),*(undefined4 *)(in_ECX + 0x40a4));
    if (param_1 != 0) {
      **(float **)(in_ECX + 0x40a4) =
           *(float *)(in_ECX + 0x4060) * 4.656613e-10 * **(float **)(in_ECX + 0x40a4);
      *(float *)(*(int *)(in_ECX + 0x40a4) + 0x10) =
           *(float *)(in_ECX + 0x4064) * 4.656613e-10 * *(float *)(*(int *)(in_ECX + 0x40a4) + 0x10)
      ;
      *(float *)(*(int *)(in_ECX + 0x40a4) + 0x20) =
           *(float *)(*(int *)(in_ECX + 0x40a4) + 0x20) * 4.656613e-10;
      *(float *)(*(int *)(in_ECX + 0x40a4) + 4) =
           *(float *)(in_ECX + 0x4060) * 4.656613e-10 * *(float *)(*(int *)(in_ECX + 0x40a4) + 4);
      *(float *)(*(int *)(in_ECX + 0x40a4) + 0x14) =
           *(float *)(in_ECX + 0x4064) * 4.656613e-10 * *(float *)(*(int *)(in_ECX + 0x40a4) + 0x14)
      ;
      *(float *)(*(int *)(in_ECX + 0x40a4) + 0x24) =
           *(float *)(*(int *)(in_ECX + 0x40a4) + 0x24) * 4.656613e-10;
      *(float *)(*(int *)(in_ECX + 0x40a4) + 8) =
           *(float *)(in_ECX + 0x4060) * 4.656613e-10 * *(float *)(*(int *)(in_ECX + 0x40a4) + 8);
      *(float *)(*(int *)(in_ECX + 0x40a4) + 0x18) =
           *(float *)(in_ECX + 0x4064) * 4.656613e-10 * *(float *)(*(int *)(in_ECX + 0x40a4) + 0x18)
      ;
      *(float *)(*(int *)(in_ECX + 0x40a4) + 0x28) =
           *(float *)(*(int *)(in_ECX + 0x40a4) + 0x28) * 4.656613e-10;
      *(float *)(*(int *)(in_ECX + 0x40a4) + 0xc) =
           *(float *)(in_ECX + 0x4060) * 4.656613e-10 * *(float *)(*(int *)(in_ECX + 0x40a4) + 0xc);
      *(float *)(*(int *)(in_ECX + 0x40a4) + 0x1c) =
           *(float *)(in_ECX + 0x4064) * 4.656613e-10 * *(float *)(*(int *)(in_ECX + 0x40a4) + 0x1c)
      ;
      *(float *)(*(int *)(in_ECX + 0x40a4) + 0x2c) =
           *(float *)(*(int *)(in_ECX + 0x40a4) + 0x2c) * 4.656613e-10;
    }
  }
  *(float *)(*(int *)(in_ECX + 0x40a0) + 0xc) = local_8;
  *(float *)(*(int *)(in_ECX + 0x40a0) + 0x1c) = local_c;
  *(float *)(*(int *)(in_ECX + 0x40a0) + 0x2c) = local_10;
  fVar4 = *(float *)(*(int *)(in_ECX + 0x30) + 0x2f0);
  if (fVar4 != 0.0) {
    **(float **)(in_ECX + 0x40a0) = **(float **)(in_ECX + 0x40a0) * fVar4;
    *(float *)(*(int *)(in_ECX + 0x40a0) + 4) =
         *(float *)(*(int *)(in_ECX + 0x30) + 0x2f0) * *(float *)(*(int *)(in_ECX + 0x40a0) + 4);
    *(float *)(*(int *)(in_ECX + 0x40a0) + 8) =
         *(float *)(*(int *)(in_ECX + 0x30) + 0x2f0) * *(float *)(*(int *)(in_ECX + 0x40a0) + 8);
    *(float *)(*(int *)(in_ECX + 0x40a0) + 0x10) =
         *(float *)(*(int *)(in_ECX + 0x30) + 0x2f0) * *(float *)(*(int *)(in_ECX + 0x40a0) + 0x10);
    *(float *)(*(int *)(in_ECX + 0x40a0) + 0x14) =
         *(float *)(*(int *)(in_ECX + 0x30) + 0x2f0) * *(float *)(*(int *)(in_ECX + 0x40a0) + 0x14);
    *(float *)(*(int *)(in_ECX + 0x40a0) + 0x18) =
         *(float *)(*(int *)(in_ECX + 0x30) + 0x2f0) * *(float *)(*(int *)(in_ECX + 0x40a0) + 0x18);
    *(float *)(*(int *)(in_ECX + 0x40a0) + 0x20) =
         *(float *)(*(int *)(in_ECX + 0x30) + 0x2f0) * *(float *)(*(int *)(in_ECX + 0x40a0) + 0x20);
    *(float *)(*(int *)(in_ECX + 0x40a0) + 0x24) =
         *(float *)(*(int *)(in_ECX + 0x30) + 0x2f0) * *(float *)(*(int *)(in_ECX + 0x40a0) + 0x24);
    *(float *)(*(int *)(in_ECX + 0x40a0) + 0x28) =
         *(float *)(*(int *)(in_ECX + 0x30) + 0x2f0) * *(float *)(*(int *)(in_ECX + 0x40a0) + 0x28);
  }
  return;
}

