
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100d2c50 <.text+0xd1c50>:
100d2c50:	55                   	push   ebp
100d2c51:	8b ec                	mov    ebp,esp
100d2c53:	83 79 10 00          	cmp    DWORD PTR [ecx+0x10],0x0
100d2c57:	74 3e                	je     0x100d2c97
100d2c59:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100d2c5c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100d2c60:	f3 0f 10 48 04       	movss  xmm1,DWORD PTR [eax+0x4]
100d2c65:	f3 0f 59 49 04       	mulss  xmm1,DWORD PTR [ecx+0x4]
100d2c6a:	f3 0f 59 01          	mulss  xmm0,DWORD PTR [ecx]
100d2c6e:	f3 0f 58 c8          	addss  xmm1,xmm0
100d2c72:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
100d2c77:	f3 0f 59 41 08       	mulss  xmm0,DWORD PTR [ecx+0x8]
100d2c7c:	f3 0f 58 c8          	addss  xmm1,xmm0
100d2c80:	f3 0f 5c 49 0c       	subss  xmm1,DWORD PTR [ecx+0xc]
100d2c85:	0f 2f 0d 70 13 1a 10 	comiss xmm1,DWORD PTR ds:0x101a1370
100d2c8c:	72 09                	jb     0x100d2c97
100d2c8e:	b8 01 00 00 00       	mov    eax,0x1
100d2c93:	5d                   	pop    ebp
100d2c94:	c2 04 00             	ret    0x4
100d2c97:	33 c0                	xor    eax,eax
100d2c99:	5d                   	pop    ebp
100d2c9a:	c2 04 00             	ret    0x4
