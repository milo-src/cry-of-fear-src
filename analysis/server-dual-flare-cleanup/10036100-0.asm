
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10036100 <.text+0x35100>:
10036100:	55                   	push   ebp
10036101:	8b ec                	mov    ebp,esp
10036103:	83 ec 08             	sub    esp,0x8
10036106:	56                   	push   esi
10036107:	8b f1                	mov    esi,ecx
10036109:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003610f:	85 c9                	test   ecx,ecx
10036111:	0f 84 1e 04 00 00    	je     0x10036535
10036117:	53                   	push   ebx
10036118:	6a 0d                	push   0xd
1003611a:	e8 f1 a1 0a 00       	call   0x100e0310
1003611f:	8b d8                	mov    ebx,eax
10036121:	85 db                	test   ebx,ebx
10036123:	0f 84 0b 04 00 00    	je     0x10036534
10036129:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003612f:	57                   	push   edi
10036130:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10036133:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10036139:	6a 00                	push   0x0
1003613b:	ff 35 60 66 22 10    	push   DWORD PTR ds:0x10226660
10036141:	6a 08                	push   0x8
10036143:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10036149:	6a 00                	push   0x0
1003614b:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10036151:	83 c4 14             	add    esp,0x14
10036154:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003615a:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1003615d:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
10036164:	00 00 00 
10036167:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1003616d:	8b 83 dc 01 00 00    	mov    eax,DWORD PTR [ebx+0x1dc]
10036173:	83 bc 87 40 25 00 00 	cmp    DWORD PTR [edi+eax*4+0x2540],0x1
1003617a:	01 
1003617b:	7c 60                	jl     0x100361dd
1003617d:	80 bb fa 01 00 00 00 	cmp    BYTE PTR [ebx+0x1fa],0x0
10036184:	0f 85 a9 03 00 00    	jne    0x10036533
1003618a:	8b 06                	mov    eax,DWORD PTR [esi]
1003618c:	51                   	push   ecx
1003618d:	8b ce                	mov    ecx,esi
1003618f:	c7 46 78 b0 1b 03 10 	mov    DWORD PTR [esi+0x78],0x10031bb0
10036196:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
1003619d:	ff 50 08             	call   DWORD PTR [eax+0x8]
100361a0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100361a5:	5f                   	pop    edi
100361a6:	5b                   	pop    ebx
100361a7:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100361ab:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100361b1:	0f 5a c0             	cvtps2pd xmm0,xmm0
100361b4:	f2 0f 58 05 88 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e88
100361bb:	10 
100361bc:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100361c0:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
100361c7:	00 
100361c8:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
100361cf:	00 
100361d0:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
100361d7:	00 
100361d8:	5e                   	pop    esi
100361d9:	8b e5                	mov    esp,ebp
100361db:	5d                   	pop    ebp
100361dc:	c3                   	ret
100361dd:	8b 87 34 25 00 00    	mov    eax,DWORD PTR [edi+0x2534]
100361e3:	85 c0                	test   eax,eax
100361e5:	0f 84 88 00 00 00    	je     0x10036273
100361eb:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100361ee:	ba b8 8a 1a 10       	mov    edx,0x101a8ab8
100361f3:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
100361f9:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100361ff:	f7 d9                	neg    ecx
10036201:	1b c9                	sbb    ecx,ecx
10036203:	23 c8                	and    ecx,eax
10036205:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003620a:	8b 09                	mov    ecx,DWORD PTR [ecx]
1003620c:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10036212:	8a 01                	mov    al,BYTE PTR [ecx]
10036214:	3a 02                	cmp    al,BYTE PTR [edx]
10036216:	75 1a                	jne    0x10036232
10036218:	84 c0                	test   al,al
1003621a:	74 12                	je     0x1003622e
1003621c:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
1003621f:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
10036222:	75 0e                	jne    0x10036232
10036224:	83 c1 02             	add    ecx,0x2
10036227:	83 c2 02             	add    edx,0x2
1003622a:	84 c0                	test   al,al
1003622c:	75 e4                	jne    0x10036212
1003622e:	33 c0                	xor    eax,eax
10036230:	eb 05                	jmp    0x10036237
10036232:	1b c0                	sbb    eax,eax
10036234:	83 c8 01             	or     eax,0x1
10036237:	85 c0                	test   eax,eax
10036239:	75 2d                	jne    0x10036268
1003623b:	8b 86 04 02 00 00    	mov    eax,DWORD PTR [esi+0x204]
10036241:	85 c0                	test   eax,eax
10036243:	74 23                	je     0x10036268
10036245:	83 f8 0d             	cmp    eax,0xd
10036248:	74 1e                	je     0x10036268
1003624a:	50                   	push   eax
1003624b:	8b cf                	mov    ecx,edi
1003624d:	e8 be a0 0a 00       	call   0x100e0310
10036252:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
10036258:	85 c0                	test   eax,eax
1003625a:	74 0c                	je     0x10036268
1003625c:	89 87 34 25 00 00    	mov    DWORD PTR [edi+0x2534],eax
10036262:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
10036268:	6a 01                	push   0x1
1003626a:	8b cf                	mov    ecx,edi
1003626c:	e8 af b9 0b 00       	call   0x100f1c20
10036271:	eb 36                	jmp    0x100362a9
10036273:	68 50 de 1a 10       	push   0x101ade50
10036278:	8b cf                	mov    ecx,edi
1003627a:	e8 01 c1 0a 00       	call   0x100e2380
1003627f:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10036285:	85 c0                	test   eax,eax
10036287:	74 0c                	je     0x10036295
10036289:	68 50 de 1a 10       	push   0x101ade50
1003628e:	e8 bd b7 0b 00       	call   0x100f1a50
10036293:	eb 14                	jmp    0x100362a9
10036295:	e8 96 c2 0a 00       	call   0x100e2530
1003629a:	85 c0                	test   eax,eax
1003629c:	74 0b                	je     0x100362a9
1003629e:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100362a4:	e8 47 bb 0b 00       	call   0x100f1df0
100362a9:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
100362af:	85 ff                	test   edi,edi
100362b1:	0f 84 68 02 00 00    	je     0x1003651f
100362b7:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100362ba:	8d 97 4c 20 00 00    	lea    edx,[edi+0x204c]
100362c0:	89 55 f8             	mov    DWORD PTR [ebp-0x8],edx
100362c3:	8b 08                	mov    ecx,DWORD PTR [eax]
100362c5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100362ca:	89 4d fc             	mov    DWORD PTR [ebp-0x4],ecx
100362cd:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100362d3:	03 c1                	add    eax,ecx
100362d5:	8b ca                	mov    ecx,edx
100362d7:	8a 11                	mov    dl,BYTE PTR [ecx]
100362d9:	3a 10                	cmp    dl,BYTE PTR [eax]
100362db:	75 1a                	jne    0x100362f7
100362dd:	84 d2                	test   dl,dl
100362df:	74 12                	je     0x100362f3
100362e1:	8a 51 01             	mov    dl,BYTE PTR [ecx+0x1]
100362e4:	3a 50 01             	cmp    dl,BYTE PTR [eax+0x1]
100362e7:	75 0e                	jne    0x100362f7
100362e9:	83 c1 02             	add    ecx,0x2
100362ec:	83 c0 02             	add    eax,0x2
100362ef:	84 d2                	test   dl,dl
100362f1:	75 e4                	jne    0x100362d7
100362f3:	33 c0                	xor    eax,eax
100362f5:	eb 05                	jmp    0x100362fc
100362f7:	1b c0                	sbb    eax,eax
100362f9:	83 c8 01             	or     eax,0x1
100362fc:	85 c0                	test   eax,eax
100362fe:	75 5c                	jne    0x1003635c
10036300:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
10036303:	c6 00 00             	mov    BYTE PTR [eax],0x0
10036306:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003630c:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003630f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10036315:	6a 00                	push   0x0
10036317:	ff 35 34 66 22 10    	push   DWORD PTR ds:0x10226634
1003631d:	6a 01                	push   0x1
1003631f:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10036325:	6a 01                	push   0x1
10036327:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003632d:	6a 00                	push   0x0
1003632f:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10036335:	83 c4 18             	add    esp,0x18
10036338:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003633e:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10036344:	c7 80 dc 03 00 00 00 	mov    DWORD PTR [eax+0x3dc],0x0
1003634b:	00 00 00 
1003634e:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10036351:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
10036357:	8b 00                	mov    eax,DWORD PTR [eax]
10036359:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1003635c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10036361:	8d 8f cc 20 00 00    	lea    ecx,[edi+0x20cc]
10036367:	89 4d f8             	mov    DWORD PTR [ebp-0x8],ecx
1003636a:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10036370:	03 45 fc             	add    eax,DWORD PTR [ebp-0x4]
10036373:	8a 11                	mov    dl,BYTE PTR [ecx]
10036375:	3a 10                	cmp    dl,BYTE PTR [eax]
10036377:	75 1a                	jne    0x10036393
10036379:	84 d2                	test   dl,dl
1003637b:	74 12                	je     0x1003638f
1003637d:	8a 51 01             	mov    dl,BYTE PTR [ecx+0x1]
10036380:	3a 50 01             	cmp    dl,BYTE PTR [eax+0x1]
10036383:	75 0e                	jne    0x10036393
10036385:	83 c1 02             	add    ecx,0x2
10036388:	83 c0 02             	add    eax,0x2
1003638b:	84 d2                	test   dl,dl
1003638d:	75 e4                	jne    0x10036373
1003638f:	33 c0                	xor    eax,eax
10036391:	eb 05                	jmp    0x10036398
10036393:	1b c0                	sbb    eax,eax
10036395:	83 c8 01             	or     eax,0x1
10036398:	85 c0                	test   eax,eax
1003639a:	75 5c                	jne    0x100363f8
1003639c:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
1003639f:	c6 00 00             	mov    BYTE PTR [eax],0x0
100363a2:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100363a8:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100363ab:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100363b1:	6a 00                	push   0x0
100363b3:	ff 35 34 66 22 10    	push   DWORD PTR ds:0x10226634
100363b9:	6a 01                	push   0x1
100363bb:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100363c1:	6a 02                	push   0x2
100363c3:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100363c9:	6a 00                	push   0x0
100363cb:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100363d1:	83 c4 18             	add    esp,0x18
100363d4:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100363da:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100363e0:	c7 80 e0 03 00 00 00 	mov    DWORD PTR [eax+0x3e0],0x0
100363e7:	00 00 00 
100363ea:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100363ed:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
100363f3:	8b 00                	mov    eax,DWORD PTR [eax]
100363f5:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100363f8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100363fd:	8d 8f 4c 21 00 00    	lea    ecx,[edi+0x214c]
10036403:	89 4d f8             	mov    DWORD PTR [ebp-0x8],ecx
10036406:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1003640c:	03 45 fc             	add    eax,DWORD PTR [ebp-0x4]
1003640f:	90                   	nop
10036410:	8a 11                	mov    dl,BYTE PTR [ecx]
10036412:	3a 10                	cmp    dl,BYTE PTR [eax]
10036414:	75 1a                	jne    0x10036430
10036416:	84 d2                	test   dl,dl
10036418:	74 12                	je     0x1003642c
1003641a:	8a 51 01             	mov    dl,BYTE PTR [ecx+0x1]
1003641d:	3a 50 01             	cmp    dl,BYTE PTR [eax+0x1]
10036420:	75 0e                	jne    0x10036430
10036422:	83 c1 02             	add    ecx,0x2
10036425:	83 c0 02             	add    eax,0x2
10036428:	84 d2                	test   dl,dl
1003642a:	75 e4                	jne    0x10036410
1003642c:	33 c0                	xor    eax,eax
1003642e:	eb 05                	jmp    0x10036435
10036430:	1b c0                	sbb    eax,eax
10036432:	83 c8 01             	or     eax,0x1
10036435:	85 c0                	test   eax,eax
10036437:	75 54                	jne    0x1003648d
10036439:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
1003643c:	c6 00 00             	mov    BYTE PTR [eax],0x0
1003643f:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10036445:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10036448:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003644e:	6a 00                	push   0x0
10036450:	ff 35 34 66 22 10    	push   DWORD PTR ds:0x10226634
10036456:	6a 01                	push   0x1
10036458:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003645e:	6a 03                	push   0x3
10036460:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10036466:	6a 00                	push   0x0
10036468:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003646e:	83 c4 18             	add    esp,0x18
10036471:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10036477:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003647d:	c7 80 e4 03 00 00 00 	mov    DWORD PTR [eax+0x3e4],0x0
10036484:	00 00 00 
10036487:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1003648d:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
10036490:	8b 83 68 01 00 00    	mov    eax,DWORD PTR [ebx+0x168]
10036496:	6a 01                	push   0x1
10036498:	8b 8a 6c 01 00 00    	mov    ecx,DWORD PTR [edx+0x16c]
1003649e:	0f b3 c1             	btr    ecx,eax
100364a1:	89 8a 6c 01 00 00    	mov    DWORD PTR [edx+0x16c],ecx
100364a7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100364ac:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100364b2:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100364b8:	03 83 10 01 00 00    	add    eax,DWORD PTR [ebx+0x110]
100364be:	50                   	push   eax
100364bf:	e8 7c bd 0a 00       	call   0x100e2240
100364c4:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100364ca:	53                   	push   ebx
100364cb:	8b 01                	mov    eax,DWORD PTR [ecx]
100364cd:	ff 90 90 00 00 00    	call   DWORD PTR [eax+0x90]
100364d3:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100364d9:	6a 01                	push   0x1
100364db:	8b 50 04             	mov    edx,DWORD PTR [eax+0x4]
100364de:	8b 86 68 01 00 00    	mov    eax,DWORD PTR [esi+0x168]
100364e4:	8b 8a 6c 01 00 00    	mov    ecx,DWORD PTR [edx+0x16c]
100364ea:	0f b3 c1             	btr    ecx,eax
100364ed:	89 8a 6c 01 00 00    	mov    DWORD PTR [edx+0x16c],ecx
100364f3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100364f8:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100364fe:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10036504:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
1003650a:	50                   	push   eax
1003650b:	e8 30 bd 0a 00       	call   0x100e2240
10036510:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10036516:	56                   	push   esi
10036517:	8b 01                	mov    eax,DWORD PTR [ecx]
10036519:	ff 90 90 00 00 00    	call   DWORD PTR [eax+0x90]
1003651f:	8b 03                	mov    eax,DWORD PTR [ebx]
10036521:	8b cb                	mov    ecx,ebx
10036523:	ff 90 60 01 00 00    	call   DWORD PTR [eax+0x160]
10036529:	8b 06                	mov    eax,DWORD PTR [esi]
1003652b:	8b ce                	mov    ecx,esi
1003652d:	ff 90 60 01 00 00    	call   DWORD PTR [eax+0x160]
10036533:	5f                   	pop    edi
10036534:	5b                   	pop    ebx
10036535:	5e                   	pop    esi
10036536:	8b e5                	mov    esp,ebp
10036538:	5d                   	pop    ebp
10036539:	c3                   	ret
