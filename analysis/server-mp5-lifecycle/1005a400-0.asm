
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005a400 <.text+0x59400>:
1005a400:	56                   	push   esi
1005a401:	8b f1                	mov    esi,ecx
1005a403:	33 c0                	xor    eax,eax
1005a405:	81 be 40 01 00 00 9a 	cmp    DWORD PTR [esi+0x140],0x29a
1005a40c:	02 00 00 
1005a40f:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1005a416:	00 00 00 
1005a419:	0f 94 c0             	sete   al
1005a41c:	81 be e4 01 00 00 66 	cmp    DWORD PTR [esi+0x1e4],0xfffffd66
1005a423:	fd ff ff 
1005a426:	89 86 40 01 00 00    	mov    DWORD PTR [esi+0x140],eax
1005a42c:	75 0a                	jne    0x1005a438
1005a42e:	c7 86 e4 01 00 00 00 	mov    DWORD PTR [esi+0x1e4],0x0
1005a435:	00 00 00 
1005a438:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1005a43e:	85 c9                	test   ecx,ecx
1005a440:	74 27                	je     0x1005a469
1005a442:	8b 01                	mov    eax,DWORD PTR [ecx]
1005a444:	ff 50 20             	call   DWORD PTR [eax+0x20]
1005a447:	85 c0                	test   eax,eax
1005a449:	74 1e                	je     0x1005a469
1005a44b:	6a 00                	push   0x0
1005a44d:	6a 00                	push   0x0
1005a44f:	68 d8 b5 1a 10       	push   0x101ab5d8
1005a454:	6a 00                	push   0x0
1005a456:	68 84 45 1b 10       	push   0x101b4584
1005a45b:	68 e4 44 1b 10       	push   0x101b44e4
1005a460:	8b ce                	mov    ecx,esi
1005a462:	e8 39 1d 0c 00       	call   0x1011c1a0
1005a467:	5e                   	pop    esi
1005a468:	c3                   	ret
1005a469:	6a 00                	push   0x0
1005a46b:	6a 00                	push   0x0
1005a46d:	68 d8 b5 1a 10       	push   0x101ab5d8
1005a472:	6a 00                	push   0x0
1005a474:	68 f4 9a 1a 10       	push   0x101a9af4
1005a479:	68 e4 44 1b 10       	push   0x101b44e4
1005a47e:	8b ce                	mov    ecx,esi
1005a480:	e8 1b 1d 0c 00       	call   0x1011c1a0
1005a485:	5e                   	pop    esi
1005a486:	c3                   	ret
