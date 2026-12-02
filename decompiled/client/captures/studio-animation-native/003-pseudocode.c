
void FUN_1008c3f0(int param_1,int param_2,int param_3,int param_4,float param_5)

{
  int iVar1;
  int iVar2;
  int *in_ECX;
  int iVar3;
  uint uVar4;
  float10 fVar5;
  float fVar6;
  int local_38;
  int local_34;
  int local_2c;
  undefined1 local_28 [32];
  uint local_8;
  
  local_8 = DAT_10190600 ^ (uint)&stack0xfffffffc;
  local_34 = param_2;
  if (param_5 <= (float)(*(int *)(param_3 + 0x38) + -1)) {
    if (param_5 < -0.01) {
      param_5 = -0.01;
    }
  }
  else {
    param_5 = 0.0;
  }
  iVar2 = (int)param_5;
  fVar5 = (float10)(**(code **)(*in_ECX + 0x28))();
  iVar3 = *(int *)(in_ECX[0x11] + 0x90) + in_ECX[0x11];
  iVar1 = in_ECX[0xc];
  fVar6 = (float)fVar5;
  param_5 = param_5 - (float)iVar2;
  if (*(int *)(iVar1 + 0x304) == 0x33) {
    fVar6 = 1.0;
  }
  (**(code **)(*in_ECX + 0x38))
            (fVar6,local_28,iVar1 + 0x318,iVar1 + 0xb3c,*(undefined1 *)(iVar1 + 0xb08));
  local_2c = 0;
  if (0 < *(int *)(in_ECX[0x11] + 0x8c)) {
    local_38 = param_1;
    do {
      (**(code **)(*in_ECX + 0x3c))(iVar2,param_5,iVar3,param_4,local_28,local_34);
      (**(code **)(*in_ECX + 0x40))(iVar2,param_5,iVar3,param_4,local_28,local_38);
      iVar3 = iVar3 + 0x70;
      local_2c = local_2c + 1;
      local_34 = local_34 + 0x10;
      param_4 = param_4 + 0xc;
      local_38 = local_38 + 0xc;
    } while (local_2c < *(int *)(in_ECX[0x11] + 0x8c));
  }
  uVar4 = *(uint *)(param_3 + 0x44);
  if ((uVar4 & 1) != 0) {
    *(undefined4 *)(param_1 + *(int *)(param_3 + 0x48) * 0xc) = 0;
    uVar4 = *(uint *)(param_3 + 0x44);
  }
  if ((uVar4 & 2) != 0) {
    *(undefined4 *)(param_1 + 4 + *(int *)(param_3 + 0x48) * 0xc) = 0;
    uVar4 = *(uint *)(param_3 + 0x44);
  }
  if ((uVar4 & 4) != 0) {
    *(undefined4 *)(param_1 + 8 + *(int *)(param_3 + 0x48) * 0xc) = 0;
    uVar4 = *(uint *)(param_3 + 0x44);
  }
  fVar6 = ((1.0 - param_5) / (float)*(int *)(param_3 + 0x38)) * 0.0 *
          *(float *)(in_ECX[0xc] + 0x310);
  if ((uVar4 & 0x40) != 0) {
    *(float *)(param_1 + *(int *)(param_3 + 0x48) * 0xc) =
         *(float *)(param_3 + 0x4c) * fVar6 + *(float *)(param_1 + *(int *)(param_3 + 0x48) * 0xc);
    uVar4 = *(uint *)(param_3 + 0x44);
  }
  if ((char)uVar4 < '\0') {
    *(float *)(param_1 + 4 + *(int *)(param_3 + 0x48) * 0xc) =
         *(float *)(param_3 + 0x50) * fVar6 +
         *(float *)(param_1 + 4 + *(int *)(param_3 + 0x48) * 0xc);
    uVar4 = *(uint *)(param_3 + 0x44);
  }
  if ((uVar4 & 0x100) != 0) {
    *(float *)(param_1 + 8 + *(int *)(param_3 + 0x48) * 0xc) =
         *(float *)(param_3 + 0x54) * fVar6 +
         *(float *)(param_1 + 8 + *(int *)(param_3 + 0x48) * 0xc);
  }
  __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
  return;
}

