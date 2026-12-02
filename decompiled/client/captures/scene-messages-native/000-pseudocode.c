
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int FUN_10090860(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  undefined4 uVar2;
  int in_ECX;
  int iVar3;
  bool bVar4;
  float10 fVar5;
  char *pcVar6;
  
  DAT_105457ac = 0;
  FUN_10080850(param_3,param_2);
  iVar1 = FUN_100808b0();
  DAT_105458b0 = FUN_100808b0();
  DAT_1018a3f0 = FUN_10080a60();
  DAT_105457ac = FUN_100808b0();
  if ((DAT_105458b0 == 6) && (DAT_1018a3f0 != 0)) {
    uVar2 = (*DAT_105457bc)(DAT_1018a3f0,1);
    in_ECX = (*DAT_105457c0)(uVar2);
    _DAT_1055065c = DAT_1018a3f4;
  }
  if (iVar1 == 0) {
    if (DAT_105458b0 != 7) {
      DAT_1054586c = 3;
      fVar5 = (float10)(*DAT_101b26e0)();
      _DAT_10550654 = (float)fVar5;
      DAT_10550624 = 2;
    }
    if (DAT_105458b0 == 0) {
      uVar2 = (*DAT_105457bc)("models/nv_goggles.mdl",1);
      in_ECX = (*DAT_105457c0)(uVar2);
    }
    if (DAT_105458b0 == 1) {
      uVar2 = (*DAT_105457bc)("models/items/tv_frame.mdl",1);
      in_ECX = (*DAT_105457c0)(uVar2);
    }
    if (DAT_105458b0 == 2) {
      if (DAT_105431dc == 0) {
        pcVar6 = "models/weapons/v_death.mdl";
      }
      else {
        pcVar6 = "models/weapons/v_death_doctor.mdl";
      }
      uVar2 = (*DAT_105457bc)(pcVar6,1);
      in_ECX = (*DAT_105457c0)(uVar2);
    }
    if (DAT_105458b0 == 5) {
      uVar2 = (*DAT_105457bc)("models/props/blandat/v_telescope.mdl",1);
      in_ECX = (*DAT_105457c0)(uVar2);
    }
    if (DAT_105458b0 == 7) {
      uVar2 = (*DAT_105457bc)("models/bookmenu.mdl",1);
      in_ECX = (*DAT_105457c0)(uVar2);
    }
    if (DAT_105458b0 == 10) {
      if (DAT_105457ac == 0) {
        pcVar6 = "models/weapons/v_gasmask.mdl";
      }
      else {
        pcVar6 = "models/weapons/v_gasmask_simon.mdl";
      }
      uVar2 = (*DAT_105457bc)(pcVar6,1);
      in_ECX = (*DAT_105457c0)(uVar2);
    }
    iVar1 = *(int *)(in_ECX + 0xa8);
    fVar5 = (float10)(*DAT_101b26e0)();
    _DAT_105458b8 =
         (float)(fVar5 + (float10)((float)*(int *)(iVar1 + 0x198 + in_ECX) /
                                  *(float *)(iVar1 + 0x180 + in_ECX)));
  }
  else {
    if (iVar1 + -1 == 0) {
      DAT_1054586c = 2;
      bVar4 = DAT_105458b0 != 7;
      if (bVar4) {
        fVar5 = (float10)(*DAT_101b26e0)();
      }
      else {
        fVar5 = (float10)(*DAT_101b26e0)();
      }
      DAT_10550624 = (uint)bVar4;
      _DAT_10550654 = (float)fVar5;
      if (DAT_105458b0 == 0) {
        uVar2 = (*DAT_105457bc)("models/nv_goggles.mdl",1);
        in_ECX = (*DAT_105457c0)(uVar2);
      }
      if (DAT_105458b0 == 1) {
        uVar2 = (*DAT_105457bc)("models/items/tv_frame.mdl",1);
        in_ECX = (*DAT_105457c0)(uVar2);
      }
      if (DAT_105458b0 == 7) {
        uVar2 = (*DAT_105457bc)("models/bookmenu.mdl",1);
        in_ECX = (*DAT_105457c0)(uVar2);
      }
      if (DAT_105458b0 == 10) {
        if (DAT_105457ac == 0) {
          pcVar6 = "models/weapons/v_gasmask.mdl";
        }
        else {
          pcVar6 = "models/weapons/v_gasmask_simon.mdl";
        }
        uVar2 = (*DAT_105457bc)(pcVar6,1);
        in_ECX = (*DAT_105457c0)(uVar2);
      }
      if (DAT_105458b0 == 2) {
        iVar1 = CL_IsThirdPerson();
        if (iVar1 == 0) {
          (*DAT_101b2660)("weapons/dead_arm.wav",0x3f800000);
        }
        if (DAT_105431dc == 0) {
          pcVar6 = "models/weapons/v_death.mdl";
        }
        else {
          pcVar6 = "models/weapons/v_death_doctor.mdl";
        }
        uVar2 = (*DAT_105457bc)(pcVar6,1);
        in_ECX = (*DAT_105457c0)(uVar2);
      }
      if (DAT_105458b0 == 5) {
        uVar2 = (*DAT_105457bc)("models/props/blandat/v_telescope.mdl",1);
        in_ECX = (*DAT_105457c0)(uVar2);
      }
      iVar1 = *(int *)(in_ECX + 0xa8);
      fVar5 = (float10)(*DAT_101b26e0)();
      _DAT_105458b8 =
           (float)(fVar5 + (float10)((float)*(int *)(iVar1 + 0xe8 + in_ECX) /
                                    *(float *)(iVar1 + 0xd0 + in_ECX)));
      return 1;
    }
    iVar3 = iVar1 + -2;
    if (iVar3 == 0) {
      DAT_1054586c = iVar3;
      if (DAT_105458b0 != 2) {
        fVar5 = (float10)(*DAT_101b26e0)();
        _DAT_10550654 = (float)fVar5;
        DAT_10550624 = 0;
        return 1;
      }
      fVar5 = (float10)(*DAT_101b26e0)();
      DAT_10550624 = 2;
      _DAT_10550654 = (float)fVar5;
      return iVar1 + -1;
    }
  }
  return 1;
}

