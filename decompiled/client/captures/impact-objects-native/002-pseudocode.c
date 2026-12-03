
void FUN_10094000(int param_1)

{
  int *in_ECX;
  float10 fVar1;
  
  *(int *)(param_1 + 8) = *in_ECX;
  *in_ECX = param_1;
  fVar1 = (float10)(*DAT_101b26e0)();
  *(float *)(param_1 + 4) = (float)fVar1;
  return;
}

