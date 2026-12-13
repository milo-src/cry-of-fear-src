
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003a380 <.text+0x39380>:
1003a380:	55                   	push   ebp
1003a381:	8b ec                	mov    ebp,esp
1003a383:	83 ec 24             	sub    esp,0x24
1003a386:	56                   	push   esi
1003a387:	8b f1                	mov    esi,ecx
1003a389:	f6 86 ec 02 00 00 80 	test   BYTE PTR [esi+0x2ec],0x80
1003a390:	74 1e                	je     0x1003a3b0
1003a392:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1003a395:	e8 d6 08 05 00       	call   0x1008ac70
1003a39a:	85 c0                	test   eax,eax
1003a39c:	0f 84 6f 02 00 00    	je     0x1003a611
1003a3a2:	8b ce                	mov    ecx,esi
1003a3a4:	e8 97 d5 04 00       	call   0x10087940
1003a3a9:	5e                   	pop    esi
1003a3aa:	8b e5                	mov    esp,ebp
1003a3ac:	5d                   	pop    ebp
1003a3ad:	c2 08 00             	ret    0x8
1003a3b0:	57                   	push   edi
1003a3b1:	6a 01                	push   0x1
1003a3b3:	6a 00                	push   0x0
1003a3b5:	e8 86 47 fd ff       	call   0x1000eb40
1003a3ba:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1003a3bd:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
1003a3c3:	85 c0                	test   eax,eax
1003a3c5:	75 0e                	jne    0x1003a3d5
1003a3c7:	50                   	push   eax
1003a3c8:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1003a3ce:	83 c4 04             	add    esp,0x4
1003a3d1:	85 c0                	test   eax,eax
1003a3d3:	74 48                	je     0x1003a41d
1003a3d5:	8b 78 7c             	mov    edi,DWORD PTR [eax+0x7c]
1003a3d8:	85 ff                	test   edi,edi
1003a3da:	74 41                	je     0x1003a41d
1003a3dc:	8b 07                	mov    eax,DWORD PTR [edi]
1003a3de:	8b cf                	mov    ecx,edi
1003a3e0:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1003a3e6:	85 c0                	test   eax,eax
1003a3e8:	74 33                	je     0x1003a41d
1003a3ea:	f7 86 00 02 00 00 00 	test   DWORD PTR [esi+0x200],0x4000000
1003a3f1:	00 00 04 
1003a3f4:	74 08                	je     0x1003a3fe
1003a3f6:	ff 87 70 06 00 00    	inc    DWORD PTR [edi+0x670]
1003a3fc:	eb 06                	jmp    0x1003a404
1003a3fe:	ff 87 74 06 00 00    	inc    DWORD PTR [edi+0x674]
1003a404:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003a407:	57                   	push   edi
1003a408:	8b 08                	mov    ecx,DWORD PTR [eax]
1003a40a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003a40f:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1003a415:	51                   	push   ecx
1003a416:	8b ce                	mov    ecx,esi
1003a418:	e8 a3 4b 08 00       	call   0x100befc0
1003a41d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003a420:	83 b8 48 02 00 00 00 	cmp    DWORD PTR [eax+0x248],0x0
1003a427:	0f 85 19 01 00 00    	jne    0x1003a546
1003a42d:	53                   	push   ebx
1003a42e:	8d 45 dc             	lea    eax,[ebp-0x24]
1003a431:	8b ce                	mov    ecx,esi
1003a433:	50                   	push   eax
1003a434:	8d 45 f4             	lea    eax,[ebp-0xc]
1003a437:	50                   	push   eax
1003a438:	6a 01                	push   0x1
1003a43a:	e8 81 43 fd ff       	call   0x1000e7c0
1003a43f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003a442:	bb b0 e8 1a 10       	mov    ebx,0x101ae8b0
1003a447:	6a 00                	push   0x0
1003a449:	8b cb                	mov    ecx,ebx
1003a44b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003a451:	8d 45 f4             	lea    eax,[ebp-0xc]
1003a454:	68 34 2f 22 10       	push   0x10222f34
1003a459:	50                   	push   eax
1003a45a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003a45f:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1003a465:	51                   	push   ecx
1003a466:	68 cc e8 1a 10       	push   0x101ae8cc
1003a46b:	e8 80 d5 fd ff       	call   0x100179f0
1003a470:	8b f8                	mov    edi,eax
1003a472:	83 c4 18             	add    esp,0x18
1003a475:	85 ff                	test   edi,edi
1003a477:	0f 84 b8 00 00 00    	je     0x1003a535
1003a47d:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
1003a483:	2b 99 98 00 00 00    	sub    ebx,DWORD PTR [ecx+0x98]
1003a489:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1003a48c:	89 99 d8 01 00 00    	mov    DWORD PTR [ecx+0x1d8],ebx
1003a492:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1003a495:	c7 40 50 00 00 00 00 	mov    DWORD PTR [eax+0x50],0x0
1003a49c:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1003a49f:	c7 40 58 00 00 00 00 	mov    DWORD PTR [eax+0x58],0x0
1003a4a6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003a4a9:	83 c0 50             	add    eax,0x50
1003a4ac:	50                   	push   eax
1003a4ad:	e8 6e ee 0d 00       	call   0x10119320
1003a4b2:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
1003a4b8:	83 c4 04             	add    esp,0x4
1003a4bb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003a4be:	f3 0f 10 1d fc 1e 1a 	movss  xmm3,DWORD PTR ds:0x101a1efc
1003a4c5:	10 
1003a4c6:	f3 0f 10 15 e0 1e 1a 	movss  xmm2,DWORD PTR ds:0x101a1ee0
1003a4cd:	10 
1003a4ce:	f3 0f 10 69 28       	movss  xmm5,DWORD PTR [ecx+0x28]
1003a4d3:	f3 0f 10 41 34       	movss  xmm0,DWORD PTR [ecx+0x34]
1003a4d8:	f3 0f 10 61 2c       	movss  xmm4,DWORD PTR [ecx+0x2c]
1003a4dd:	f3 0f 10 49 30       	movss  xmm1,DWORD PTR [ecx+0x30]
1003a4e2:	f3 0f 59 eb          	mulss  xmm5,xmm3
1003a4e6:	f3 0f 59 c2          	mulss  xmm0,xmm2
1003a4ea:	f3 0f 58 68 20       	addss  xmm5,DWORD PTR [eax+0x20]
1003a4ef:	f3 0f 59 e3          	mulss  xmm4,xmm3
1003a4f3:	f3 0f 59 cb          	mulss  xmm1,xmm3
1003a4f7:	f3 0f 58 60 24       	addss  xmm4,DWORD PTR [eax+0x24]
1003a4fc:	f3 0f 58 e8          	addss  xmm5,xmm0
1003a500:	f3 0f 10 41 38       	movss  xmm0,DWORD PTR [ecx+0x38]
1003a505:	f3 0f 58 48 28       	addss  xmm1,DWORD PTR [eax+0x28]
1003a50a:	f3 0f 59 c2          	mulss  xmm0,xmm2
1003a50e:	f3 0f 58 e0          	addss  xmm4,xmm0
1003a512:	f3 0f 10 41 3c       	movss  xmm0,DWORD PTR [ecx+0x3c]
1003a517:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1003a51a:	f3 0f 59 c2          	mulss  xmm0,xmm2
1003a51e:	0f 14 ec             	unpcklps xmm5,xmm4
1003a521:	f3 0f 58 c8          	addss  xmm1,xmm0
1003a525:	66 0f d6 69 20       	movq   QWORD PTR [ecx+0x20],xmm5
1003a52a:	f3 0f 11 4d f0       	movss  DWORD PTR [ebp-0x10],xmm1
1003a52f:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
1003a532:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1003a535:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003a538:	5b                   	pop    ebx
1003a539:	c7 80 48 02 00 00 01 	mov    DWORD PTR [eax+0x248],0x1
1003a540:	00 00 00 
1003a543:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003a546:	81 8e ec 02 00 00 80 	or     DWORD PTR [esi+0x2ec],0x80
1003a54d:	00 00 00 
1003a550:	6a 64                	push   0x64
1003a552:	6a 00                	push   0x0
1003a554:	83 ec 08             	sub    esp,0x8
1003a557:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1003a55e:	3f 
1003a55f:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1003a566:	68 68 40 1a 10       	push   0x101a4068
1003a56b:	6a 01                	push   0x1
1003a56d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003a573:	e8 78 24 0c 00       	call   0x100fc9f0
1003a578:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003a57b:	83 c4 1c             	add    esp,0x1c
1003a57e:	81 8e 80 01 00 00 00 	or     DWORD PTR [esi+0x180],0x100
1003a585:	01 00 00 
1003a588:	c7 86 28 02 00 00 08 	mov    DWORD PTR [esi+0x228],0x8
1003a58f:	00 00 00 
1003a592:	8b 80 9c 01 00 00    	mov    eax,DWORD PTR [eax+0x19c]
1003a598:	5f                   	pop    edi
1003a599:	85 c0                	test   eax,eax
1003a59b:	75 0e                	jne    0x1003a5ab
1003a59d:	50                   	push   eax
1003a59e:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1003a5a4:	83 c4 04             	add    esp,0x4
1003a5a7:	85 c0                	test   eax,eax
1003a5a9:	74 0f                	je     0x1003a5ba
1003a5ab:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
1003a5ae:	85 c9                	test   ecx,ecx
1003a5b0:	74 08                	je     0x1003a5ba
1003a5b2:	8b 01                	mov    eax,DWORD PTR [ecx]
1003a5b4:	ff 76 04             	push   DWORD PTR [esi+0x4]
1003a5b7:	ff 50 54             	call   DWORD PTR [eax+0x54]
1003a5ba:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1003a5bd:	8b ce                	mov    ecx,esi
1003a5bf:	e8 ac 06 05 00       	call   0x1008ac70
1003a5c4:	85 c0                	test   eax,eax
1003a5c6:	0f 85 d6 fd ff ff    	jne    0x1003a3a2
1003a5cc:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003a5cf:	f6 80 a8 01 00 00 20 	test   BYTE PTR [eax+0x1a8],0x20
1003a5d6:	74 14                	je     0x1003a5ec
1003a5d8:	8b 06                	mov    eax,DWORD PTR [esi]
1003a5da:	8b ce                	mov    ecx,esi
1003a5dc:	c7 46 7c 00 00 00 00 	mov    DWORD PTR [esi+0x7c],0x0
1003a5e3:	ff 90 44 01 00 00    	call   DWORD PTR [eax+0x144]
1003a5e9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003a5ec:	f3 0f 10 05 20 b0 1a 	movss  xmm0,DWORD PTR ds:0x101ab020
1003a5f3:	10 
1003a5f4:	0f 2f 80 64 01 00 00 	comiss xmm0,DWORD PTR [eax+0x164]
1003a5fb:	76 0a                	jbe    0x1003a607
1003a5fd:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x0
1003a604:	00 00 00 
1003a607:	c7 86 28 02 00 00 08 	mov    DWORD PTR [esi+0x228],0x8
1003a60e:	00 00 00 
1003a611:	5e                   	pop    esi
1003a612:	8b e5                	mov    esp,ebp
1003a614:	5d                   	pop    ebp
1003a615:	c2 08 00             	ret    0x8
