
void FUN_100630e0(int param_1,int param_2,int param_3)

{
  (*DAT_101be764)(param_1 + 0x84c0);
  (*DAT_101be6d4)(0x1702);
  (*DAT_101be6cc)();
  if ((param_2 != 0) && (param_3 != 0)) {
    (*DAT_101be700)((float)param_2,(float)param_3,0x3f800000);
  }
  (*DAT_101be6d4)(0x1700);
  return;
}

