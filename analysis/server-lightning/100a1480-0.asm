
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a1480 <.text+0xa0480>:
100a1480:	55                   	push   ebp
100a1481:	8b ec                	mov    ebp,esp
100a1483:	56                   	push   esi
100a1484:	8b f1                	mov    esi,ecx
100a1486:	ff b6 dc 00 00 00    	push   DWORD PTR [esi+0xdc]
100a148c:	ff 75 10             	push   DWORD PTR [ebp+0x10]
100a148f:	e8 0c 6f f7 ff       	call   0x100183a0
100a1494:	85 c0                	test   eax,eax
100a1496:	0f 84 ad 00 00 00    	je     0x100a1549
100a149c:	83 be dc 00 00 00 00 	cmp    DWORD PTR [esi+0xdc],0x0
100a14a3:	51                   	push   ecx
100a14a4:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a14ab:	8b ce                	mov    ecx,esi
100a14ad:	74 2b                	je     0x100a14da
100a14af:	6a 00                	push   0x0
100a14b1:	56                   	push   esi
100a14b2:	c7 86 dc 00 00 00 00 	mov    DWORD PTR [esi+0xdc],0x0
100a14b9:	00 00 00 
100a14bc:	e8 bf 15 06 00       	call   0x10102a80
100a14c1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a14c4:	8b ce                	mov    ecx,esi
100a14c6:	81 88 18 01 00 00 80 	or     DWORD PTR [eax+0x118],0x80
100a14cd:	00 00 00 
100a14d0:	e8 fb 65 f7 ff       	call   0x10017ad0
100a14d5:	5e                   	pop    esi
100a14d6:	5d                   	pop    ebp
100a14d7:	c2 10 00             	ret    0x10
100a14da:	6a 01                	push   0x1
100a14dc:	56                   	push   esi
100a14dd:	c7 86 dc 00 00 00 01 	mov    DWORD PTR [esi+0xdc],0x1
100a14e4:	00 00 00 
100a14e7:	e8 94 15 06 00       	call   0x10102a80
100a14ec:	8b ce                	mov    ecx,esi
100a14ee:	e8 3d 14 ff ff       	call   0x10092930
100a14f3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a14f6:	8b ce                	mov    ecx,esi
100a14f8:	81 a0 18 01 00 00 7f 	and    DWORD PTR [eax+0x118],0xffffff7f
100a14ff:	ff ff ff 
100a1502:	e8 b9 35 ff ff       	call   0x10094ac0
100a1507:	50                   	push   eax
100a1508:	8b ce                	mov    ecx,esi
100a150a:	e8 01 36 ff ff       	call   0x10094b10
100a150f:	50                   	push   eax
100a1510:	8b ce                	mov    ecx,esi
100a1512:	e8 19 2e ff ff       	call   0x10094330
100a1517:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a151a:	0f 57 c9             	xorps  xmm1,xmm1
100a151d:	f3 0f 10 80 e4 01 00 	movss  xmm0,DWORD PTR [eax+0x1e4]
100a1524:	00 
100a1525:	0f 2f c1             	comiss xmm0,xmm1
100a1528:	76 1f                	jbe    0x100a1549
100a152a:	8b 06                	mov    eax,DWORD PTR [esi]
100a152c:	51                   	push   ecx
100a152d:	8b ce                	mov    ecx,esi
100a152f:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a1536:	ff 50 08             	call   DWORD PTR [eax+0x8]
100a1539:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a153e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a1541:	8b 00                	mov    eax,DWORD PTR [eax]
100a1543:	89 81 e8 01 00 00    	mov    DWORD PTR [ecx+0x1e8],eax
100a1549:	5e                   	pop    esi
100a154a:	5d                   	pop    ebp
100a154b:	c2 10 00             	ret    0x10
