
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1011995f <.text+0x11895f>:
1011995f:	8d 54 24 04          	lea    edx,[esp+0x4]
10119963:	e8 fd 94 00 00       	call   0x10122e65
10119968:	52                   	push   edx
10119969:	9b d9 3c 24          	fstcw  WORD PTR [esp]
1011996d:	74 6d                	je     0x101199dc
1011996f:	66 81 3c 24 7f 02    	cmp    WORD PTR [esp],0x27f
10119975:	74 05                	je     0x1011997c
10119977:	e8 b9 94 00 00       	call   0x10122e35
1011997c:	3d 00 00 f0 3f       	cmp    eax,0x3ff00000
10119981:	73 2d                	jae    0x101199b0
10119983:	d9 e8                	fld1
10119985:	d8 c1                	fadd   st,st(1)
10119987:	d9 e8                	fld1
10119989:	d8 e2                	fsub   st,st(2)
1011998b:	de c9                	fmulp  st(1),st
1011998d:	d9 fa                	fsqrt
1011998f:	d9 c9                	fxch   st(1)
10119991:	d9 f3                	fpatan
10119993:	83 3d 80 ae 55 10 00 	cmp    DWORD PTR ds:0x1055ae80,0x0
1011999a:	0f 85 1e 95 00 00    	jne    0x10122ebe
101199a0:	ba 0d 00 00 00       	mov    edx,0xd
101199a5:	8d 0d e0 29 16 10    	lea    ecx,ds:0x101629e0
101199ab:	e9 1b 95 00 00       	jmp    0x10122ecb
