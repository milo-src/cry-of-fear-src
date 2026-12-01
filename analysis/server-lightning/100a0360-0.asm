
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a0360 <.text+0x9f360>:
100a0360:	55                   	push   ebp
100a0361:	8b ec                	mov    ebp,esp
100a0363:	56                   	push   esi
100a0364:	8b f1                	mov    esi,ecx
100a0366:	ff b6 dc 00 00 00    	push   DWORD PTR [esi+0xdc]
100a036c:	ff 75 10             	push   DWORD PTR [ebp+0x10]
100a036f:	e8 2c 80 f7 ff       	call   0x100183a0
100a0374:	85 c0                	test   eax,eax
100a0376:	74 48                	je     0x100a03c0
100a0378:	83 be dc 00 00 00 00 	cmp    DWORD PTR [esi+0xdc],0x0
100a037f:	74 13                	je     0x100a0394
100a0381:	c7 86 dc 00 00 00 00 	mov    DWORD PTR [esi+0xdc],0x0
100a0388:	00 00 00 
100a038b:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
100a0392:	eb 16                	jmp    0x100a03aa
100a0394:	8b 06                	mov    eax,DWORD PTR [esi]
100a0396:	51                   	push   ecx
100a0397:	8b ce                	mov    ecx,esi
100a0399:	c7 46 78 20 ff 09 10 	mov    DWORD PTR [esi+0x78],0x1009ff20
100a03a0:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100a03a7:	ff 50 08             	call   DWORD PTR [eax+0x8]
100a03aa:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a03ad:	f6 80 a4 01 00 00 02 	test   BYTE PTR [eax+0x1a4],0x2
100a03b4:	75 0a                	jne    0x100a03c0
100a03b6:	c7 86 80 00 00 00 00 	mov    DWORD PTR [esi+0x80],0x0
100a03bd:	00 00 00 
100a03c0:	5e                   	pop    esi
100a03c1:	5d                   	pop    ebp
100a03c2:	c2 10 00             	ret    0x10
