
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10010200 <.text+0xf200>:
10010200:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10010203:	ba 02 00 00 00       	mov    edx,0x2
10010208:	f3 0f 10 80 34 01 00 	movss  xmm0,DWORD PTR [eax+0x134]
1001020f:	00 
10010210:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
10010217:	9f                   	lahf
10010218:	33 c9                	xor    ecx,ecx
1001021a:	f6 c4 44             	test   ah,0x44
1001021d:	0f 4a ca             	cmovp  ecx,edx
10010220:	8b c1                	mov    eax,ecx
10010222:	c3                   	ret
