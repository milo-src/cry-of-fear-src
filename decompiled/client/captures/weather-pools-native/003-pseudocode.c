
void FUN_10085600(float param_1,float param_2,float param_3,float param_4)

{
  int iVar1;
  float *pfVar2;
  float10 fVar3;
  
  fVar3 = (float10)(*DAT_101b2644)("r_weather");
  if (2.0 <= (float)fVar3) {
    if (3999 < DAT_1054504c) {
      (*DAT_101b26a8)("Rain error: FX limit overflow!\n");
      return;
    }
    if (DAT_10190248 != DAT_10190240) {
      iVar1 = DAT_1019023c[DAT_10190248 * 0xd];
      DAT_1019023c[DAT_10190248 * 0xd] = *DAT_1019023c;
      *DAT_1019023c = DAT_10190248;
      pfVar2 = (float *)(DAT_1019023c + *DAT_1019023c * 0xd + 1);
      DAT_10190248 = iVar1;
      if (pfVar2 != (float *)0x0) {
        pfVar2[5] = 1.0;
        fVar3 = (float10)(*DAT_101b26e0)();
        *pfVar2 = (float)fVar3;
        fVar3 = (float10)(*DAT_101b2714)(0x3f333333,0x3f800000);
        pfVar2[6] = 4.2039e-45;
        pfVar2[7] = 0.0;
        pfVar2[1] = (float)fVar3;
        pfVar2[8] = (float)(int)param_4;
        pfVar2[2] = param_1;
        pfVar2[3] = param_2;
        pfVar2[4] = param_3;
        fVar3 = (float10)(*DAT_101b2714)(0xbf800000,0x3f800000);
        pfVar2[4] = (float)(fVar3 + (float10)pfVar2[4]);
        *(undefined8 *)(pfVar2 + 9) = *(undefined8 *)(pfVar2 + 2);
        pfVar2[0xb] = pfVar2[4];
        DAT_1054504c = DAT_1054504c + 1;
        return;
      }
    }
    (*DAT_101b26a8)("Rain error: failed to allocate FX object!\n");
  }
  return;
}

