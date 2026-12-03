
void FUN_10057da0(float param_1,float param_2,float param_3,float param_4,float param_5,
                 float param_6,char *param_7,int param_8)

{
  char cVar1;
  int iVar2;
  float *pfVar3;
  int iVar4;
  int iVar5;
  undefined4 uVar6;
  int *piVar7;
  undefined4 *puVar8;
  undefined4 *puVar9;
  byte *pbVar10;
  char *pcVar11;
  double dVar12;
  float fVar13;
  float fVar14;
  byte *pbStack_664;
  undefined4 uStack_660;
  undefined4 uStack_65c;
  undefined4 uStack_658;
  int iStack_654;
  float fStack_650;
  float fStack_64c;
  float fStack_648;
  float fStack_644;
  float fStack_640;
  float fStack_63c;
  float fStack_638;
  int iStack_634;
  int iStack_630;
  int iStack_62c;
  float fStack_628;
  float fStack_624;
  float fStack_620;
  float fStack_61c;
  float fStack_618;
  float fStack_614;
  undefined1 auStack_610 [4];
  undefined4 auStack_60c [191];
  undefined1 auStack_310 [772];
  uint local_c;
  
  pcVar11 = param_7;
  local_c = DAT_10190600 ^ (uint)&pbStack_664;
  if (*(float *)(DAT_101bf360 + 0xc) != 0.0) {
    FUN_10059110();
    iVar4 = (*DAT_101b26dc)(0);
    iVar4 = *(int *)(iVar4 + 0xb94);
    iStack_62c = iVar4;
    if (iVar4 == 0) {
      if (DAT_101bf354 < 0x100) {
        iVar4 = DAT_101bf354 * 0x2c - (int)pcVar11;
        do {
          cVar1 = *pcVar11;
          pcVar11 = pcVar11 + 1;
          pcVar11[iVar4 + 0x101c937f] = cVar1;
        } while (cVar1 != '\0');
        *(ulonglong *)(&DAT_101c9374 + DAT_101bf354 * 0xb) = CONCAT44(param_5,param_4);
        (&DAT_101c937c)[DAT_101bf354 * 0xb] = param_6;
        *(ulonglong *)(&DAT_101c9368 + DAT_101bf354 * 0xb) = CONCAT44(param_2,param_1);
        (&DAT_101c9370)[DAT_101bf354 * 0xb] = param_3;
        (&DAT_101c9390)[DAT_101bf354 * 0xb] = param_8;
        DAT_101bf354 = DAT_101bf354 + 1;
        __security_check_cookie(local_c ^ (uint)&pbStack_664);
        return;
      }
      FUN_1007d400("Too many decals in cache!\n");
      __security_check_cookie(local_c ^ (uint)&pbStack_664);
      return;
    }
    iVar5 = FUN_10058cc0(pcVar11);
    if ((iVar5 != 0) && (iVar5 = FUN_10058e10(), iVar5 != 0)) {
      iStack_634 = *(int *)(iVar5 + 8);
      iVar2 = *(int *)(iVar5 + 4);
      iStack_630 = iVar2;
      FUN_10058e40(param_4,param_5,param_6,&fStack_640,&fStack_64c);
      dVar12 = (double)(iStack_634 * iStack_634 + iVar2 * iVar2);
      if (dVar12 < 0.0) {
        __libm_sse2_sqrt_precise();
      }
      else {
        dVar12 = SQRT(dVar12);
      }
      iStack_654 = 0;
      fStack_628 = (float)dVar12;
      fStack_618 = param_2 * fStack_648 + param_1 * fStack_64c + param_3 * fStack_644;
      fStack_614 = param_2 * fStack_63c + param_1 * fStack_640 + param_3 * fStack_638;
      if (0 < *(int *)(iStack_62c + 0x74)) {
        pbVar10 = (byte *)(*(int *)(iVar4 + 0x70) * 0x5c + 8 + *(int *)(iStack_62c + 0xb4));
        do {
          pfVar3 = *(float **)(pbVar10 + -4);
          fVar14 = pfVar3[3];
          fStack_624 = *pfVar3;
          fStack_620 = pfVar3[1];
          fStack_61c = pfVar3[2];
          pbStack_664 = pbVar10;
          fStack_650 = fVar14;
          if ((*pbVar10 & 2) != 0) {
            FUN_10094730(&fStack_624);
            fVar14 = fStack_650 * -1.0;
          }
          if (0.7 <= fStack_620 * param_5 + fStack_624 * param_4 + fStack_61c * param_6) {
            fVar14 = (fStack_620 * param_2 + fStack_624 * param_1 + fStack_61c * param_3) - fVar14;
            if (fVar14 < 0.0) {
              fVar14 = fVar14 * -1.0;
            }
            if (((fVar14 <= fStack_628) && ((*pbVar10 & 0x14) == 0)) &&
               (*(int *)(pbVar10 + 0x4c) != 0)) {
              fStack_650 = *(float *)(pbVar10 + 0x1c);
              iVar4 = 0;
              if (0 < *(int *)((int)fStack_650 + 8)) {
                puVar8 = auStack_60c;
                puVar9 = (undefined4 *)((int)fStack_650 + 0x10);
                do {
                  puVar8[-1] = *puVar9;
                  iVar4 = iVar4 + 1;
                  *puVar8 = puVar9[1];
                  puVar8[1] = puVar9[2];
                  puVar8 = puVar8 + 3;
                  puVar9 = puVar9 + 7;
                  pbVar10 = pbStack_664;
                } while (iVar4 < *(int *)((int)fStack_650 + 8));
              }
              FUN_10094770(&param_1,(float)-iStack_630,&fStack_64c,&uStack_660);
              uVar6 = FUN_100579c0(auStack_610,*(undefined4 *)((int)fStack_650 + 8),fStack_64c,
                                   fStack_648,fStack_644,uStack_660,uStack_65c,uStack_658,
                                   auStack_310);
              FUN_10094770(&param_1,(float)iStack_630,&fStack_64c,&uStack_660);
              uVar6 = FUN_100579c0(auStack_310,uVar6,fStack_64c * -1.0,fStack_648 * -1.0,
                                   fStack_644 * -1.0,uStack_660,uStack_65c,uStack_658,auStack_610);
              FUN_10094770(&param_1,(float)-iStack_634,&fStack_640,&uStack_660);
              uVar6 = FUN_100579c0(auStack_610,uVar6,fStack_640,fStack_63c,fStack_638,uStack_660,
                                   uStack_65c,uStack_658,auStack_310);
              FUN_10094770(&param_1,(float)iStack_634,&fStack_640,&uStack_660);
              iVar4 = FUN_100579c0(auStack_310,uVar6,fStack_640 * -1.0,fStack_63c * -1.0,
                                   fStack_638 * -1.0,uStack_660,uStack_65c,uStack_658,auStack_610);
              if (iVar4 != 0) {
                if (param_8 == 0) {
                  iVar4 = 0;
                  if (0 < DAT_101bf348) {
                    piVar7 = &DAT_101c1384;
                    do {
                      if ((byte *)piVar7[-7] == pbVar10 + -8) {
                        pbVar10 = pbStack_664;
                        if ((*(int *)(*piVar7 + 4) == *(int *)(iVar5 + 4)) &&
                           (*(int *)(*piVar7 + 8) == *(int *)(iVar5 + 8))) {
                          fVar14 = ((float)piVar7[-5] * fStack_63c + (float)piVar7[-6] * fStack_640
                                   + (float)piVar7[-4] * fStack_638) - fStack_614;
                          fVar13 = ((float)piVar7[-5] * fStack_648 + (float)piVar7[-6] * fStack_64c
                                   + (float)piVar7[-4] * fStack_644) - fStack_618;
                          if (fVar13 < 0.0) {
                            fVar13 = fVar13 * -1.0;
                          }
                          if (fVar14 < 0.0) {
                            fVar14 = fVar14 * -1.0;
                          }
                          if ((fVar13 < (float)*(int *)(iVar5 + 4) * *(float *)(iVar5 + 0xc)) &&
                             (fVar14 < (float)*(int *)(iVar5 + 8) * *(float *)(iVar5 + 0xc))) {
                            piVar7 = &DAT_101c1368 + iVar4 * 8;
                            if (piVar7 != (int *)0x0) goto LAB_10058476;
                            break;
                          }
                        }
                      }
                      iVar4 = iVar4 + 1;
                      piVar7 = piVar7 + 8;
                    } while (iVar4 < DAT_101bf348);
                  }
                  piVar7 = (int *)FUN_10057950();
                  pbVar10 = pbStack_664;
                }
                else {
                  piVar7 = (int *)FUN_10057990();
                  if (piVar7 == (int *)0x0) {
                    (*DAT_101b26a8)("Warning: too many static decals on level!\n");
                    break;
                  }
                }
LAB_10058476:
                *piVar7 = (int)(pbVar10 + -8);
                piVar7[1] = (int)param_1;
                piVar7[2] = (int)param_2;
                piVar7[3] = (int)param_3;
                piVar7[4] = (int)param_4;
                piVar7[5] = (int)param_5;
                piVar7[6] = (int)param_6;
                piVar7[7] = iVar5;
              }
            }
          }
          iStack_654 = iStack_654 + 1;
          pbVar10 = pbVar10 + 0x5c;
          pbStack_664 = pbVar10;
        } while (iStack_654 < *(int *)(iStack_62c + 0x74));
      }
    }
  }
  __security_check_cookie(local_c ^ (uint)&pbStack_664);
  return;
}

