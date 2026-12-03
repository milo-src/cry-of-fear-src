
void FUN_10059110(void)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int *piVar4;
  int iVar5;
  char *pcVar6;
  int iVar7;
  int iVar8;
  double dVar9;
  int local_5e0;
  int local_5dc;
  undefined1 local_5d4 [4];
  int local_5d0 [255];
  wchar_t local_1d4 [32];
  wchar_t local_194 [32];
  wchar_t local_154 [32];
  char local_114 [256];
  uint local_14;
  void *local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_8 = 0xffffffff;
  puStack_c = &LAB_10134867;
  local_10 = ExceptionList;
  local_14 = DAT_10190600 ^ (uint)&stack0xfffffffc;
  ExceptionList = &local_10;
  if (((*(float *)(DAT_101bf360 + 0xc) != 0.0) && (iVar2 = FUN_10053c70(local_14), iVar2 != 0)) &&
     (DAT_101cbf68 == 0)) {
    DAT_101cbf68 = 1;
    FUN_1007d4d0("\n>> Loading decals\n");
    iVar2 = (*DAT_101b2744)("gfx/decals/decalinfo.txt",5,0);
    if (iVar2 != 0) {
      local_5dc = 0;
      iVar3 = iVar2;
      do {
        local_5e0 = iVar3;
        iVar8 = 0;
        iVar3 = local_5e0;
        while( true ) {
          iVar3 = (*DAT_101b2748)(iVar3,local_114);
          if (iVar3 == 0) goto LAB_10059405;
          if (local_114[0] == '{') break;
          iVar8 = iVar8 + 1;
        }
        iVar7 = 0;
        piVar4 = local_5d0;
        while( true ) {
          iVar3 = (*DAT_101b2748)(iVar3,local_114);
          if (iVar3 == 0) goto LAB_10059405;
          if (local_114[0] == '}') break;
          if (iVar7 < 0x40) {
            iVar3 = (*DAT_101b2748)(iVar3,local_154);
            if (((iVar3 == 0) || (iVar3 = (*DAT_101b2748)(iVar3,local_194), iVar3 == 0)) ||
               (iVar3 = (*DAT_101b2748)(iVar3,local_1d4), iVar3 == 0)) goto LAB_10059405;
            pcVar6 = local_114;
            do {
              cVar1 = *pcVar6;
              pcVar6 = pcVar6 + 1;
            } while (cVar1 != '\0');
            if ((uint)((int)pcVar6 - (int)(local_114 + 1)) < 0x11) {
              iVar5 = FUN_10058fc0(local_114);
              if (iVar5 != 0) {
                piVar4[-1] = iVar5;
                dVar9 = FID_conflict__atof(local_154);
                *piVar4 = (int)(dVar9 * 0.5);
                dVar9 = FID_conflict__atof(local_194);
                piVar4[1] = (int)(dVar9 * 0.5);
                dVar9 = FID_conflict__atof(local_1d4);
                iVar7 = iVar7 + 1;
                piVar4[2] = (int)(float)((float10)dVar9 * (float10)2.0);
                piVar4 = piVar4 + 4;
              }
            }
            else {
              FUN_1007d400("%s - got too large token when parsing decal info file\n");
            }
          }
          else {
            FUN_1007d400("Too many decals in group (%d max) - skipping %s\n",0x40,local_114);
          }
        }
        if (0 < iVar8) {
          do {
            local_5e0 = (*DAT_101b2748)(local_5e0,local_114);
            if (iVar7 == 0) {
              FUN_1007d400("warning: got empty decal group: %s\n",local_114);
            }
            else {
              iVar5 = FUN_100b44cb(0x1c);
              local_8 = 0;
              if (iVar5 != 0) {
                FUN_10057890(local_114,iVar7,local_5d4);
              }
              local_8 = 0xffffffff;
              local_5dc = local_5dc + 1;
            }
            iVar8 = iVar8 + -1;
          } while (iVar8 != 0);
        }
      } while( true );
    }
    FUN_1007d400("Cannot open file \"gfx/decals/decalinfo.txt\"\n");
  }
LAB_10059425:
  ExceptionList = local_10;
  __security_check_cookie(local_14 ^ (uint)&stack0xfffffffc);
  return;
LAB_10059405:
  (*DAT_101b274c)(iVar2);
  FUN_1007d400("%d decal groups created\n",local_5dc);
  goto LAB_10059425;
}

