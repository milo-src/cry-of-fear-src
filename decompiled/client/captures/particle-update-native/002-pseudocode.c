
void FUN_10094070(void)

{
  float fVar1;
  float fVar2;
  undefined4 *puVar3;
  int iVar4;
  int *in_ECX;
  undefined4 *puVar5;
  undefined4 *puVar6;
  float10 fVar7;
  
  fVar7 = (float10)(*DAT_101b26e0)();
  puVar6 = (undefined4 *)*in_ECX;
  puVar5 = (undefined4 *)0x0;
  fVar2 = (float)fVar7;
  fVar1 = (float)in_ECX[1];
  FUN_10094020(1);
  if (puVar6 == (undefined4 *)0x0) {
    in_ECX[1] = (int)fVar2;
    return;
  }
  do {
    iVar4 = (**(code **)*puVar6)(fVar2,fVar2 - fVar1);
    puVar3 = (undefined4 *)puVar6[2];
    if (iVar4 != 0) {
      FUN_100b42a4(puVar6,0xc);
      if (puVar5 == (undefined4 *)0x0) {
        *in_ECX = (int)puVar3;
        puVar6 = puVar5;
      }
      else {
        puVar5[2] = puVar3;
        puVar6 = puVar5;
      }
    }
    puVar5 = puVar6;
    puVar6 = puVar3;
  } while (puVar3 != (undefined4 *)0x0);
  in_ECX[1] = (int)fVar2;
  return;
}

