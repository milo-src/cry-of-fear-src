
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100df180 <.text+0xde180>:
100df180:	55                   	push   ebp
100df181:	8b ec                	mov    ebp,esp
100df183:	83 ec 0c             	sub    esp,0xc
100df186:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100df189:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100df18f:	53                   	push   ebx
100df190:	56                   	push   esi
100df191:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100df194:	33 db                	xor    ebx,ebx
100df196:	57                   	push   edi
100df197:	33 f6                	xor    esi,esi
100df199:	89 5d f8             	mov    DWORD PTR [ebp-0x8],ebx
100df19c:	33 ff                	xor    edi,edi
100df19e:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100df1a4:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
100df1a7:	85 c9                	test   ecx,ecx
100df1a9:	0f 84 18 02 00 00    	je     0x100df3c7
100df1af:	8b 01                	mov    eax,DWORD PTR [ecx]
100df1b1:	ff 50 20             	call   DWORD PTR [eax+0x20]
100df1b4:	85 c0                	test   eax,eax
100df1b6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100df1bb:	0f 84 7b 01 00 00    	je     0x100df33c
100df1c1:	b9 01 00 00 00       	mov    ecx,0x1
100df1c6:	89 4d fc             	mov    DWORD PTR [ebp-0x4],ecx
100df1c9:	39 88 90 00 00 00    	cmp    DWORD PTR [eax+0x90],ecx
100df1cf:	0f 8c 67 01 00 00    	jl     0x100df33c
100df1d5:	51                   	push   ecx
100df1d6:	e8 a5 a4 03 00       	call   0x10119680
100df1db:	83 c4 04             	add    esp,0x4
100df1de:	85 c0                	test   eax,eax
100df1e0:	0f 84 3f 01 00 00    	je     0x100df325
100df1e6:	39 45 08             	cmp    DWORD PTR [ebp+0x8],eax
100df1e9:	0f 85 36 01 00 00    	jne    0x100df325
100df1ef:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100df1f2:	8d 41 ff             	lea    eax,[ecx-0x1]
100df1f5:	83 f8 03             	cmp    eax,0x3
100df1f8:	0f 87 27 01 00 00    	ja     0x100df325
100df1fe:	8d 41 ff             	lea    eax,[ecx-0x1]
100df201:	ff 24 85 7c f6 0d 10 	jmp    DWORD PTR [eax*4+0x100df67c]
100df208:	68 e4 9c 1c 10       	push   0x101c9ce4
100df20d:	56                   	push   esi
100df20e:	e8 4d 92 03 00       	call   0x10118460
100df213:	8b f0                	mov    esi,eax
100df215:	83 c4 08             	add    esp,0x8
100df218:	85 f6                	test   esi,esi
100df21a:	0f 84 05 01 00 00    	je     0x100df325
100df220:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100df223:	83 b8 48 02 00 00 00 	cmp    DWORD PTR [eax+0x248],0x0
100df22a:	0f 84 3d 04 00 00    	je     0x100df66d
100df230:	68 e4 9c 1c 10       	push   0x101c9ce4
100df235:	56                   	push   esi
100df236:	e8 25 92 03 00       	call   0x10118460
100df23b:	8b f0                	mov    esi,eax
100df23d:	83 c4 08             	add    esp,0x8
100df240:	85 f6                	test   esi,esi
100df242:	75 dc                	jne    0x100df220
100df244:	e9 dc 00 00 00       	jmp    0x100df325
100df249:	68 f4 9c 1c 10       	push   0x101c9cf4
100df24e:	57                   	push   edi
100df24f:	e8 0c 92 03 00       	call   0x10118460
100df254:	8b f8                	mov    edi,eax
100df256:	83 c4 08             	add    esp,0x8
100df259:	85 ff                	test   edi,edi
100df25b:	0f 84 c4 00 00 00    	je     0x100df325
100df261:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
100df265:	66 66 66 0f 1f 84 00 	data16 data16 nop WORD PTR [eax+eax*1+0x0]
100df26c:	00 00 00 00 
100df270:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100df273:	83 b8 48 02 00 00 00 	cmp    DWORD PTR [eax+0x248],0x0
100df27a:	0f 84 ed 03 00 00    	je     0x100df66d
100df280:	68 f4 9c 1c 10       	push   0x101c9cf4
100df285:	57                   	push   edi
100df286:	e8 d5 91 03 00       	call   0x10118460
100df28b:	8b f8                	mov    edi,eax
100df28d:	83 c4 08             	add    esp,0x8
100df290:	85 ff                	test   edi,edi
100df292:	75 dc                	jne    0x100df270
100df294:	e9 8c 00 00 00       	jmp    0x100df325
100df299:	68 04 9d 1c 10       	push   0x101c9d04
100df29e:	53                   	push   ebx
100df29f:	e8 bc 91 03 00       	call   0x10118460
100df2a4:	8b d8                	mov    ebx,eax
100df2a6:	83 c4 08             	add    esp,0x8
100df2a9:	85 db                	test   ebx,ebx
100df2ab:	0f 84 74 00 00 00    	je     0x100df325
100df2b1:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
100df2b5:	66 66 66 0f 1f 84 00 	data16 data16 nop WORD PTR [eax+eax*1+0x0]
100df2bc:	00 00 00 00 
100df2c0:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100df2c3:	83 b8 48 02 00 00 00 	cmp    DWORD PTR [eax+0x248],0x0
100df2ca:	0f 84 9d 03 00 00    	je     0x100df66d
100df2d0:	68 04 9d 1c 10       	push   0x101c9d04
100df2d5:	53                   	push   ebx
100df2d6:	e8 85 91 03 00       	call   0x10118460
100df2db:	8b d8                	mov    ebx,eax
100df2dd:	83 c4 08             	add    esp,0x8
100df2e0:	85 db                	test   ebx,ebx
100df2e2:	75 dc                	jne    0x100df2c0
100df2e4:	eb 3f                	jmp    0x100df325
100df2e6:	68 14 9d 1c 10       	push   0x101c9d14
100df2eb:	ff 75 f8             	push   DWORD PTR [ebp-0x8]
100df2ee:	e8 6d 91 03 00       	call   0x10118460
100df2f3:	83 c4 08             	add    esp,0x8
100df2f6:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
100df2f9:	85 c0                	test   eax,eax
100df2fb:	74 28                	je     0x100df325
100df2fd:	0f 1f 00             	nop    DWORD PTR [eax]
100df300:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
100df303:	83 b9 48 02 00 00 00 	cmp    DWORD PTR [ecx+0x248],0x0
100df30a:	0f 84 3e 01 00 00    	je     0x100df44e
100df310:	68 14 9d 1c 10       	push   0x101c9d14
100df315:	50                   	push   eax
100df316:	e8 45 91 03 00       	call   0x10118460
100df31b:	83 c4 08             	add    esp,0x8
100df31e:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
100df321:	85 c0                	test   eax,eax
100df323:	75 db                	jne    0x100df300
100df325:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100df32a:	ff 45 fc             	inc    DWORD PTR [ebp-0x4]
100df32d:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100df330:	3b 88 90 00 00 00    	cmp    ecx,DWORD PTR [eax+0x90]
100df336:	0f 8e 99 fe ff ff    	jle    0x100df1d5
100df33c:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100df342:	85 c9                	test   ecx,ecx
100df344:	0f 84 82 00 00 00    	je     0x100df3cc
100df34a:	8b 01                	mov    eax,DWORD PTR [ecx]
100df34c:	ff 50 2c             	call   DWORD PTR [eax+0x2c]
100df34f:	85 c0                	test   eax,eax
100df351:	0f 84 04 01 00 00    	je     0x100df45b
100df357:	68 10 b5 1d 10       	push   0x101db510
100df35c:	ff 35 14 67 22 10    	push   DWORD PTR ds:0x10226714
100df362:	e8 f9 90 03 00       	call   0x10118460
100df367:	8b f0                	mov    esi,eax
100df369:	83 c4 08             	add    esp,0x8
100df36c:	85 f6                	test   esi,esi
100df36e:	74 1f                	je     0x100df38f
100df370:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100df373:	8b 81 0c 02 00 00    	mov    eax,DWORD PTR [ecx+0x20c]
100df379:	85 c0                	test   eax,eax
100df37b:	74 12                	je     0x100df38f
100df37d:	50                   	push   eax
100df37e:	ff 15 60 30 22 10    	call   DWORD PTR ds:0x10223060
100df384:	83 c4 04             	add    esp,0x4
100df387:	85 c0                	test   eax,eax
100df389:	0f 85 b2 02 00 00    	jne    0x100df641
100df38f:	68 24 b5 1d 10       	push   0x101db524
100df394:	ff 35 14 67 22 10    	push   DWORD PTR ds:0x10226714
100df39a:	e8 c1 90 03 00       	call   0x10118460
100df39f:	8b f0                	mov    esi,eax
100df3a1:	83 c4 08             	add    esp,0x8
100df3a4:	85 f6                	test   esi,esi
100df3a6:	74 1f                	je     0x100df3c7
100df3a8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100df3ab:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100df3b1:	85 c0                	test   eax,eax
100df3b3:	74 12                	je     0x100df3c7
100df3b5:	50                   	push   eax
100df3b6:	ff 15 60 30 22 10    	call   DWORD PTR ds:0x10223060
100df3bc:	83 c4 04             	add    esp,0x4
100df3bf:	85 c0                	test   eax,eax
100df3c1:	0f 85 7a 02 00 00    	jne    0x100df641
100df3c7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100df3cc:	8b 48 10             	mov    ecx,DWORD PTR [eax+0x10]
100df3cf:	85 c9                	test   ecx,ecx
100df3d1:	0f 84 3a 02 00 00    	je     0x100df611
100df3d7:	8b 90 98 00 00 00    	mov    edx,DWORD PTR [eax+0x98]
100df3dd:	03 d1                	add    edx,ecx
100df3df:	8b ca                	mov    ecx,edx
100df3e1:	8d 71 01             	lea    esi,[ecx+0x1]
100df3e4:	8a 01                	mov    al,BYTE PTR [ecx]
100df3e6:	41                   	inc    ecx
100df3e7:	84 c0                	test   al,al
100df3e9:	75 f9                	jne    0x100df3e4
100df3eb:	2b ce                	sub    ecx,esi
100df3ed:	0f 84 1e 02 00 00    	je     0x100df611
100df3f3:	52                   	push   edx
100df3f4:	6a 00                	push   0x0
100df3f6:	e8 95 91 03 00       	call   0x10118590
100df3fb:	8b f0                	mov    esi,eax
100df3fd:	83 c4 08             	add    esp,0x8
100df400:	8b fe                	mov    edi,esi
100df402:	85 f6                	test   esi,esi
100df404:	74 1f                	je     0x100df425
100df406:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100df409:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100df40f:	85 c0                	test   eax,eax
100df411:	74 12                	je     0x100df425
100df413:	50                   	push   eax
100df414:	ff 15 60 30 22 10    	call   DWORD PTR ds:0x10223060
100df41a:	83 c4 04             	add    esp,0x4
100df41d:	85 c0                	test   eax,eax
100df41f:	0f 85 1c 02 00 00    	jne    0x100df641
100df425:	8b f7                	mov    esi,edi
100df427:	85 ff                	test   edi,edi
100df429:	0f 85 12 02 00 00    	jne    0x100df641
100df42f:	68 50 b5 1d 10       	push   0x101db550
100df434:	6a 04                	push   0x4
100df436:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100df43c:	6a 00                	push   0x0
100df43e:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
100df444:	83 c4 0c             	add    esp,0xc
100df447:	5f                   	pop    edi
100df448:	5e                   	pop    esi
100df449:	5b                   	pop    ebx
100df44a:	8b e5                	mov    esp,ebp
100df44c:	5d                   	pop    ebp
100df44d:	c3                   	ret
100df44e:	8b 81 0c 02 00 00    	mov    eax,DWORD PTR [ecx+0x20c]
100df454:	5f                   	pop    edi
100df455:	5e                   	pop    esi
100df456:	5b                   	pop    ebx
100df457:	8b e5                	mov    esp,ebp
100df459:	5d                   	pop    ebp
100df45a:	c3                   	ret
100df45b:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100df461:	85 c9                	test   ecx,ecx
100df463:	0f 84 5e ff ff ff    	je     0x100df3c7
100df469:	8b 01                	mov    eax,DWORD PTR [ecx]
100df46b:	ff 50 24             	call   DWORD PTR [eax+0x24]
100df46e:	85 c0                	test   eax,eax
100df470:	0f 84 51 ff ff ff    	je     0x100df3c7
100df476:	8b 35 14 67 22 10    	mov    esi,DWORD PTR ds:0x10226714
100df47c:	6a 05                	push   0x5
100df47e:	6a 01                	push   0x1
100df480:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100df486:	8b f8                	mov    edi,eax
100df488:	83 c4 08             	add    esp,0x8
100df48b:	85 ff                	test   edi,edi
100df48d:	7e 16                	jle    0x100df4a5
100df48f:	90                   	nop
100df490:	68 38 b5 1d 10       	push   0x101db538
100df495:	56                   	push   esi
100df496:	e8 c5 8f 03 00       	call   0x10118460
100df49b:	4f                   	dec    edi
100df49c:	83 c4 08             	add    esp,0x8
100df49f:	8b f0                	mov    esi,eax
100df4a1:	85 ff                	test   edi,edi
100df4a3:	7f eb                	jg     0x100df490
100df4a5:	85 f6                	test   esi,esi
100df4a7:	74 1b                	je     0x100df4c4
100df4a9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100df4ac:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100df4b2:	85 c0                	test   eax,eax
100df4b4:	74 0e                	je     0x100df4c4
100df4b6:	50                   	push   eax
100df4b7:	ff 15 60 30 22 10    	call   DWORD PTR ds:0x10223060
100df4bd:	83 c4 04             	add    esp,0x4
100df4c0:	85 c0                	test   eax,eax
100df4c2:	75 10                	jne    0x100df4d4
100df4c4:	68 38 b5 1d 10       	push   0x101db538
100df4c9:	56                   	push   esi
100df4ca:	e8 91 8f 03 00       	call   0x10118460
100df4cf:	83 c4 08             	add    esp,0x8
100df4d2:	8b f0                	mov    esi,eax
100df4d4:	8b fe                	mov    edi,esi
100df4d6:	85 f6                	test   esi,esi
100df4d8:	74 4e                	je     0x100df528
100df4da:	56                   	push   esi
100df4db:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100df4de:	e8 0d 5a 00 00       	call   0x100e4ef0
100df4e3:	83 c4 08             	add    esp,0x8
100df4e6:	85 c0                	test   eax,eax
100df4e8:	74 3e                	je     0x100df528
100df4ea:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100df4ed:	0f 57 c9             	xorps  xmm1,xmm1
100df4f0:	83 c1 08             	add    ecx,0x8
100df4f3:	f3 0f 10 01          	movss  xmm0,DWORD PTR [ecx]
100df4f7:	0f 2e c1             	ucomiss xmm0,xmm1
100df4fa:	9f                   	lahf
100df4fb:	f6 c4 44             	test   ah,0x44
100df4fe:	0f 8a 3d 01 00 00    	jp     0x100df641
100df504:	f3 0f 10 41 04       	movss  xmm0,DWORD PTR [ecx+0x4]
100df509:	0f 2e c1             	ucomiss xmm0,xmm1
100df50c:	9f                   	lahf
100df50d:	f6 c4 44             	test   ah,0x44
100df510:	0f 8a 2b 01 00 00    	jp     0x100df641
100df516:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
100df51b:	0f 2e c1             	ucomiss xmm0,xmm1
100df51e:	9f                   	lahf
100df51f:	f6 c4 44             	test   ah,0x44
100df522:	0f 8a 19 01 00 00    	jp     0x100df641
100df528:	68 38 b5 1d 10       	push   0x101db538
100df52d:	56                   	push   esi
100df52e:	e8 2d 8f 03 00       	call   0x10118460
100df533:	8b f0                	mov    esi,eax
100df535:	83 c4 08             	add    esp,0x8
100df538:	3b f7                	cmp    esi,edi
100df53a:	75 9a                	jne    0x100df4d6
100df53c:	85 f6                	test   esi,esi
100df53e:	0f 84 83 fe ff ff    	je     0x100df3c7
100df544:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100df547:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100df54d:	85 c0                	test   eax,eax
100df54f:	0f 84 72 fe ff ff    	je     0x100df3c7
100df555:	50                   	push   eax
100df556:	ff 15 60 30 22 10    	call   DWORD PTR ds:0x10223060
100df55c:	83 c4 04             	add    esp,0x4
100df55f:	85 c0                	test   eax,eax
100df561:	0f 84 60 fe ff ff    	je     0x100df3c7
100df567:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100df56a:	51                   	push   ecx
100df56b:	83 c0 08             	add    eax,0x8
100df56e:	c7 04 24 00 00 00 43 	mov    DWORD PTR [esp],0x43000000
100df575:	50                   	push   eax
100df576:	6a 00                	push   0x0
100df578:	e8 33 91 03 00       	call   0x101186b0
100df57d:	8b f8                	mov    edi,eax
100df57f:	83 c4 0c             	add    esp,0xc
100df582:	85 ff                	test   edi,edi
100df584:	0f 84 b7 00 00 00    	je     0x100df641
100df58a:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
100df590:	8b 17                	mov    edx,DWORD PTR [edi]
100df592:	8b cf                	mov    ecx,edi
100df594:	ff 92 d0 00 00 00    	call   DWORD PTR [edx+0xd0]
100df59a:	85 c0                	test   eax,eax
100df59c:	74 53                	je     0x100df5f1
100df59e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100df5a1:	8b 4d f4             	mov    ecx,DWORD PTR [ebp-0xc]
100df5a4:	39 88 0c 02 00 00    	cmp    DWORD PTR [eax+0x20c],ecx
100df5aa:	74 45                	je     0x100df5f1
100df5ac:	6a 00                	push   0x0
100df5ae:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
100df5b4:	83 c4 04             	add    esp,0x4
100df5b7:	85 c0                	test   eax,eax
100df5b9:	75 04                	jne    0x100df5bf
100df5bb:	33 db                	xor    ebx,ebx
100df5bd:	eb 06                	jmp    0x100df5c5
100df5bf:	8d 98 80 00 00 00    	lea    ebx,[eax+0x80]
100df5c5:	6a 00                	push   0x0
100df5c7:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
100df5cd:	83 c4 04             	add    esp,0x4
100df5d0:	85 c0                	test   eax,eax
100df5d2:	75 04                	jne    0x100df5d8
100df5d4:	33 c9                	xor    ecx,ecx
100df5d6:	eb 06                	jmp    0x100df5de
100df5d8:	8d 88 80 00 00 00    	lea    ecx,[eax+0x80]
100df5de:	8b 07                	mov    eax,DWORD PTR [edi]
100df5e0:	6a 00                	push   0x0
100df5e2:	51                   	push   ecx
100df5e3:	c7 04 24 00 00 96 43 	mov    DWORD PTR [esp],0x43960000
100df5ea:	53                   	push   ebx
100df5eb:	51                   	push   ecx
100df5ec:	8b cf                	mov    ecx,edi
100df5ee:	ff 50 64             	call   DWORD PTR [eax+0x64]
100df5f1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100df5f4:	51                   	push   ecx
100df5f5:	83 c0 08             	add    eax,0x8
100df5f8:	c7 04 24 00 00 00 43 	mov    DWORD PTR [esp],0x43000000
100df5ff:	50                   	push   eax
100df600:	57                   	push   edi
100df601:	e8 aa 90 03 00       	call   0x101186b0
100df606:	8b f8                	mov    edi,eax
100df608:	83 c4 0c             	add    esp,0xc
100df60b:	85 ff                	test   edi,edi
100df60d:	75 81                	jne    0x100df590
100df60f:	eb 30                	jmp    0x100df641
100df611:	68 24 b5 1d 10       	push   0x101db524
100df616:	6a 00                	push   0x0
100df618:	e8 43 8e 03 00       	call   0x10118460
100df61d:	8b f0                	mov    esi,eax
100df61f:	83 c4 08             	add    esp,0x8
100df622:	85 f6                	test   esi,esi
100df624:	0f 84 05 fe ff ff    	je     0x100df42f
100df62a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100df62d:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100df633:	85 c0                	test   eax,eax
100df635:	74 0a                	je     0x100df641
100df637:	50                   	push   eax
100df638:	ff 15 60 30 22 10    	call   DWORD PTR ds:0x10223060
100df63e:	83 c4 04             	add    esp,0x4
100df641:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100df644:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100df64a:	85 c0                	test   eax,eax
100df64c:	0f 84 dd fd ff ff    	je     0x100df42f
100df652:	50                   	push   eax
100df653:	ff 15 60 30 22 10    	call   DWORD PTR ds:0x10223060
100df659:	83 c4 04             	add    esp,0x4
100df65c:	85 c0                	test   eax,eax
100df65e:	0f 84 cb fd ff ff    	je     0x100df42f
100df664:	89 35 14 67 22 10    	mov    DWORD PTR ds:0x10226714,esi
100df66a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100df66d:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100df673:	5f                   	pop    edi
100df674:	5e                   	pop    esi
100df675:	5b                   	pop    ebx
100df676:	8b e5                	mov    esp,ebp
100df678:	5d                   	pop    ebp
100df679:	c3                   	ret
