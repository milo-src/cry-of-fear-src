
float10 FUN_1008e160(int param_1)

{
  int iVar1;
  int iVar2;
  int in_ECX;
  double dVar3;
  undefined8 local_c;
  
  if (*(int *)(in_ECX + 0x18) != 0) {
    dVar3 = (double)*(float *)(*(int *)(in_ECX + 0x30) + 0x30c);
    if (dVar3 <= *(double *)(in_ECX + 8)) {
      dVar3 = (*(double *)(in_ECX + 8) - dVar3) *
              (double)*(float *)(*(int *)(in_ECX + 0x30) + 0x310) *
              (double)*(float *)(param_1 + 0x20);
      goto LAB_1008e1b2;
    }
  }
  dVar3 = 0.0;
LAB_1008e1b2:
  iVar2 = *(int *)(param_1 + 0x38);
  iVar1 = iVar2 + -1;
  if (iVar2 < 2) {
    local_c = 0.0;
  }
  else {
    local_c = (double)((float)iVar1 * *(float *)(*(int *)(in_ECX + 0x30) + 0x2e0)) * 0.00390625;
  }
  local_c = local_c + dVar3;
  if ((*(byte *)(param_1 + 0x24) & 1) == 0) {
    dVar3 = (double)iVar2 - 1.001;
    if (local_c <= (double)iVar2 - 1.001) {
      dVar3 = local_c;
    }
    local_c = 0.0;
    if (0.0 <= dVar3) {
      local_c = dVar3;
    }
  }
  else {
    if (1 < iVar2) {
      local_c = local_c - (double)((int)(local_c / (double)iVar1) * iVar1);
    }
    if (local_c < 0.0) {
      return (float10)(float)((double)iVar1 + local_c);
    }
  }
  return (float10)(float)local_c;
}

