
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_1008c7e0(void)

{
  char cVar1;
  int iVar2;
  int *in_ECX;
  char *pcVar3;
  float10 fVar4;
  float fVar5;
  undefined8 *puVar6;
  char *pcVar7;
  undefined1 local_50 [20];
  undefined1 *local_3c;
  undefined1 local_38 [12];
  undefined1 local_2c [12];
  undefined1 local_20 [12];
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  
  cVar1 = FUN_10072710();
  if (((((((cVar1 != '\0') && (DAT_105458b0 != 6)) && (DAT_105458b0 != 7)) ||
        (((((byte)DAT_1018d1dc & 1) != 0 && (DAT_105458b0 == 3)) || (2 < DAT_1054506c)))) ||
       (((iVar2 = CL_IsThirdPerson(), iVar2 != 0 && (DAT_105458b0 != 6)) && (DAT_105458b0 != 7))))
      || ((DAT_105458b0 == 10 && (DAT_1054586c == 0)))) ||
     ((((DAT_10542bc0 != 0 || ((DAT_10542bb8 != 0 || (DAT_10542bbc != 0)))) && (DAT_105458b0 != 6))
      && (DAT_105458b0 != 7)))) {
    return 0;
  }
  if (DAT_105458b0 == 0) {
    DAT_10550edc = (*DAT_105457bc)("models/nv_goggles.mdl",1);
  }
  if (DAT_105458b0 == 1) {
    DAT_10550edc = (*DAT_105457bc)("models/items/tv_frame.mdl",1);
  }
  if (DAT_105458b0 == 2) {
    if (DAT_105431dc == 0) {
      pcVar7 = "models/weapons/v_death.mdl";
    }
    else {
      pcVar7 = "models/weapons/v_death_doctor.mdl";
    }
    DAT_10550edc = (*DAT_105457bc)(pcVar7,1);
  }
  if (DAT_105458b0 == 5) {
    DAT_10550edc = (*DAT_105457bc)("models/props/blandat/v_telescope.mdl",1);
  }
  if (DAT_105458b0 == 6) {
    if (DAT_1018a3f0 != 0) {
      DAT_10550edc = (*DAT_105457bc)(DAT_1018a3f0,1);
      _DAT_1055065c = DAT_1018a3f4;
      goto LAB_1008c937;
    }
  }
  else {
LAB_1008c937:
    if (DAT_105458b0 == 7) {
      DAT_10550edc = (*DAT_105457bc)("models/bookmenu.mdl",1);
    }
    if (DAT_105458b0 == 10) {
      if (DAT_105457ac == 0) {
        pcVar7 = "models/weapons/v_gasmask.mdl";
      }
      else {
        pcVar7 = "models/weapons/v_gasmask_simon.mdl";
      }
      DAT_10550edc = (*DAT_105457bc)(pcVar7,1);
    }
    if (DAT_105458b0 == 3) {
      if ((DAT_10545864 == 10) || (DAT_10545864 == 1)) {
        DAT_105458bc = 1;
      }
      pcVar7 = &DAT_10545870;
      do {
        pcVar3 = pcVar7;
        pcVar7 = pcVar3 + 1;
      } while (*pcVar3 != '\0');
      if (pcVar3 + -0x10545870 < (char *)0x2) {
        pcVar7 = "models/null.mdl";
      }
      else {
        pcVar7 = &DAT_10545870;
      }
      DAT_10550edc = (*DAT_105457bc)(pcVar7,1);
    }
  }
  iVar2 = (*DAT_101b26d8)();
  if (DAT_105458b0 == 3) {
    if (iVar2 != 0) goto LAB_1008ccbf;
  }
  else if ((DAT_105458b0 == 6) || (DAT_105458b0 == 7)) {
    fVar4 = (float10)(*DAT_101b26e0)();
    local_8 = (float)(fVar4 * (float10)30.0);
    iVar2 = (int)(fVar4 * (float10)30.0) % 0x168;
    if (DAT_105458b0 == 7) {
      iVar2 = (int)(float)DAT_1055962c;
    }
    if ((DAT_10542bc0 == 0) || (DAT_10542bb3 == '\0')) {
      puVar6 = &DAT_1055962c;
      _DAT_10550608 = (float)DAT_10559638;
      _DAT_10550610 = DAT_10559640;
      _DAT_1055060c = DAT_10559638._4_4_;
    }
    else {
      puVar6 = (undefined8 *)&DAT_1055033c;
      _DAT_10550608 = DAT_10550324;
      _DAT_10550610 = DAT_1055032c;
      _DAT_1055060c = DAT_10550328;
    }
    _DAT_10550e90 = _DAT_10550608;
    _DAT_10550e94 = _DAT_1055060c;
    _DAT_10550e98 = _DAT_10550610;
    (*DAT_101b2668)(puVar6,&local_14,local_2c,local_20);
    if (DAT_105458b0 == 7) {
      _DAT_10550e9c = (float)DAT_1055962c;
      _DAT_10550e90 = local_14 * 70.0 + _DAT_10550608;
      _DAT_10550614 = (float)DAT_1055962c;
      _DAT_10550e94 = local_10 * 70.0 + _DAT_1055060c;
      _DAT_10550618 = DAT_1055962c._4_4_ + 180.0;
      _DAT_10550e98 = local_c * 70.0 + _DAT_10550610;
      _DAT_10550ea4 = DAT_10559634;
      _DAT_1055061c = DAT_10559634;
      _DAT_10550ea0 = _DAT_10550618;
    }
    else {
      fVar5 = (float)DAT_101902fc;
      _DAT_10550ea4 = 0;
      _DAT_1055061c = 0;
      _DAT_10550e90 = local_14 * fVar5 + _DAT_10550608;
      _DAT_10550e94 = local_10 * fVar5 + _DAT_1055060c;
      _DAT_10550614 = (float)DAT_101b27c8;
      _DAT_10550e98 = local_c * fVar5 + _DAT_10550610;
      _DAT_10550618 = (float)iVar2;
      _DAT_10550e9c = _DAT_10550614;
      _DAT_10550ea0 = _DAT_10550618;
    }
    goto LAB_1008ccbf;
  }
  _DAT_10550e98 = DAT_10559640;
  _DAT_10550610 = DAT_10559640;
  _DAT_10550ea4 = DAT_10559634;
  _DAT_1055061c = DAT_10559634;
  _DAT_10550614 = (float)DAT_1055962c * -1.0;
  _DAT_10550e94 = DAT_10559638._4_4_;
  _DAT_1055060c = DAT_10559638._4_4_;
  _DAT_10550e90 = (float)DAT_10559638;
  _DAT_10550608 = (float)DAT_10559638;
  _DAT_10550ea0 = DAT_1055962c._4_4_;
  _DAT_10550618 = DAT_1055962c._4_4_;
  _DAT_10550e9c = _DAT_10550614;
LAB_1008ccbf:
  in_ECX[0xc] = (int)&DAT_10550348;
  if (DAT_105458b0 == 3) {
    pcVar7 = &DAT_10545870;
    do {
      pcVar3 = pcVar7;
      pcVar7 = pcVar3 + 1;
    } while (*pcVar3 != '\0');
    _DAT_1055065c = -(uint)((char *)0x1 < pcVar3 + -0x10545870) & _DAT_105458b4;
  }
  else {
    _DAT_1055065c = 0;
    if (DAT_105458b0 == 6) {
      _DAT_1055065c = DAT_1018a3f4;
    }
  }
  (*DAT_105457d8)(in_ECX + 8,in_ECX + 2,in_ECX + 4);
  (*DAT_105457e0)(in_ECX + 0x1023,in_ECX + 0x101a,in_ECX + 0x101d,in_ECX + 0x1020);
  (*DAT_105457ec)(in_ECX + 0x1018,in_ECX + 0x1019);
  iVar2 = *(int *)(in_ECX[0xc] + 0xb94);
  in_ECX[0xd] = iVar2;
  iVar2 = (*DAT_105457c0)(iVar2);
  in_ECX[0x11] = iVar2;
  (*DAT_1054583c)(iVar2);
  (*DAT_10545840)(in_ECX[0xd]);
  if ((*(float *)(DAT_104cd508 + 0xc) != 0.0) && (*(float *)(DAT_104cd538 + 0xc) != 0.0)) {
    FUN_10068c80();
  }
  (**(code **)(*in_ECX + 0x14))(0);
  if (((DAT_105458b0 == 3) && (DAT_1018d578 != 0)) && (*(int *)(DAT_1018d578 + 0x9c) == 0xf)) {
    *(float *)(in_ECX[0x1028] + 4) = *(float *)(in_ECX[0x1028] + 4) * -1.0;
    *(float *)(in_ECX[0x1028] + 0x14) = *(float *)(in_ECX[0x1028] + 0x14) * -1.0;
    *(float *)(in_ECX[0x1028] + 0x24) = *(float *)(in_ECX[0x1028] + 0x24) * -1.0;
    (**(code **)(DAT_101b2750 + 0x28))(1);
  }
  *(int *)in_ECX[0x1027] = *(int *)in_ECX[0x1027] + 1;
  *(int *)in_ECX[0x1026] = *(int *)in_ECX[0x1026] + 1;
  if (*(int *)(in_ECX[0x11] + 0xcc) != 0) {
    (**(code **)(*in_ECX + 0x18))();
    (**(code **)(*in_ECX + 0x20))();
    DAT_10545860 = in_ECX[0xc];
    if ((*(float *)(DAT_104cd508 + 0xc) != 0.0) && (*(float *)(DAT_104cd538 + 0xc) != 0.0)) {
      FUN_100678d0();
      (**(code **)(*in_ECX + 0x48))();
      return 1;
    }
    local_3c = local_38;
    (*DAT_10545808)(in_ECX[0xc],local_50);
    (*DAT_1054580c)(local_50);
    (*DAT_10545810)(local_50);
    (**(code **)(*in_ECX + 0x48))();
  }
  return 1;
}

