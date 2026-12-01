
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10010290 <.text+0xf290>:
10010290:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10010293:	ba 02 00 00 00       	mov    edx,0x2
10010298:	f3 0f 10 80 fc 01 00 	movss  xmm0,DWORD PTR [eax+0x1fc]
1001029f:	00 
100102a0:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
100102a7:	9f                   	lahf
100102a8:	33 c9                	xor    ecx,ecx
100102aa:	f6 c4 44             	test   ah,0x44
100102ad:	0f 4a ca             	cmovp  ecx,edx
100102b0:	8b c1                	mov    eax,ecx
100102b2:	c3                   	ret
