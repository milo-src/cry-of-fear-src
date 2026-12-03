
/* WARNING: Type propagation algorithm not settling */

undefined4 FUN_100692d0(undefined4 param_1)

{
  ushort uVar1;
  ushort uVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  int local_c [2];
  
  iVar3 = FUN_10053c70();
  if (iVar3 != 0) {
    local_c[1] = 0;
    iVar3 = (*DAT_101b2744)(param_1,5,local_c + 1);
    if (iVar3 != 0) {
      if ((*(char *)(iVar3 + 2) == '\x02') && (*(char *)(iVar3 + 0x10) == '\x18')) {
        (*DAT_101be6b8)(0xd33,local_c);
        uVar1 = *(ushort *)(iVar3 + 0xc);
        uVar5 = (uint)uVar1;
        if ((int)uVar5 <= local_c[0]) {
          uVar2 = *(ushort *)(iVar3 + 0xe);
          uVar4 = (uint)uVar2;
          if ((((int)uVar4 <= local_c[0]) &&
              ((((uVar5 == 0x10 || (uVar5 == 0x20)) || (uVar5 == 0x40)) ||
               (((uVar1 == 0x80 || (uVar1 == 0x100)) || ((uVar1 == 0x200 || (uVar1 == 0x400))))))))
             && (((((uVar4 == 0x10 || (uVar4 == 0x20)) || (uVar4 == 0x40)) ||
                  (((uVar2 == 0x80 || (uVar2 == 0x100)) || (uVar2 == 0x200)))) || (uVar2 == 0x400)))
             ) {
            return 1;
          }
        }
      }
      (*DAT_101b274c)(iVar3);
      return 0;
    }
  }
  return 0;
}

