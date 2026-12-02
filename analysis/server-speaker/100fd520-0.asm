
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100fd520 <.text+0xfc520>:
100fd520:	55                   	push   ebp
100fd521:	8b ec                	mov    ebp,esp
100fd523:	56                   	push   esi
100fd524:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100fd527:	ba ac e6 1d 10       	mov    edx,0x101de6ac
100fd52c:	57                   	push   edi
100fd52d:	8b f9                	mov    edi,ecx
100fd52f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100fd532:	8a 08                	mov    cl,BYTE PTR [eax]
100fd534:	3a 0a                	cmp    cl,BYTE PTR [edx]
100fd536:	75 1a                	jne    0x100fd552
100fd538:	84 c9                	test   cl,cl
100fd53a:	74 12                	je     0x100fd54e
100fd53c:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
100fd53f:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
100fd542:	75 0e                	jne    0x100fd552
100fd544:	83 c0 02             	add    eax,0x2
100fd547:	83 c2 02             	add    edx,0x2
100fd54a:	84 c9                	test   cl,cl
100fd54c:	75 e4                	jne    0x100fd532
100fd54e:	33 c0                	xor    eax,eax
100fd550:	eb 05                	jmp    0x100fd557
100fd552:	1b c0                	sbb    eax,eax
100fd554:	83 c8 01             	or     eax,0x1
100fd557:	85 c0                	test   eax,eax
100fd559:	75 1e                	jne    0x100fd579
100fd55b:	ff 76 08             	push   DWORD PTR [esi+0x8]
100fd55e:	e8 fb df 06 00       	call   0x1016b55e
100fd563:	83 c4 04             	add    esp,0x4
100fd566:	89 87 dc 00 00 00    	mov    DWORD PTR [edi+0xdc],eax
100fd56c:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100fd573:	5f                   	pop    edi
100fd574:	5e                   	pop    esi
100fd575:	5d                   	pop    ebp
100fd576:	c2 04 00             	ret    0x4
100fd579:	56                   	push   esi
100fd57a:	8b cf                	mov    ecx,edi
100fd57c:	e8 1f 06 f1 ff       	call   0x1000dba0
100fd581:	5f                   	pop    edi
100fd582:	5e                   	pop    esi
100fd583:	5d                   	pop    ebp
100fd584:	c2 04 00             	ret    0x4
