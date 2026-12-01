
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100923c0 <.text+0x913c0>:
100923c0:	56                   	push   esi
100923c1:	8b f1                	mov    esi,ecx
100923c3:	f3 0f 10 86 e8 00 00 	movss  xmm0,DWORD PTR [esi+0xe8]
100923ca:	00 
100923cb:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
100923d2:	9f                   	lahf
100923d3:	f6 c4 44             	test   ah,0x44
100923d6:	7a 11                	jp     0x100923e9
100923d8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100923db:	f6 80 a4 01 00 00 08 	test   BYTE PTR [eax+0x1a4],0x8
100923e2:	75 05                	jne    0x100923e9
100923e4:	e8 97 06 00 00       	call   0x10092a80
100923e9:	8b ce                	mov    ecx,esi
100923eb:	5e                   	pop    esi
100923ec:	e9 5f 4e f8 ff       	jmp    0x10017250
