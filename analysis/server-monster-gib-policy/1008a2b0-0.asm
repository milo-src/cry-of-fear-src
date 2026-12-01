
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1008a2b0 <.text+0x892b0>:
1008a2b0:	56                   	push   esi
1008a2b1:	8b f1                	mov    esi,ecx
1008a2b3:	8b 06                	mov    eax,DWORD PTR [esi]
1008a2b5:	ff 50 50             	call   DWORD PTR [eax+0x50]
1008a2b8:	85 c0                	test   eax,eax
1008a2ba:	74 16                	je     0x1008a2d2
1008a2bc:	83 f8 01             	cmp    eax,0x1
1008a2bf:	74 11                	je     0x1008a2d2
1008a2c1:	33 c0                	xor    eax,eax
1008a2c3:	81 be 1c 03 00 00 f7 	cmp    DWORD PTR [esi+0x31c],0xf7
1008a2ca:	00 00 00 
1008a2cd:	5e                   	pop    esi
1008a2ce:	0f 94 c0             	sete   al
1008a2d1:	c3                   	ret
1008a2d2:	33 c0                	xor    eax,eax
1008a2d4:	5e                   	pop    esi
1008a2d5:	c3                   	ret
