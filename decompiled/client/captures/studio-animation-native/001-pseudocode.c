
float10 FUN_1008e530(void)

{
  int in_ECX;
  float fVar1;
  double dVar2;
  float local_8;
  
  local_8 = 1.0;
  if ((*(int *)(in_ECX + 0x18) != 0) &&
     (dVar2 = (double)*(float *)(*(int *)(in_ECX + 0x30) + 0x30c),
     (double)*(float *)(*(int *)(in_ECX + 0x30) + 0xb10) + 0.01 <= dVar2)) {
    fVar1 = (float)((*(double *)(in_ECX + 8) - dVar2) / 0.1);
    local_8 = 2.0;
    if (fVar1 <= 2.0) {
      local_8 = fVar1;
    }
  }
  return (float10)local_8;
}

