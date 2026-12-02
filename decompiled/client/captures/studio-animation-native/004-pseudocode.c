
void FUN_1008ffb0(undefined4 *param_1,int param_2,int param_3,float *param_4,float param_5)

{
  float *pfVar1;
  int iVar2;
  float fVar3;
  int in_ECX;
  float *pfVar4;
  undefined4 *puVar5;
  int local_28;
  int local_24;
  float local_20;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  uint local_8;
  
  local_8 = DAT_10190600 ^ (uint)&stack0xfffffffc;
  local_20 = 0.0;
  if ((0.0 <= param_5) && (local_20 = 1.0, param_5 <= 1.0)) {
    local_20 = param_5;
  }
  local_24 = 0;
  fVar3 = 1.0 - local_20;
  if (0 < *(int *)(*(int *)(in_ECX + 0x44) + 0x8c)) {
    pfVar4 = (float *)(param_2 + 4);
    local_28 = 0;
    param_2 = (int)param_4 - param_2;
    puVar5 = param_1;
    do {
      FUN_100913f0(puVar5,(param_3 - (int)param_1) + (int)puVar5,local_20,&local_18);
      *puVar5 = local_18;
      puVar5[1] = local_14;
      puVar5 = puVar5 + 4;
      *(undefined4 *)(local_28 + 8 + (int)param_1) = local_10;
      *(undefined4 *)(local_28 + 0xc + (int)param_1) = local_c;
      local_28 = local_28 + 0x10;
      local_24 = local_24 + 1;
      pfVar4[-1] = *param_4 * local_20 + fVar3 * pfVar4[-1];
      iVar2 = *(int *)(in_ECX + 0x44);
      *pfVar4 = *(float *)(param_2 + (int)pfVar4) * local_20 + fVar3 * *pfVar4;
      pfVar1 = param_4 + 2;
      param_4 = param_4 + 3;
      pfVar4[1] = *pfVar1 * local_20 + pfVar4[1] * fVar3;
      pfVar4 = pfVar4 + 3;
    } while (local_24 < *(int *)(iVar2 + 0x8c));
  }
  __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
  return;
}

