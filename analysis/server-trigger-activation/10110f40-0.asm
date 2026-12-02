
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10110f40 <.text+0x10ff40>:
10110f40:	56                   	push   esi
10110f41:	8b f1                	mov    esi,ecx
10110f43:	f3 0f 10 86 0c 01 00 	movss  xmm0,DWORD PTR [esi+0x10c]
10110f4a:	00 
10110f4b:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
10110f52:	9f                   	lahf
10110f53:	f6 c4 44             	test   ah,0x44
10110f56:	7a 0a                	jp     0x10110f62
10110f58:	c7 86 0c 01 00 00 cd 	mov    DWORD PTR [esi+0x10c],0x3e4ccccd
10110f5f:	cc 4c 3e 
10110f62:	e8 19 ab ff ff       	call   0x1010ba80
10110f67:	8b 06                	mov    eax,DWORD PTR [esi]
10110f69:	8b ce                	mov    ecx,esi
10110f6b:	c7 46 7c 40 e8 10 10 	mov    DWORD PTR [esi+0x7c],0x1010e840
10110f72:	5e                   	pop    esi
10110f73:	ff 60 30             	jmp    DWORD PTR [eax+0x30]
