
void FUN_100943d0(float *param_1,undefined4 *param_2,undefined4 *param_3)

{
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  local_10 = 0;
  local_c = 0;
  local_8 = 0x3f800000;
  if ((*param_1 == 0.0) && (param_1[1] == 0.0)) {
    *param_3 = 0;
    param_3[1] = 0x3f800000;
    param_3[2] = 0;
    *param_2 = 0x3f800000;
    param_2[1] = 0;
    param_2[2] = 0;
    return;
  }
  FUN_10091130(param_1,&local_10,param_3);
  FUN_10091130(param_3,param_1,param_2);
  return;
}

