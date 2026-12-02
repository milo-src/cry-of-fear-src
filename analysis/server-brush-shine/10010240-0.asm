
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10010240 <.text+0xf240>:
10010240:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10010243:	ba 02 00 00 00       	mov    edx,0x2
10010248:	f3 0f 10 80 34 01 00 	movss  xmm0,DWORD PTR [eax+0x134]
1001024f:	00 
10010250:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
10010257:	9f                   	lahf
10010258:	33 c9                	xor    ecx,ecx
1001025a:	f6 c4 44             	test   ah,0x44
1001025d:	0f 4a ca             	cmovp  ecx,edx
10010260:	8b c1                	mov    eax,ecx
10010262:	c3                   	ret
