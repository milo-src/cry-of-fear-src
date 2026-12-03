
undefined4 * FUN_1008b3f0(undefined4 *param_1)

{
  undefined4 uVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined4 *in_ECX;
  undefined4 *puVar4;
  undefined4 *puVar5;
  undefined4 *puVar6;
  int iVar7;
  
  *in_ECX = *param_1;
  in_ECX[1] = param_1[1];
  FUN_1008b6a0(param_1 + 2);
  FUN_1008b6a0(param_1 + 0x57);
  FUN_1008b6a0(param_1 + 0xac);
  in_ECX[0x101] = param_1[0x101];
  iVar7 = 0x40;
  puVar6 = param_1 + 0x102;
  puVar4 = in_ECX + 0x105;
  puVar5 = param_1 + 0x107;
  do {
    uVar1 = *puVar6;
    puVar6 = puVar6 + 7;
    puVar4[-3] = uVar1;
    puVar4[-2] = puVar5[-4];
    puVar4[-1] = puVar5[-3];
    *puVar4 = *(undefined4 *)((int)param_1 + (-0x1c - (int)in_ECX) + (int)(puVar4 + 7));
    puVar4[1] = puVar5[-1];
    puVar4[2] = *puVar5;
    puVar4[3] = puVar5[1];
    iVar7 = iVar7 + -1;
    puVar4 = puVar4 + 7;
    puVar5 = puVar5 + 7;
  } while (iVar7 != 0);
  in_ECX[0x2c2] = param_1[0x2c2];
  in_ECX[0x2c3] = param_1[0x2c3];
  in_ECX[0x2c4] = param_1[0x2c4];
  in_ECX[0x2c5] = param_1[0x2c5];
  *(undefined2 *)(in_ECX + 0x2c6) = *(undefined2 *)(param_1 + 0x2c6);
  in_ECX[0x2c7] = param_1[0x2c7];
  in_ECX[0x2c8] = param_1[0x2c8];
  in_ECX[0x2c9] = param_1[0x2c9];
  in_ECX[0x2ca] = param_1[0x2ca];
  in_ECX[0x2cb] = param_1[0x2cb];
  in_ECX[0x2cc] = param_1[0x2cc];
  in_ECX[0x2cd] = param_1[0x2cd];
  in_ECX[0x2ce] = param_1[0x2ce];
  in_ECX[0x2cf] = param_1[0x2cf];
  *(undefined2 *)(in_ECX + 0x2d0) = *(undefined2 *)(param_1 + 0x2d0);
  in_ECX[0x2d1] = param_1[0x2d1];
  in_ECX[0x2d2] = param_1[0x2d2];
  in_ECX[0x2d3] = param_1[0x2d3];
  in_ECX[0x2d4] = param_1[0x2d4];
  in_ECX[0x2d5] = param_1[0x2d5];
  in_ECX[0x2d6] = param_1[0x2d6];
  in_ECX[0x2d7] = param_1[0x2d7];
  in_ECX[0x2d8] = param_1[0x2d8];
  in_ECX[0x2d9] = param_1[0x2d9];
  in_ECX[0x2da] = param_1[0x2da];
  in_ECX[0x2db] = param_1[0x2db];
  in_ECX[0x2dc] = param_1[0x2dc];
  in_ECX[0x2dd] = param_1[0x2dd];
  in_ECX[0x2de] = param_1[0x2de];
  in_ECX[0x2df] = param_1[0x2df];
  in_ECX[0x2e0] = param_1[0x2e0];
  in_ECX[0x2e1] = param_1[0x2e1];
  in_ECX[0x2e2] = param_1[0x2e2];
  in_ECX[0x2e3] = param_1[0x2e3];
  in_ECX[0x2e4] = param_1[0x2e4];
  in_ECX[0x2e5] = param_1[0x2e5];
  in_ECX[0x2e6] = param_1[0x2e6];
  in_ECX[0x2e7] = param_1[0x2e7];
  in_ECX[0x2e8] = param_1[0x2e8];
  in_ECX[0x2e9] = param_1[0x2e9];
  uVar1 = param_1[0x2eb];
  uVar2 = param_1[0x2ec];
  uVar3 = param_1[0x2ed];
  in_ECX[0x2ea] = param_1[0x2ea];
  in_ECX[0x2eb] = uVar1;
  in_ECX[0x2ec] = uVar2;
  in_ECX[0x2ed] = uVar3;
  return in_ECX;
}

