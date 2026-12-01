
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c2bf0 <.text+0xc1bf0>:
100c2bf0:	55                   	push   ebp
100c2bf1:	8b ec                	mov    ebp,esp
100c2bf3:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100c2bf6:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x200
100c2bfd:	02 00 00 
100c2c00:	74 29                	je     0x100c2c2b
100c2c02:	f3 0f 10 05 84 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1384
100c2c09:	10 
100c2c0a:	0f 2f 45 0c          	comiss xmm0,DWORD PTR [ebp+0xc]
100c2c0e:	72 1b                	jb     0x100c2c2b
100c2c10:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
100c2c15:	0f 5a c0             	cvtps2pd xmm0,xmm0
100c2c18:	66 0f 2f 05 50 1e 1a 	comisd xmm0,QWORD PTR ds:0x101a1e50
100c2c1f:	10 
100c2c20:	72 09                	jb     0x100c2c2b
100c2c22:	b8 01 00 00 00       	mov    eax,0x1
100c2c27:	5d                   	pop    ebp
100c2c28:	c2 08 00             	ret    0x8
100c2c2b:	33 c0                	xor    eax,eax
100c2c2d:	5d                   	pop    ebp
100c2c2e:	c2 08 00             	ret    0x8
