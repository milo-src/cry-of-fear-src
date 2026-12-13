
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003fce0 <.text+0x3ece0>:
1003fce0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003fce5:	f3 0f 10 81 cc 01 00 	movss  xmm0,DWORD PTR [ecx+0x1cc]
1003fcec:	00 
1003fced:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1003fcf1:	0f 2f c1             	comiss xmm0,xmm1
1003fcf4:	77 23                	ja     0x1003fd19
1003fcf6:	f3 0f 10 81 d0 01 00 	movss  xmm0,DWORD PTR [ecx+0x1d0]
1003fcfd:	00 
1003fcfe:	0f 2f c1             	comiss xmm0,xmm1
1003fd01:	77 16                	ja     0x1003fd19
1003fd03:	83 b9 28 01 00 00 00 	cmp    DWORD PTR [ecx+0x128],0x0
1003fd0a:	75 0d                	jne    0x1003fd19
1003fd0c:	83 b9 40 01 00 00 00 	cmp    DWORD PTR [ecx+0x140],0x0
1003fd13:	0f 84 27 03 00 00    	je     0x10040040
1003fd19:	c3                   	ret
