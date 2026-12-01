
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100d2c00 <.text+0xd1c00>:
100d2c00:	55                   	push   ebp
100d2c01:	8b ec                	mov    ebp,esp
100d2c03:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100d2c06:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
100d2c0a:	66 0f d6 01          	movq   QWORD PTR [ecx],xmm0
100d2c0e:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
100d2c11:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100d2c14:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
100d2c17:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100d2c1b:	f3 0f 10 48 04       	movss  xmm1,DWORD PTR [eax+0x4]
100d2c20:	f3 0f 59 01          	mulss  xmm0,DWORD PTR [ecx]
100d2c24:	f3 0f 59 49 04       	mulss  xmm1,DWORD PTR [ecx+0x4]
100d2c29:	f3 0f 58 c8          	addss  xmm1,xmm0
100d2c2d:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
100d2c32:	f3 0f 59 41 08       	mulss  xmm0,DWORD PTR [ecx+0x8]
100d2c37:	c7 41 10 01 00 00 00 	mov    DWORD PTR [ecx+0x10],0x1
100d2c3e:	f3 0f 58 c8          	addss  xmm1,xmm0
100d2c42:	f3 0f 11 49 0c       	movss  DWORD PTR [ecx+0xc],xmm1
100d2c47:	5d                   	pop    ebp
100d2c48:	c2 08 00             	ret    0x8
