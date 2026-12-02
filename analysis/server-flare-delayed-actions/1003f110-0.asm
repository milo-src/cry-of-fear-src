
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003f110 <.text+0x3e110>:
1003f110:	55                   	push   ebp
1003f111:	8b ec                	mov    ebp,esp
1003f113:	83 ec 08             	sub    esp,0x8
1003f116:	56                   	push   esi
1003f117:	8b f1                	mov    esi,ecx
1003f119:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003f11f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003f122:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003f128:	6a 00                	push   0x0
1003f12a:	ff 35 60 66 22 10    	push   DWORD PTR ds:0x10226660
1003f130:	6a 08                	push   0x8
1003f132:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003f138:	6a 00                	push   0x0
1003f13a:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003f140:	83 c4 14             	add    esp,0x14
1003f143:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003f149:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003f14c:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
1003f153:	00 00 00 
1003f156:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003f15c:	8b 86 dc 01 00 00    	mov    eax,DWORD PTR [esi+0x1dc]
1003f162:	83 bc 81 40 25 00 00 	cmp    DWORD PTR [ecx+eax*4+0x2540],0x1
1003f169:	01 
1003f16a:	7c 66                	jl     0x1003f1d2
1003f16c:	80 be fa 01 00 00 00 	cmp    BYTE PTR [esi+0x1fa],0x0
1003f173:	0f 85 e6 02 00 00    	jne    0x1003f45f
1003f179:	8b 06                	mov    eax,DWORD PTR [esi]
1003f17b:	51                   	push   ecx
1003f17c:	8b ce                	mov    ecx,esi
1003f17e:	c7 46 78 10 eb 03 10 	mov    DWORD PTR [esi+0x78],0x1003eb10
1003f185:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
1003f18c:	ff 50 08             	call   DWORD PTR [eax+0x8]
1003f18f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003f194:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003f198:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003f19e:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003f1a1:	f2 0f 58 05 88 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e88
1003f1a8:	10 
1003f1a9:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003f1ad:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
1003f1b4:	00 
1003f1b5:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1003f1bc:	00 
1003f1bd:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1003f1c4:	00 
1003f1c5:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003f1cc:	00 
1003f1cd:	5e                   	pop    esi
1003f1ce:	8b e5                	mov    esp,ebp
1003f1d0:	5d                   	pop    ebp
1003f1d1:	c3                   	ret
1003f1d2:	83 b9 34 25 00 00 00 	cmp    DWORD PTR [ecx+0x2534],0x0
1003f1d9:	74 09                	je     0x1003f1e4
1003f1db:	6a 01                	push   0x1
1003f1dd:	e8 3e 2a 0b 00       	call   0x100f1c20
1003f1e2:	eb 34                	jmp    0x1003f218
1003f1e4:	68 50 de 1a 10       	push   0x101ade50
1003f1e9:	e8 92 31 0a 00       	call   0x100e2380
1003f1ee:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003f1f4:	85 c0                	test   eax,eax
1003f1f6:	74 0c                	je     0x1003f204
1003f1f8:	68 50 de 1a 10       	push   0x101ade50
1003f1fd:	e8 4e 28 0b 00       	call   0x100f1a50
1003f202:	eb 14                	jmp    0x1003f218
1003f204:	e8 27 33 0a 00       	call   0x100e2530
1003f209:	85 c0                	test   eax,eax
1003f20b:	74 0b                	je     0x1003f218
1003f20d:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003f213:	e8 d8 2b 0b 00       	call   0x100f1df0
1003f218:	57                   	push   edi
1003f219:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1003f21f:	85 ff                	test   edi,edi
1003f221:	0f 84 2d 02 00 00    	je     0x1003f454
1003f227:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003f22a:	8d 97 4c 20 00 00    	lea    edx,[edi+0x204c]
1003f230:	53                   	push   ebx
1003f231:	8b 1d 88 31 22 10    	mov    ebx,DWORD PTR ds:0x10223188
1003f237:	89 55 f8             	mov    DWORD PTR [ebp-0x8],edx
1003f23a:	8b 08                	mov    ecx,DWORD PTR [eax]
1003f23c:	89 4d fc             	mov    DWORD PTR [ebp-0x4],ecx
1003f23f:	8b 83 98 00 00 00    	mov    eax,DWORD PTR [ebx+0x98]
1003f245:	03 c1                	add    eax,ecx
1003f247:	8b ca                	mov    ecx,edx
1003f249:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
1003f250:	8a 11                	mov    dl,BYTE PTR [ecx]
1003f252:	3a 10                	cmp    dl,BYTE PTR [eax]
1003f254:	75 1a                	jne    0x1003f270
1003f256:	84 d2                	test   dl,dl
1003f258:	74 12                	je     0x1003f26c
1003f25a:	8a 51 01             	mov    dl,BYTE PTR [ecx+0x1]
1003f25d:	3a 50 01             	cmp    dl,BYTE PTR [eax+0x1]
1003f260:	75 0e                	jne    0x1003f270
1003f262:	83 c1 02             	add    ecx,0x2
1003f265:	83 c0 02             	add    eax,0x2
1003f268:	84 d2                	test   dl,dl
1003f26a:	75 e4                	jne    0x1003f250
1003f26c:	33 c0                	xor    eax,eax
1003f26e:	eb 05                	jmp    0x1003f275
1003f270:	1b c0                	sbb    eax,eax
1003f272:	83 c8 01             	or     eax,0x1
1003f275:	85 c0                	test   eax,eax
1003f277:	75 62                	jne    0x1003f2db
1003f279:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
1003f27c:	c6 00 00             	mov    BYTE PTR [eax],0x0
1003f27f:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003f285:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003f288:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003f28e:	6a 00                	push   0x0
1003f290:	ff 35 34 66 22 10    	push   DWORD PTR ds:0x10226634
1003f296:	6a 01                	push   0x1
1003f298:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003f29e:	6a 01                	push   0x1
1003f2a0:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003f2a6:	6a 00                	push   0x0
1003f2a8:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003f2ae:	83 c4 18             	add    esp,0x18
1003f2b1:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003f2b7:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003f2bd:	c7 80 dc 03 00 00 00 	mov    DWORD PTR [eax+0x3dc],0x0
1003f2c4:	00 00 00 
1003f2c7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003f2ca:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1003f2d0:	8b 1d 88 31 22 10    	mov    ebx,DWORD PTR ds:0x10223188
1003f2d6:	8b 00                	mov    eax,DWORD PTR [eax]
1003f2d8:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1003f2db:	8b 83 98 00 00 00    	mov    eax,DWORD PTR [ebx+0x98]
1003f2e1:	8d 8f cc 20 00 00    	lea    ecx,[edi+0x20cc]
1003f2e7:	03 45 fc             	add    eax,DWORD PTR [ebp-0x4]
1003f2ea:	89 4d f8             	mov    DWORD PTR [ebp-0x8],ecx
1003f2ed:	0f 1f 00             	nop    DWORD PTR [eax]
1003f2f0:	8a 11                	mov    dl,BYTE PTR [ecx]
1003f2f2:	3a 10                	cmp    dl,BYTE PTR [eax]
1003f2f4:	75 1a                	jne    0x1003f310
1003f2f6:	84 d2                	test   dl,dl
1003f2f8:	74 12                	je     0x1003f30c
1003f2fa:	8a 51 01             	mov    dl,BYTE PTR [ecx+0x1]
1003f2fd:	3a 50 01             	cmp    dl,BYTE PTR [eax+0x1]
1003f300:	75 0e                	jne    0x1003f310
1003f302:	83 c1 02             	add    ecx,0x2
1003f305:	83 c0 02             	add    eax,0x2
1003f308:	84 d2                	test   dl,dl
1003f30a:	75 e4                	jne    0x1003f2f0
1003f30c:	33 c0                	xor    eax,eax
1003f30e:	eb 05                	jmp    0x1003f315
1003f310:	1b c0                	sbb    eax,eax
1003f312:	83 c8 01             	or     eax,0x1
1003f315:	85 c0                	test   eax,eax
1003f317:	75 5c                	jne    0x1003f375
1003f319:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
1003f31c:	c6 00 00             	mov    BYTE PTR [eax],0x0
1003f31f:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003f325:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003f328:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003f32e:	6a 00                	push   0x0
1003f330:	ff 35 34 66 22 10    	push   DWORD PTR ds:0x10226634
1003f336:	6a 01                	push   0x1
1003f338:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003f33e:	6a 02                	push   0x2
1003f340:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003f346:	6a 00                	push   0x0
1003f348:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003f34e:	83 c4 18             	add    esp,0x18
1003f351:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003f357:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003f35d:	c7 80 e0 03 00 00 00 	mov    DWORD PTR [eax+0x3e0],0x0
1003f364:	00 00 00 
1003f367:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003f36a:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1003f370:	8b 00                	mov    eax,DWORD PTR [eax]
1003f372:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1003f375:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003f37a:	8d 8f 4c 21 00 00    	lea    ecx,[edi+0x214c]
1003f380:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1003f386:	03 45 fc             	add    eax,DWORD PTR [ebp-0x4]
1003f389:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
1003f390:	8a 11                	mov    dl,BYTE PTR [ecx]
1003f392:	3a 10                	cmp    dl,BYTE PTR [eax]
1003f394:	75 1a                	jne    0x1003f3b0
1003f396:	84 d2                	test   dl,dl
1003f398:	74 12                	je     0x1003f3ac
1003f39a:	8a 51 01             	mov    dl,BYTE PTR [ecx+0x1]
1003f39d:	3a 50 01             	cmp    dl,BYTE PTR [eax+0x1]
1003f3a0:	75 0e                	jne    0x1003f3b0
1003f3a2:	83 c1 02             	add    ecx,0x2
1003f3a5:	83 c0 02             	add    eax,0x2
1003f3a8:	84 d2                	test   dl,dl
1003f3aa:	75 e4                	jne    0x1003f390
1003f3ac:	33 c0                	xor    eax,eax
1003f3ae:	eb 05                	jmp    0x1003f3b5
1003f3b0:	1b c0                	sbb    eax,eax
1003f3b2:	83 c8 01             	or     eax,0x1
1003f3b5:	85 c0                	test   eax,eax
1003f3b7:	75 54                	jne    0x1003f40d
1003f3b9:	88 87 4c 21 00 00    	mov    BYTE PTR [edi+0x214c],al
1003f3bf:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003f3c5:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003f3c8:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003f3ce:	6a 00                	push   0x0
1003f3d0:	ff 35 34 66 22 10    	push   DWORD PTR ds:0x10226634
1003f3d6:	6a 01                	push   0x1
1003f3d8:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003f3de:	6a 03                	push   0x3
1003f3e0:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003f3e6:	6a 00                	push   0x0
1003f3e8:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003f3ee:	83 c4 18             	add    esp,0x18
1003f3f1:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003f3f7:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003f3fd:	c7 80 e4 03 00 00 00 	mov    DWORD PTR [eax+0x3e4],0x0
1003f404:	00 00 00 
1003f407:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1003f40d:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
1003f410:	8b 86 68 01 00 00    	mov    eax,DWORD PTR [esi+0x168]
1003f416:	6a 01                	push   0x1
1003f418:	8b 8a 6c 01 00 00    	mov    ecx,DWORD PTR [edx+0x16c]
1003f41e:	0f b3 c1             	btr    ecx,eax
1003f421:	89 8a 6c 01 00 00    	mov    DWORD PTR [edx+0x16c],ecx
1003f427:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003f42c:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003f432:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1003f438:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
1003f43e:	50                   	push   eax
1003f43f:	e8 fc 2d 0a 00       	call   0x100e2240
1003f444:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003f44a:	56                   	push   esi
1003f44b:	8b 01                	mov    eax,DWORD PTR [ecx]
1003f44d:	ff 90 90 00 00 00    	call   DWORD PTR [eax+0x90]
1003f453:	5b                   	pop    ebx
1003f454:	8b 06                	mov    eax,DWORD PTR [esi]
1003f456:	8b ce                	mov    ecx,esi
1003f458:	ff 90 60 01 00 00    	call   DWORD PTR [eax+0x160]
1003f45e:	5f                   	pop    edi
1003f45f:	5e                   	pop    esi
1003f460:	8b e5                	mov    esp,ebp
1003f462:	5d                   	pop    ebp
1003f463:	c3                   	ret
