
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100135c0 <.text+0x125c0>:
100135c0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100135c5:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100135c9:	33 c0                	xor    eax,eax
100135cb:	0f 2f 81 f0 24 00 00 	comiss xmm0,DWORD PTR [ecx+0x24f0]
100135d2:	0f 93 c0             	setae  al
100135d5:	c3                   	ret
