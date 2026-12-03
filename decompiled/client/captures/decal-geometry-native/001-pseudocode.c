
void FUN_100579c0(int param_1,int param_2,float param_3,float param_4,float param_5,float param_6,
                 float param_7,float param_8,undefined4 *param_9)

{
  int iVar1;
  int iVar2;
  undefined4 *puVar3;
  float *pfVar4;
  int iVar5;
  int iVar6;
  float fVar7;
  undefined4 local_120;
  undefined4 local_11c;
  undefined4 local_118;
  int local_114;
  undefined4 *local_110;
  undefined4 *local_10c;
  float afStack_108 [64];
  uint local_8;
  
  local_8 = DAT_10190600 ^ (uint)&stack0xfffffffc;
  iVar2 = -1;
  iVar1 = 0;
  local_10c = param_9;
  if (0 < param_2) {
    pfVar4 = (float *)(param_1 + 8);
    do {
      fVar7 = (pfVar4[-1] - param_7) * param_4 + (pfVar4[-2] - param_6) * param_3 +
              (*pfVar4 - param_8) * param_5;
      afStack_108[iVar1] = fVar7;
      if (0.0 < fVar7) {
        iVar2 = iVar1;
      }
      iVar1 = iVar1 + 1;
      pfVar4 = pfVar4 + 3;
    } while (iVar1 < param_2);
    local_114 = iVar2;
    if (iVar2 != -1) {
      iVar5 = 1;
      *param_9 = *(undefined4 *)(param_1 + iVar2 * 0xc);
      param_9[1] = *(undefined4 *)(param_1 + 4 + iVar2 * 0xc);
      param_9[2] = *(undefined4 *)(param_1 + 8 + iVar2 * 0xc);
      iVar1 = 0;
      if (iVar2 + 1 != param_2) {
        iVar1 = iVar2 + 1;
      }
      if (iVar1 != iVar2) {
        local_110 = param_9 + 5;
        do {
          if (afStack_108[iVar1] <= 0.0) break;
          iVar5 = iVar5 + 1;
          local_110[-2] = *(undefined4 *)(param_1 + iVar1 * 0xc);
          local_110[-1] = *(undefined4 *)(param_1 + 4 + iVar1 * 0xc);
          *local_110 = *(undefined4 *)(param_1 + 8 + iVar1 * 0xc);
          local_110 = local_110 + 3;
          iVar6 = iVar1 + 1;
          iVar1 = 0;
          if (iVar6 != param_2) {
            iVar1 = iVar6;
          }
        } while (iVar1 != iVar2);
        if (iVar1 != iVar2) {
          local_110 = (undefined4 *)(param_1 + iVar1 * 0xc);
          if (0.0 < afStack_108[iVar1] || afStack_108[iVar1] == 0.0) {
            param_9[iVar5 * 3] = *local_110;
            param_9[iVar5 * 3 + 1] = local_110[1];
            param_9[iVar5 * 3 + 2] = local_110[2];
          }
          else {
            iVar2 = iVar1;
            if (iVar1 < 1) {
              iVar2 = param_2;
            }
            FUN_10058d20(param_1 + (iVar2 * 3 + -3) * 4,local_110,&param_3,&param_6,&local_120);
            local_10c[iVar5 * 3] = local_120;
            local_10c[iVar5 * 3 + 1] = local_11c;
            local_10c[iVar5 * 3 + 2] = local_118;
          }
          iVar6 = iVar5 + 1;
          iVar2 = 0;
          if (iVar1 + 1 != param_2) {
            iVar2 = iVar1 + 1;
          }
          if (afStack_108[iVar2] <= 0.0 && afStack_108[iVar2] != 0.0) {
            do {
              iVar1 = iVar2 + 1;
              iVar2 = 0;
              if (iVar1 != param_2) {
                iVar2 = iVar1;
              }
            } while (afStack_108[iVar2] <= 0.0 && afStack_108[iVar2] != 0.0);
          }
          iVar1 = iVar2;
          if (iVar2 < 1) {
            iVar1 = param_2;
          }
          if ((0.0 < afStack_108[iVar2]) &&
             (afStack_108[iVar1 + -1] <= 0.0 && afStack_108[iVar1 + -1] != 0.0)) {
            FUN_10058d20(param_1 + (iVar1 + -1) * 0xc,param_1 + iVar2 * 0xc,&param_3,&param_6,
                         &local_120);
            local_10c[iVar6 * 3] = local_120;
            local_10c[iVar6 * 3 + 1] = local_11c;
            local_10c[iVar6 * 3 + 2] = local_118;
            iVar6 = iVar5 + 2;
          }
          if (iVar2 != local_114) {
            puVar3 = local_10c + iVar6 * 3 + 2;
            do {
              puVar3[-2] = *(undefined4 *)(param_1 + iVar2 * 0xc);
              puVar3[-1] = *(undefined4 *)(param_1 + 4 + iVar2 * 0xc);
              *puVar3 = *(undefined4 *)(param_1 + 8 + iVar2 * 0xc);
              iVar1 = iVar2 + 1;
              iVar2 = 0;
              if (iVar1 != param_2) {
                iVar2 = iVar1;
              }
              puVar3 = puVar3 + 3;
            } while (iVar2 != local_114);
          }
        }
      }
      __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
      return;
    }
  }
  __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
  return;
}

