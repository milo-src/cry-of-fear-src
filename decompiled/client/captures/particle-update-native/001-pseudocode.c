
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_10094120(float param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  int in_ECX;
  undefined4 *puVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  
  fVar4 = (param_1 - *(float *)(in_ECX + 4)) / *(float *)(in_ECX + 0x9c);
  if (1.0 < fVar4) {
    return 1;
  }
  iVar1 = (*DAT_101b2608)("sprites/stmbal1.spr");
  if (iVar1 == 0) {
    (*DAT_101b26a8)("error: cant load sprite sprites/stmbal1.spr\n");
    return 1;
  }
  FUN_10094020(0);
  iVar2 = (*DAT_101b2700)(iVar1);
  iVar1 = *(int *)(iVar2 + 0x48);
  (**(code **)(DAT_101b2750 + 4))(5);
  (**(code **)(DAT_101b2750 + 0x2c))(iVar2,(int)((float)iVar1 * fVar4));
  (**(code **)(DAT_101b2750 + 0x10))
            (*(undefined4 *)(in_ECX + 0xa0),*(undefined4 *)(in_ECX + 0xa4),
             *(undefined4 *)(in_ECX + 0xa8),*(undefined4 *)(in_ECX + 0x98));
  (**(code **)(DAT_101b2750 + 0x28))(1);
  (**(code **)(DAT_101b2750 + 8))(2);
  iVar1 = 5;
  puVar3 = (undefined4 *)(in_ECX + 0xc);
  do {
    fVar5 = (float)puVar3[6] * fVar4;
    FUN_10094770(puVar3,param_2,puVar3 + 3,puVar3);
    _DAT_10556b6c = *puVar3;
    _DAT_10556b7c = puVar3[1];
    _DAT_10556b8c = puVar3[2];
    (**(code **)(DAT_101b2750 + 0x18))(0,0);
    FUN_100944a0(0,fVar5,fVar5,&DAT_10556b60);
    (**(code **)(DAT_101b2750 + 0x18))(0,0x3f800000);
    fVar6 = -fVar5;
    FUN_100944a0(0,fVar5,fVar6,&DAT_10556b60);
    (**(code **)(DAT_101b2750 + 0x18))(0x3f800000,0x3f800000);
    FUN_100944a0(0,fVar6,fVar6,&DAT_10556b60);
    (**(code **)(DAT_101b2750 + 0x18))(0x3f800000,0);
    FUN_100944a0(0,fVar6,fVar5,&DAT_10556b60);
    puVar3 = puVar3 + 7;
    iVar1 = iVar1 + -1;
  } while (iVar1 != 0);
  (**(code **)(DAT_101b2750 + 0xc))();
  (**(code **)(DAT_101b2750 + 4))(0);
  return 0;
}

