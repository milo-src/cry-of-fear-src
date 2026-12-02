
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ee393 <.text+0xed393>:
100ee393:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ee398:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100ee39c:	0f 2f 87 cc 1e 00 00 	comiss xmm0,DWORD PTR [edi+0x1ecc]
100ee3a3:	0f 86 44 02 00 00    	jbe    0x100ee5ed
100ee3a9:	80 bf d0 1e 00 00 00 	cmp    BYTE PTR [edi+0x1ed0],0x0
100ee3b0:	0f 84 37 02 00 00    	je     0x100ee5ed
100ee3b6:	8b 07                	mov    eax,DWORD PTR [edi]
100ee3b8:	8b cf                	mov    ecx,edi
100ee3ba:	8b 80 bc 00 00 00    	mov    eax,DWORD PTR [eax+0xbc]
100ee3c0:	ff d0                	call   eax
100ee3c2:	85 c0                	test   eax,eax
100ee3c4:	0f 84 23 02 00 00    	je     0x100ee5ed
100ee3ca:	80 bf 0c 05 00 00 00 	cmp    BYTE PTR [edi+0x50c],0x0
100ee3d1:	0f 84 d8 01 00 00    	je     0x100ee5af
100ee3d7:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100ee3dd:	85 c9                	test   ecx,ecx
100ee3df:	0f 84 dc 00 00 00    	je     0x100ee4c1
100ee3e5:	8b 01                	mov    eax,DWORD PTR [ecx]
100ee3e7:	8b 40 20             	mov    eax,DWORD PTR [eax+0x20]
100ee3ea:	ff d0                	call   eax
100ee3ec:	85 c0                	test   eax,eax
100ee3ee:	0f 84 cd 00 00 00    	je     0x100ee4c1
100ee3f4:	80 bf 00 05 00 00 00 	cmp    BYTE PTR [edi+0x500],0x0
100ee3fb:	75 27                	jne    0x100ee424
100ee3fd:	6a 00                	push   0x0
100ee3ff:	68 08 b4 1d 10       	push   0x101db408
100ee404:	8b cf                	mov    ecx,edi
100ee406:	e8 35 be ff ff       	call   0x100ea240
100ee40b:	f3 0f 10 8f f4 04 00 	movss  xmm1,DWORD PTR [edi+0x4f4]
100ee412:	00 
100ee413:	c6 87 00 05 00 00 01 	mov    BYTE PTR [edi+0x500],0x1
100ee41a:	f3 0f 11 8f fc 04 00 	movss  DWORD PTR [edi+0x4fc],xmm1
100ee421:	00 
100ee422:	eb 08                	jmp    0x100ee42c
100ee424:	f3 0f 10 8f fc 04 00 	movss  xmm1,DWORD PTR [edi+0x4fc]
100ee42b:	00 
100ee42c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ee431:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100ee435:	0f 2f c1             	comiss xmm0,xmm1
100ee438:	0f 86 af 01 00 00    	jbe    0x100ee5ed
100ee43e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ee441:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ee447:	6a 00                	push   0x0
100ee449:	ff 35 b4 65 22 10    	push   DWORD PTR ds:0x102265b4
100ee44f:	6a 01                	push   0x1
100ee451:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100ee457:	6a 00                	push   0x0
100ee459:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100ee45f:	83 c4 14             	add    esp,0x14
100ee462:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100ee468:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100ee46b:	c7 87 f8 04 00 00 ff 	mov    DWORD PTR [edi+0x4f8],0xffffffff
100ee472:	ff ff ff 
100ee475:	c7 87 08 05 00 00 ff 	mov    DWORD PTR [edi+0x508],0xffffffff
100ee47c:	ff ff ff 
100ee47f:	f3 0f 10 81 60 02 00 	movss  xmm0,DWORD PTR [ecx+0x260]
100ee486:	00 
100ee487:	0f 2e 05 80 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1380
100ee48e:	9f                   	lahf
100ee48f:	f6 c4 44             	test   ah,0x44
100ee492:	7a 07                	jp     0x100ee49b
100ee494:	c6 87 f9 1e 00 00 01 	mov    BYTE PTR [edi+0x1ef9],0x1
100ee49b:	c7 81 60 02 00 00 00 	mov    DWORD PTR [ecx+0x260],0x0
100ee4a2:	00 00 00 
100ee4a5:	8b cf                	mov    ecx,edi
100ee4a7:	6a 01                	push   0x1
100ee4a9:	c6 87 d0 1e 00 00 00 	mov    BYTE PTR [edi+0x1ed0],0x0
100ee4b0:	c6 87 0c 05 00 00 00 	mov    BYTE PTR [edi+0x50c],0x0
100ee4b7:	e8 94 45 00 00       	call   0x100f2a50
100ee4bc:	e9 2c 01 00 00       	jmp    0x100ee5ed
100ee4c1:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ee4c4:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ee4ca:	6a 00                	push   0x0
100ee4cc:	ff 35 b4 65 22 10    	push   DWORD PTR ds:0x102265b4
100ee4d2:	6a 01                	push   0x1
100ee4d4:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100ee4da:	6a 00                	push   0x0
100ee4dc:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100ee4e2:	83 c4 14             	add    esp,0x14
100ee4e5:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100ee4eb:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ee4ee:	f3 0f 10 80 60 02 00 	movss  xmm0,DWORD PTR [eax+0x260]
100ee4f5:	00 
100ee4f6:	0f 2e 05 80 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1380
100ee4fd:	9f                   	lahf
100ee4fe:	f6 c4 44             	test   ah,0x44
100ee501:	7a 07                	jp     0x100ee50a
100ee503:	c6 87 f9 1e 00 00 01 	mov    BYTE PTR [edi+0x1ef9],0x1
100ee50a:	68 08 b4 1d 10       	push   0x101db408
100ee50f:	8b cf                	mov    ecx,edi
100ee511:	e8 9a 04 f2 ff       	call   0x1000e9b0
100ee516:	8b f0                	mov    esi,eax
100ee518:	33 c0                	xor    eax,eax
100ee51a:	83 fe ff             	cmp    esi,0xffffffff
100ee51d:	0f 44 f0             	cmove  esi,eax
100ee520:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ee523:	39 b0 2c 01 00 00    	cmp    DWORD PTR [eax+0x12c],esi
100ee529:	75 09                	jne    0x100ee534
100ee52b:	83 bf fc 00 00 00 00 	cmp    DWORD PTR [edi+0xfc],0x0
100ee532:	75 0d                	jne    0x100ee541
100ee534:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
100ee53b:	00 00 00 
100ee53e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ee541:	c7 80 30 01 00 00 00 	mov    DWORD PTR [eax+0x130],0x0
100ee548:	00 00 00 
100ee54b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ee54e:	56                   	push   esi
100ee54f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ee555:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100ee55b:	83 c4 04             	add    esp,0x4
100ee55e:	50                   	push   eax
100ee55f:	e8 2c 0e f2 ff       	call   0x1000f390
100ee564:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ee569:	83 c4 08             	add    esp,0x8
100ee56c:	d8 00                	fadd   DWORD PTR [eax]
100ee56e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ee571:	d9 9f f4 04 00 00    	fstp   DWORD PTR [edi+0x4f4]
100ee577:	39 b0 2c 01 00 00    	cmp    DWORD PTR [eax+0x12c],esi
100ee57d:	74 1d                	je     0x100ee59c
100ee57f:	89 b0 2c 01 00 00    	mov    DWORD PTR [eax+0x12c],esi
100ee585:	8b cf                	mov    ecx,edi
100ee587:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ee58a:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
100ee591:	00 00 00 
100ee594:	e8 47 04 f2 ff       	call   0x1000e9e0
100ee599:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ee59c:	c7 80 60 02 00 00 00 	mov    DWORD PTR [eax+0x260],0x0
100ee5a3:	00 00 00 
100ee5a6:	c6 87 0c 05 00 00 00 	mov    BYTE PTR [edi+0x50c],0x0
100ee5ad:	eb 37                	jmp    0x100ee5e6
100ee5af:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ee5b2:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ee5b8:	6a 00                	push   0x0
100ee5ba:	ff 35 b4 65 22 10    	push   DWORD PTR ds:0x102265b4
100ee5c0:	6a 01                	push   0x1
100ee5c2:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100ee5c8:	6a 00                	push   0x0
100ee5ca:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100ee5d0:	83 c4 14             	add    esp,0x14
100ee5d3:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100ee5d9:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ee5dc:	c7 80 60 02 00 00 00 	mov    DWORD PTR [eax+0x260],0x0
100ee5e3:	00 00 00 
100ee5e6:	c6 87 d0 1e 00 00 00 	mov    BYTE PTR [edi+0x1ed0],0x0
