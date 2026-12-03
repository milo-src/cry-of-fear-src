
void FUN_1004e890(int param_1,char *param_2)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  float10 fVar4;
  char *pcVar5;
  
  iVar1 = param_1 + 0x14;
  (**(code **)(DAT_101b2754 + 0x20))(iVar1);
  iVar2 = (*DAT_101b2718)(0,0x7fff);
  if (iVar2 < 0x3fff) {
    switch(iVar2 % 5) {
    case 0:
      pcVar5 = "weapons/ric1.wav";
      break;
    case 1:
      pcVar5 = "weapons/ric2.wav";
      break;
    case 2:
      pcVar5 = "weapons/ric3.wav";
      break;
    case 3:
      pcVar5 = "weapons/ric4.wav";
      break;
    case 4:
      pcVar5 = "weapons/ric5.wav";
      break;
    default:
      goto switchD_1004e8e2_default;
    }
    (**(code **)(DAT_101b2758 + 4))(0xffffffff,iVar1,0,pcVar5,0x3f800000,0x3f4ccccd,0,100);
  }
switchD_1004e8e2_default:
  iVar2 = (**(code **)(DAT_101b2758 + 0x24))(*(undefined4 *)(param_1 + 0x30));
  if ((((param_2 != (char *)0x0) && (*param_2 != '\0')) && (iVar2 != 0)) &&
     ((*(int *)(iVar2 + 0x60) == 4 || (*(int *)(iVar2 + 0x7c) == 0xd)))) {
    fVar4 = (float10)(*DAT_101b2644)("r_decals");
    iVar2 = DAT_101b2754;
    if ((float)fVar4 != 0.0) {
      uVar3 = (**(code **)(DAT_101b2758 + 0x20))(param_1,0,iVar1,0);
      uVar3 = (**(code **)(DAT_101b2754 + 0xd0))(param_2,uVar3);
      uVar3 = (**(code **)(iVar2 + 0xcc))(uVar3);
      (**(code **)(iVar2 + 0xd4))(uVar3);
    }
    FUN_10057d40(param_1,&DAT_10149920,0);
  }
  return;
}

