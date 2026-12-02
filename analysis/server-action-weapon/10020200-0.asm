
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10020200 <.text+0x1f200>:
10020200:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10020205:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10020209:	0f 2f 81 cc 01 00 00 	comiss xmm0,DWORD PTR [ecx+0x1cc]
10020210:	76 22                	jbe    0x10020234
10020212:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
10020215:	f3 0f 10 82 68 01 00 	movss  xmm0,DWORD PTR [edx+0x168]
1002021c:	00 
1002021d:	0f 2e 05 ec 1e 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1eec
10020224:	9f                   	lahf
10020225:	f6 c4 44             	test   ah,0x44
10020228:	7a 0a                	jp     0x10020234
1002022a:	c7 82 68 01 00 00 00 	mov    DWORD PTR [edx+0x168],0x0
10020231:	00 00 00 
10020234:	e9 27 d3 0f 00       	jmp    0x1011d560
