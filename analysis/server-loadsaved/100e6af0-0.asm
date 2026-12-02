
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e6af0 <.text+0xe5af0>:
100e6af0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e6af5:	f3 0f 10 40 14       	movss  xmm0,DWORD PTR [eax+0x14]
100e6afa:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
100e6b01:	9f                   	lahf
100e6b02:	f6 c4 44             	test   ah,0x44
100e6b05:	7a 0c                	jp     0x100e6b13
100e6b07:	68 90 84 1a 10       	push   0x101a8490
100e6b0c:	ff 15 e4 2f 22 10    	call   DWORD PTR ds:0x10222fe4
100e6b12:	59                   	pop    ecx
100e6b13:	c3                   	ret
