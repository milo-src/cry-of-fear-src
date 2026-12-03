
void FUN_100587d0(int *param_1)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  undefined4 *puVar6;
  undefined4 *puVar7;
  int iVar8;
  float *pfVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  float local_62c;
  float local_628;
  float local_624;
  float local_620;
  float local_61c;
  float local_618;
  undefined4 local_614;
  undefined4 local_610;
  undefined4 local_60c;
  undefined1 local_608 [768];
  float local_308;
  undefined4 local_304 [191];
  uint local_8;
  
  local_8 = DAT_10190600 ^ (uint)&stack0xfffffffc;
  if (*(int *)*param_1 == DAT_104cdd44) {
    FUN_10058e40(param_1[4],param_1[5],param_1[6],&local_620,&local_62c);
    iVar8 = 0;
    fVar10 = (float)param_1[2] * local_628;
    fVar15 = (float)param_1[1] * local_62c;
    fVar14 = (float)param_1[1] * local_620;
    iVar2 = *(int *)(param_1[7] + 4);
    fVar13 = (float)param_1[2] * local_61c;
    iVar3 = *(int *)(param_1[7] + 8);
    fVar11 = (float)param_1[3] * local_624;
    fVar12 = (float)param_1[3] * local_618;
    iVar5 = *(int *)(*param_1 + 0x24);
    if (0 < *(int *)(iVar5 + 8)) {
      puVar6 = local_304;
      puVar7 = (undefined4 *)(iVar5 + 0x10);
      do {
        puVar6[-1] = *puVar7;
        iVar8 = iVar8 + 1;
        *puVar6 = puVar7[1];
        puVar6[1] = puVar7[2];
        puVar6 = puVar6 + 3;
        puVar7 = puVar7 + 7;
      } while (iVar8 < *(int *)(iVar5 + 8));
    }
    FUN_10094770(param_1 + 1,(float)-iVar2,&local_62c,&local_614);
    uVar4 = FUN_100579c0(&local_308,*(undefined4 *)(iVar5 + 8),local_62c,local_628,local_624,
                         local_614,local_610,local_60c,local_608);
    piVar1 = param_1 + 1;
    FUN_10094770(piVar1,(float)iVar2,&local_62c,&local_614);
    uVar4 = FUN_100579c0(local_608,uVar4,local_62c * -1.0,local_628 * -1.0,local_624 * -1.0,
                         local_614,local_610,local_60c,&local_308);
    FUN_10094770(piVar1,(float)-iVar3,&local_620,&local_614);
    uVar4 = FUN_100579c0(&local_308,uVar4,local_620,local_61c,local_618,local_614,local_610,
                         local_60c,local_608);
    FUN_10094770(piVar1,(float)iVar3,&local_620,&local_614);
    iVar5 = FUN_100579c0(local_608,uVar4,local_620 * -1.0,local_61c * -1.0,local_618 * -1.0,
                         local_614,local_610,local_60c,&local_308);
    if (iVar5 != 0) {
      FUN_10060e10(0x84c0,*(undefined4 *)param_1[7]);
      (*DAT_101be648)(9);
      if (0 < iVar5) {
        pfVar9 = &local_308;
        do {
          (*DAT_101be770)(0x84c0,(((local_628 * pfVar9[1] + local_62c * *pfVar9 +
                                   local_624 * pfVar9[2]) - (fVar15 + fVar10 + fVar11)) /
                                  (float)iVar2 + 1.0) * 0.5,
                          (((local_61c * pfVar9[1] + local_620 * *pfVar9 + local_618 * pfVar9[2]) -
                           (fVar14 + fVar13 + fVar12)) / (float)iVar3 + 1.0) * 0.5);
          (*DAT_101be74c)(pfVar9);
          pfVar9 = pfVar9 + 3;
          iVar5 = iVar5 + -1;
        } while (iVar5 != 0);
      }
      (*DAT_101be6a0)();
      __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
      return;
    }
  }
  __security_check_cookie(local_8 ^ (uint)&stack0xfffffffc);
  return;
}

