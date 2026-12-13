
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10040870 <.text+0x3f870>:
10040870:	55                   	push   ebp
10040871:	8b ec                	mov    ebp,esp
10040873:	f3 0f 10 05 c4 fe 1a 	movss  xmm0,DWORD PTR ds:0x101afec4
1004087a:	10 
1004087b:	0f 2f 45 08          	comiss xmm0,DWORD PTR [ebp+0x8]
1004087f:	76 0a                	jbe    0x1004088b
10040881:	d9 05 1c 1f 1a 10    	fld    DWORD PTR ds:0x101a1f1c
10040887:	5d                   	pop    ebp
10040888:	c2 08 00             	ret    0x8
1004088b:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
1004088e:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10040893:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
1004089a:	f3 0f 11 45 08       	movss  DWORD PTR [ebp+0x8],xmm0
1004089f:	d9 45 08             	fld    DWORD PTR [ebp+0x8]
100408a2:	72 10                	jb     0x100408b4
100408a4:	d8 0d 1c 1f 1a 10    	fmul   DWORD PTR ds:0x101a1f1c
100408aa:	d8 2d cc fe 1a 10    	fsubr  DWORD PTR ds:0x101afecc
100408b0:	5d                   	pop    ebp
100408b1:	c2 08 00             	ret    0x8
100408b4:	d8 0d d0 fe 1a 10    	fmul   DWORD PTR ds:0x101afed0
100408ba:	d8 2d cc fe 1a 10    	fsubr  DWORD PTR ds:0x101afecc
100408c0:	5d                   	pop    ebp
100408c1:	c2 08 00             	ret    0x8
