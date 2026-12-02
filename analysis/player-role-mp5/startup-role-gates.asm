
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1007a272 <.text+0x79272>:
1007a272:	ff 15 10 a3 13 10    	call   DWORD PTR ds:0x1013a310
1007a278:	0f b6 0d 41 33 54 10 	movzx  ecx,BYTE PTR ds:0x10543341
1007a27f:	84 c0                	test   al,al
1007a281:	be 01 00 00 00       	mov    esi,0x1
1007a286:	c7 05 3c 33 54 10 00 	mov    DWORD PTR ds:0x1054333c,0x0
1007a28d:	00 00 00 
1007a290:	0f 45 ce             	cmovne ecx,esi
1007a293:	32 db                	xor    bl,bl
1007a295:	88 0d 41 33 54 10    	mov    BYTE PTR ds:0x10543341,cl
1007a29b:	e8 70 4e ff ff       	call   0x1006f110
1007a2a0:	85 c0                	test   eax,eax
1007a2a2:	0f b6 db             	movzx  ebx,bl
1007a2a5:	0f 45 de             	cmovne ebx,esi
1007a2a8:	e8 e3 4d ff ff       	call   0x1006f090
1007a2ad:	85 c0                	test   eax,eax
1007a2af:	0f 84 8b 01 00 00    	je     0x1007a440
