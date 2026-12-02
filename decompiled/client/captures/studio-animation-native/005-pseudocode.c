
void FUN_1008e5a0(int param_1,int param_2)

{
  int iVar1;
  int in_ECX;
  float10 fVar2;
  float fVar3;
  float fVar4;
  
  iVar1 = *(int *)(param_1 + 0x304);
  if (0xe < iVar1) {
    if (iVar1 < 0x11) {
      iVar1 = (*DAT_101b2718)(0,0x31);
      if (iVar1 == 0) {
        iVar1 = (*DAT_101b2718)(0,1);
        if (iVar1 == 1) {
          iVar1 = 2;
        }
        param_2 = param_2 + iVar1 * 0x10;
        fVar2 = (float10)(*DAT_101b2714)(0x3f800000,0x3fbdf3b6,param_2);
        FUN_10094880(param_2,(float)fVar2);
        return;
      }
      iVar1 = (*DAT_101b2718)(0,0x31);
      if (iVar1 == 0) {
        (*DAT_101b2718)(0,1);
        fVar2 = (float10)(*DAT_101b2714)(0xc1200000,0x41200000);
        iVar1 = (*DAT_101b2718)(0,2);
        *(float *)(param_2 + 0xc + iVar1 * 0x10) =
             *(float *)(param_2 + 0xc + iVar1 * 0x10) + (float)fVar2;
      }
    }
    else if (iVar1 == 0x12) {
      fVar3 = (float)((*(double *)(in_ECX + 8) - (double)*(float *)(param_1 + 0x30c)) * 10.0 + 1.0);
      fVar4 = 2.0;
      if (fVar3 <= 2.0) {
        fVar4 = fVar3;
      }
      *(float *)(param_2 + 4) = *(float *)(param_2 + 4) * fVar4;
      *(float *)(param_2 + 0x14) = *(float *)(param_2 + 0x14) * fVar4;
      *(float *)(param_2 + 0x24) = *(float *)(param_2 + 0x24) * fVar4;
      return;
    }
  }
  return;
}

