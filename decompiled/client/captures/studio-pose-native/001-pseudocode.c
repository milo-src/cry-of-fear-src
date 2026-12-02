
void FUN_1008f860(void)

{
  float fVar1;
  byte bVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  float fVar6;
  int iVar7;
  undefined4 uVar8;
  byte *pbVar9;
  uint uVar10;
  byte *pbVar11;
  int *in_ECX;
  char *pcVar12;
  int iVar13;
  byte *pbVar14;
  int iVar15;
  undefined4 *puVar16;
  bool bVar17;
  float10 fVar18;
  float10 fVar19;
  double dVar20;
  undefined *local_40;
  byte *local_3c;
  undefined1 local_38 [12];
  undefined4 local_2c;
  undefined4 local_1c;
  undefined4 local_c;
  uint local_8;
  
  local_8 = DAT_10190600 ^ (uint)&stack0xfffffffc;
  iVar7 = in_ECX[0xc];
  iVar13 = in_ECX[0x11];
  if (*(int *)(iVar13 + 0xa4) <= *(int *)(iVar7 + 0x2dc)) {
    *(undefined4 *)(iVar7 + 0x2dc) = 0;
    iVar7 = in_ECX[0xc];
    iVar13 = in_ECX[0x11];
  }
  iVar13 = *(int *)(iVar7 + 0x2dc) * 0xb0 + *(int *)(iVar13 + 0xa8) + iVar13;
  fVar18 = (float10)(**(code **)(*in_ECX + 0x2c))(iVar13);
  iVar7 = (**(code **)(*in_ECX + 0x10))(in_ECX[0xd],iVar13);
  (**(code **)(*in_ECX + 0x44))(&DAT_10550f48,&DAT_10551548,iVar13,iVar7,(float)fVar18);
  if (1 < *(int *)(iVar13 + 0x78)) {
    iVar7 = iVar7 + *(int *)(in_ECX[0x11] + 0x8c) * 0xc;
    (**(code **)(*in_ECX + 0x44))(&DAT_10551d48,&DAT_10552348,iVar13,iVar7,(float)fVar18);
    fVar19 = (float10)(**(code **)(*in_ECX + 0x28))();
    fVar1 = (float)fVar19;
    fVar6 = 1.0 - fVar1;
    (**(code **)(*in_ECX + 0x34))
              (&DAT_10551548,&DAT_10550f48,&DAT_10552348,&DAT_10551d48,
               ((float)*(byte *)(in_ECX[0xc] + 0x31c) * fVar1 +
               (float)*(byte *)(in_ECX[0xc] + 0xb40) * fVar6) / 255.0);
    if (*(int *)(iVar13 + 0x78) == 4) {
      iVar7 = iVar7 + *(int *)(in_ECX[0x11] + 0x8c) * 0xc;
      (**(code **)(*in_ECX + 0x44))(&DAT_10552b48,&DAT_10553148,iVar13,iVar7,(float)fVar18);
      (**(code **)(*in_ECX + 0x44))
                (&DAT_10553948,&DAT_10553f48,iVar13,iVar7 + *(int *)(in_ECX[0x11] + 0x8c) * 0xc,
                 (float)fVar18);
      (**(code **)(*in_ECX + 0x34))
                (&DAT_10553148,&DAT_10552b48,&DAT_10553f48,&DAT_10553948,
                 ((float)*(byte *)(in_ECX[0xc] + 0x31c) * fVar1 +
                 (float)*(byte *)(in_ECX[0xc] + 0xb40) * fVar6) / 255.0);
      (**(code **)(*in_ECX + 0x34))
                (&DAT_10551548,&DAT_10550f48,&DAT_10553148,&DAT_10552b48,
                 ((float)*(byte *)(in_ECX[0xc] + 0x31d) * fVar1 +
                 (float)*(byte *)(in_ECX[0xc] + 0xb41) * fVar6) / 255.0);
    }
  }
  if (in_ECX[6] != 0) {
    fVar1 = *(float *)(in_ECX[0xc] + 0xb14);
    if ((fVar1 != 0.0) &&
       (dVar20 = (double)fVar1 + 0.2,
       *(double *)(in_ECX + 2) <= dVar20 && dVar20 != *(double *)(in_ECX + 2))) {
      iVar7 = in_ECX[0x11];
      iVar13 = *(int *)(in_ECX[0xc] + 0xb34);
      if (iVar13 < *(int *)(iVar7 + 0xa4)) {
        iVar7 = *(int *)(iVar7 + 0xa8) + iVar13 * 0xb0 + iVar7;
        iVar13 = (**(code **)(*in_ECX + 0x10))(in_ECX[0xd],iVar7);
        (**(code **)(*in_ECX + 0x44))
                  (&DAT_10554748,&DAT_10554d48,iVar7,iVar13,*(undefined4 *)(in_ECX[0xc] + 0xb38));
        if (1 < *(int *)(iVar7 + 0x78)) {
          iVar13 = iVar13 + *(int *)(in_ECX[0x11] + 0x8c) * 0xc;
          (**(code **)(*in_ECX + 0x44))
                    (&DAT_10551d48,&DAT_10552348,iVar7,iVar13,*(undefined4 *)(in_ECX[0xc] + 0xb38));
          (**(code **)(*in_ECX + 0x34))
                    (&DAT_10554d48,&DAT_10554748,&DAT_10552348,&DAT_10551d48,
                     (float)*(byte *)(in_ECX[0xc] + 0xb18) / 255.0);
          if (*(int *)(iVar7 + 0x78) == 4) {
            iVar13 = iVar13 + *(int *)(in_ECX[0x11] + 0x8c) * 0xc;
            (**(code **)(*in_ECX + 0x44))
                      (&DAT_10552b48,&DAT_10553148,iVar7,iVar13,*(undefined4 *)(in_ECX[0xc] + 0xb38)
                      );
            (**(code **)(*in_ECX + 0x44))
                      (&DAT_10553948,&DAT_10553f48,iVar7,
                       iVar13 + *(int *)(in_ECX[0x11] + 0x8c) * 0xc,
                       *(undefined4 *)(in_ECX[0xc] + 0xb38));
            (**(code **)(*in_ECX + 0x34))
                      (&DAT_10553148,&DAT_10552b48,&DAT_10553f48,&DAT_10553948,
                       (float)*(byte *)(in_ECX[0xc] + 0xb18) / 255.0);
            (**(code **)(*in_ECX + 0x34))
                      (&DAT_10554d48,&DAT_10554748,&DAT_10553148,&DAT_10552b48,
                       (float)*(byte *)(in_ECX[0xc] + 0xb19) / 255.0);
          }
        }
        (**(code **)(*in_ECX + 0x34))
                  (&DAT_10551548,&DAT_10550f48,&DAT_10554d48,&DAT_10554748,
                   (float)(1.0 - (*(double *)(in_ECX + 2) - (double)*(float *)(in_ECX[0xc] + 0xb14))
                                 / 0.2));
        goto LAB_1008fd2d;
      }
    }
  }
  *(float *)(in_ECX[0xc] + 0xb38) = (float)fVar18;
LAB_1008fd2d:
  iVar7 = in_ECX[0x11];
  iVar13 = in_ECX[0xe];
  pbVar14 = (byte *)(*(int *)(iVar7 + 0x90) + iVar7);
  if ((iVar13 != 0) && (*(int *)(iVar13 + 0x17c) != 0)) {
    if (*(int *)(iVar7 + 0xa4) <= *(int *)(iVar13 + 0x17c)) {
      *(undefined4 *)(iVar13 + 0x17c) = 0;
      iVar13 = in_ECX[0xe];
      iVar7 = in_ECX[0x11];
    }
    iVar7 = *(int *)(iVar13 + 0x17c) * 0xb0 + *(int *)(iVar7 + 0xa8) + iVar7;
    uVar8 = (**(code **)(*in_ECX + 0x10))(in_ECX[0xd],iVar7);
    (**(code **)(*in_ECX + 0x44))
              (&DAT_10551d48,&DAT_10552348,iVar7,uVar8,*(undefined4 *)(in_ECX[0xe] + 0x180));
    iVar7 = in_ECX[0x11];
    local_3c = (byte *)0x0;
    if (0 < *(int *)(iVar7 + 0x8c)) {
      iVar15 = 0;
      iVar13 = 0;
      pbVar11 = pbVar14;
      do {
        pcVar12 = "Bip01 Spine";
        pbVar9 = pbVar11;
        do {
          bVar2 = *pbVar9;
          bVar17 = bVar2 < (byte)*pcVar12;
          if (bVar2 != *pcVar12) {
LAB_1008fdf5:
            uVar10 = -(uint)bVar17 | 1;
            goto LAB_1008fdfa;
          }
          if (bVar2 == 0) break;
          bVar2 = pbVar9[1];
          bVar17 = bVar2 < (byte)pcVar12[1];
          if (bVar2 != pcVar12[1]) goto LAB_1008fdf5;
          pbVar9 = pbVar9 + 2;
          pcVar12 = pcVar12 + 2;
        } while (bVar2 != 0);
        uVar10 = 0;
LAB_1008fdfa:
        if (uVar10 == 0) break;
        *(undefined8 *)((int)&DAT_10550f48 + iVar15) = *(undefined8 *)((int)&DAT_10551d48 + iVar15);
        local_3c = (byte *)((int)local_3c + 1);
        uVar8 = *(undefined4 *)(&DAT_10552348 + iVar13);
        uVar3 = *(undefined4 *)(iVar13 + 0x1055234c);
        uVar4 = *(undefined4 *)(iVar13 + 0x10552350);
        uVar5 = *(undefined4 *)(iVar13 + 0x10552354);
        *(undefined4 *)((int)&DAT_10550f50 + iVar15) = *(undefined4 *)((int)&DAT_10551d50 + iVar15);
        iVar15 = iVar15 + 0xc;
        *(undefined4 *)(&DAT_10551548 + iVar13) = uVar8;
        *(undefined4 *)(iVar13 + 0x1055154c) = uVar3;
        *(undefined4 *)(iVar13 + 0x10551550) = uVar4;
        *(undefined4 *)(iVar13 + 0x10551554) = uVar5;
        iVar7 = in_ECX[0x11];
        pbVar11 = pbVar11 + 0x70;
        iVar13 = iVar13 + 0x10;
      } while ((int)local_3c < *(int *)(iVar7 + 0x8c));
    }
  }
  iVar13 = 0;
  if (0 < *(int *)(iVar7 + 0x8c)) {
    iVar7 = 0;
    local_3c = pbVar14 + 0x20;
    puVar16 = (undefined4 *)((int)&DAT_10550f48 + 4);
    local_40 = &DAT_10551548;
    do {
      FUN_100911c0(local_40,local_38);
      local_2c = puVar16[-1];
      local_1c = *puVar16;
      local_c = puVar16[1];
      if (*(int *)local_3c == -1) {
        iVar15 = (*DAT_10545850)();
        if (iVar15 == 0) {
          FUN_10090f10(in_ECX[0x1029],local_38,in_ECX[0x102a] + iVar7);
          FUN_10090f10(in_ECX[0x1028],local_38,in_ECX[0x102b] + iVar7);
        }
        else {
          FUN_10090f10(in_ECX[0x1028],local_38,in_ECX[0x102a] + iVar7);
          FUN_10091190(in_ECX[0x102a] + iVar7,in_ECX[0x102b] + iVar7);
        }
        (**(code **)(*in_ECX + 0x30))(in_ECX[0xc],in_ECX[0x102a] + iVar7);
      }
      else {
        FUN_10090f10(*(int *)local_3c * 0x30 + in_ECX[0x102a],local_38,iVar7 + in_ECX[0x102a]);
        FUN_10090f10(*(int *)local_3c * 0x30 + in_ECX[0x102b],local_38,iVar7 + in_ECX[0x102b]);
      }
      puVar16 = puVar16 + 3;
      iVar13 = iVar13 + 1;
      iVar7 = iVar7 + 0x30;
      local_3c = local_3c + 0x70;
      local_40 = local_40 + 0x10;
    } while (iVar13 < *(int *)(in_ECX[0x11] + 0x8c));
  }
  __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
  return;
}

