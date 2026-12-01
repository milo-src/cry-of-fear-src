
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1008a280 <.text+0x89280>:
1008a280:	56                   	push   esi
1008a281:	8b f1                	mov    esi,ecx
1008a283:	8b 06                	mov    eax,DWORD PTR [esi]
1008a285:	ff 50 50             	call   DWORD PTR [eax+0x50]
1008a288:	85 c0                	test   eax,eax
1008a28a:	74 16                	je     0x1008a2a2
1008a28c:	83 f8 01             	cmp    eax,0x1
1008a28f:	74 11                	je     0x1008a2a2
1008a291:	33 c0                	xor    eax,eax
1008a293:	81 be 1c 03 00 00 c3 	cmp    DWORD PTR [esi+0x31c],0xc3
1008a29a:	00 00 00 
1008a29d:	5e                   	pop    esi
1008a29e:	0f 94 c0             	sete   al
1008a2a1:	c3                   	ret
1008a2a2:	33 c0                	xor    eax,eax
1008a2a4:	5e                   	pop    esi
1008a2a5:	c3                   	ret
