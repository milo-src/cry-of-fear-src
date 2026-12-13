
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007b110 <.text+0x7a110>:
1007b110:	55                   	push   ebp
1007b111:	8b ec                	mov    ebp,esp
1007b113:	81 ec 90 00 00 00    	sub    esp,0x90
1007b119:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007b11e:	57                   	push   edi
1007b11f:	8b f9                	mov    edi,ecx
1007b121:	89 7d fc             	mov    DWORD PTR [ebp-0x4],edi
1007b124:	f3 0f 10 87 d0 01 00 	movss  xmm0,DWORD PTR [edi+0x1d0]
1007b12b:	00 
1007b12c:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
1007b12f:	0f 87 37 02 00 00    	ja     0x1007b36c
1007b135:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1007b13b:	85 c9                	test   ecx,ecx
1007b13d:	74 0d                	je     0x1007b14c
1007b13f:	8b 01                	mov    eax,DWORD PTR [ecx]
1007b141:	ff 50 20             	call   DWORD PTR [eax+0x20]
1007b144:	85 c0                	test   eax,eax
1007b146:	0f 84 20 02 00 00    	je     0x1007b36c
1007b14c:	8b 97 60 01 00 00    	mov    edx,DWORD PTR [edi+0x160]
1007b152:	c7 87 f8 01 00 00 00 	mov    DWORD PTR [edi+0x1f8],0x0
1007b159:	00 00 00 
1007b15c:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
1007b162:	53                   	push   ebx
1007b163:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
1007b166:	56                   	push   esi
1007b167:	f3 0f 10 90 7c 01 00 	movss  xmm2,DWORD PTR [eax+0x17c]
1007b16e:	00 
1007b16f:	f3 0f 10 88 80 01 00 	movss  xmm1,DWORD PTR [eax+0x180]
1007b176:	00 
1007b177:	f3 0f 10 80 78 01 00 	movss  xmm0,DWORD PTR [eax+0x178]
1007b17e:	00 
1007b17f:	f3 0f 58 40 08       	addss  xmm0,DWORD PTR [eax+0x8]
1007b184:	f3 0f 58 48 10       	addss  xmm1,DWORD PTR [eax+0x10]
1007b189:	f3 0f 58 50 0c       	addss  xmm2,DWORD PTR [eax+0xc]
1007b18e:	f3 0f 11 45 e0       	movss  DWORD PTR [ebp-0x20],xmm0
1007b193:	f3 0f 11 4d e8       	movss  DWORD PTR [ebp-0x18],xmm1
1007b198:	f3 0f 11 55 e4       	movss  DWORD PTR [ebp-0x1c],xmm2
1007b19d:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
1007b1a0:	f3 0f 10 41 30       	movss  xmm0,DWORD PTR [ecx+0x30]
1007b1a5:	f3 0f 10 15 bc fe 1a 	movss  xmm2,DWORD PTR ds:0x101afebc
1007b1ac:	10 
1007b1ad:	f3 0f 10 79 2c       	movss  xmm7,DWORD PTR [ecx+0x2c]
1007b1b2:	f3 0f 10 48 08       	movss  xmm1,DWORD PTR [eax+0x8]
1007b1b7:	f3 0f 58 88 78 01 00 	addss  xmm1,DWORD PTR [eax+0x178]
1007b1be:	00 
1007b1bf:	f3 0f 10 98 7c 01 00 	movss  xmm3,DWORD PTR [eax+0x17c]
1007b1c6:	00 
1007b1c7:	f3 0f 10 68 0c       	movss  xmm5,DWORD PTR [eax+0xc]
1007b1cc:	f3 0f 10 a0 80 01 00 	movss  xmm4,DWORD PTR [eax+0x180]
1007b1d3:	00 
1007b1d4:	f3 0f 58 eb          	addss  xmm5,xmm3
1007b1d8:	f3 0f 10 70 10       	movss  xmm6,DWORD PTR [eax+0x10]
1007b1dd:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
1007b1e2:	f3 0f 58 f4          	addss  xmm6,xmm4
1007b1e6:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
1007b1eb:	f3 0f 59 c2          	mulss  xmm0,xmm2
1007b1ef:	f3 0f 59 fa          	mulss  xmm7,xmm2
1007b1f3:	f3 0f 58 c8          	addss  xmm1,xmm0
1007b1f7:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
1007b1fc:	f3 0f 59 c2          	mulss  xmm0,xmm2
1007b200:	f3 0f 58 ef          	addss  xmm5,xmm7
1007b204:	f3 0f 58 f0          	addss  xmm6,xmm0
1007b208:	f3 0f 11 4d ec       	movss  DWORD PTR [ebp-0x14],xmm1
1007b20d:	f3 0f 11 6d f0       	movss  DWORD PTR [ebp-0x10],xmm5
1007b212:	f3 0f 11 75 f4       	movss  DWORD PTR [ebp-0xc],xmm6
1007b217:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
1007b21a:	83 c0 50             	add    eax,0x50
1007b21d:	50                   	push   eax
1007b21e:	e8 fd e0 09 00       	call   0x10119320
1007b223:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1007b229:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007b22c:	83 c0 74             	add    eax,0x74
1007b22f:	50                   	push   eax
1007b230:	e8 eb e0 09 00       	call   0x10119320
1007b235:	8d 45 a8             	lea    eax,[ebp-0x58]
1007b238:	50                   	push   eax
1007b239:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1007b23f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007b242:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007b248:	8d 45 ec             	lea    eax,[ebp-0x14]
1007b24b:	6a 00                	push   0x0
1007b24d:	50                   	push   eax
1007b24e:	8d 45 e0             	lea    eax,[ebp-0x20]
1007b251:	50                   	push   eax
1007b252:	e8 a9 f5 09 00       	call   0x1011a800
1007b257:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1007b25d:	83 c4 1c             	add    esp,0x1c
1007b260:	33 db                	xor    ebx,ebx
1007b262:	85 c9                	test   ecx,ecx
1007b264:	0f 84 99 00 00 00    	je     0x1007b303
1007b26a:	8b 01                	mov    eax,DWORD PTR [ecx]
1007b26c:	ff 50 20             	call   DWORD PTR [eax+0x20]
1007b26f:	85 c0                	test   eax,eax
1007b271:	0f 84 8c 00 00 00    	je     0x1007b303
1007b277:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007b27c:	83 b8 90 00 00 00 01 	cmp    DWORD PTR [eax+0x90],0x1
1007b283:	7c 7e                	jl     0x1007b303
1007b285:	bf 01 00 00 00       	mov    edi,0x1
1007b28a:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
1007b290:	57                   	push   edi
1007b291:	e8 ea e3 09 00       	call   0x10119680
1007b296:	8b f0                	mov    esi,eax
1007b298:	83 c4 04             	add    esp,0x4
1007b29b:	85 f6                	test   esi,esi
1007b29d:	74 53                	je     0x1007b2f2
1007b29f:	8b 16                	mov    edx,DWORD PTR [esi]
1007b2a1:	8b ce                	mov    ecx,esi
1007b2a3:	ff 92 bc 00 00 00    	call   DWORD PTR [edx+0xbc]
1007b2a9:	85 c0                	test   eax,eax
1007b2ab:	74 45                	je     0x1007b2f2
1007b2ad:	8d 85 70 ff ff ff    	lea    eax,[ebp-0x90]
1007b2b3:	50                   	push   eax
1007b2b4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007b2b7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007b2bd:	8d 45 ec             	lea    eax,[ebp-0x14]
1007b2c0:	6a 03                	push   0x3
1007b2c2:	50                   	push   eax
1007b2c3:	8d 45 e0             	lea    eax,[ebp-0x20]
1007b2c6:	50                   	push   eax
1007b2c7:	e8 94 f5 09 00       	call   0x1011a860
1007b2cc:	83 c4 14             	add    esp,0x14
1007b2cf:	83 7d a0 00          	cmp    DWORD PTR [ebp-0x60],0x0
1007b2d3:	74 1d                	je     0x1007b2f2
1007b2d5:	8b 45 d8             	mov    eax,DWORD PTR [ebp-0x28]
1007b2d8:	85 c0                	test   eax,eax
1007b2da:	75 0e                	jne    0x1007b2ea
1007b2dc:	50                   	push   eax
1007b2dd:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1007b2e3:	83 c4 04             	add    esp,0x4
1007b2e6:	85 c0                	test   eax,eax
1007b2e8:	74 08                	je     0x1007b2f2
1007b2ea:	8b 40 7c             	mov    eax,DWORD PTR [eax+0x7c]
1007b2ed:	85 c0                	test   eax,eax
1007b2ef:	0f 45 d8             	cmovne ebx,eax
1007b2f2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007b2f7:	47                   	inc    edi
1007b2f8:	3b b8 90 00 00 00    	cmp    edi,DWORD PTR [eax+0x90]
1007b2fe:	7e 90                	jle    0x1007b290
1007b300:	8b 7d fc             	mov    edi,DWORD PTR [ebp-0x4]
1007b303:	f3 0f 10 45 b8       	movss  xmm0,DWORD PTR [ebp-0x48]
1007b308:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
1007b30f:	9f                   	lahf
1007b310:	f6 c4 44             	test   ah,0x44
1007b313:	7a 5c                	jp     0x1007b371
1007b315:	85 db                	test   ebx,ebx
1007b317:	75 78                	jne    0x1007b391
1007b319:	8b 07                	mov    eax,DWORD PTR [edi]
1007b31b:	8b cf                	mov    ecx,edi
1007b31d:	6a 00                	push   0x0
1007b31f:	6a 01                	push   0x1
1007b321:	6a 05                	push   0x5
1007b323:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1007b329:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007b32e:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007b332:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1007b339:	10 
1007b33a:	f3 0f 11 87 d0 01 00 	movss  DWORD PTR [edi+0x1d0],xmm0
1007b341:	00 
1007b342:	f3 0f 11 87 cc 01 00 	movss  DWORD PTR [edi+0x1cc],xmm0
1007b349:	00 
1007b34a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007b34f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007b353:	0f 5a c0             	cvtps2pd xmm0,xmm0
1007b356:	f2 0f 58 05 88 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e88
1007b35d:	10 
1007b35e:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1007b362:	f3 0f 11 87 d8 01 00 	movss  DWORD PTR [edi+0x1d8],xmm0
1007b369:	00 
1007b36a:	5e                   	pop    esi
1007b36b:	5b                   	pop    ebx
1007b36c:	5f                   	pop    edi
1007b36d:	8b e5                	mov    esp,ebp
1007b36f:	5d                   	pop    ebp
1007b370:	c3                   	ret
1007b371:	85 db                	test   ebx,ebx
1007b373:	75 1c                	jne    0x1007b391
1007b375:	8b 45 d8             	mov    eax,DWORD PTR [ebp-0x28]
1007b378:	85 c0                	test   eax,eax
1007b37a:	75 0e                	jne    0x1007b38a
1007b37c:	50                   	push   eax
1007b37d:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1007b383:	83 c4 04             	add    esp,0x4
1007b386:	85 c0                	test   eax,eax
1007b388:	74 03                	je     0x1007b38d
1007b38a:	8b 58 7c             	mov    ebx,DWORD PTR [eax+0x7c]
1007b38d:	85 db                	test   ebx,ebx
1007b38f:	74 88                	je     0x1007b319
1007b391:	8b 03                	mov    eax,DWORD PTR [ebx]
1007b393:	8b cb                	mov    ecx,ebx
1007b395:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1007b39b:	85 c0                	test   eax,eax
1007b39d:	75 77                	jne    0x1007b416
1007b39f:	51                   	push   ecx
1007b3a0:	8d 45 bc             	lea    eax,[ebp-0x44]
1007b3a3:	c7 04 24 00 00 80 42 	mov    DWORD PTR [esp],0x42800000
1007b3aa:	50                   	push   eax
1007b3ab:	6a 00                	push   0x0
1007b3ad:	e8 fe d2 09 00       	call   0x101186b0
1007b3b2:	8b f0                	mov    esi,eax
1007b3b4:	83 c4 0c             	add    esp,0xc
1007b3b7:	85 f6                	test   esi,esi
1007b3b9:	74 5b                	je     0x1007b416
1007b3bb:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
1007b3c0:	8b 16                	mov    edx,DWORD PTR [esi]
1007b3c2:	8b ce                	mov    ecx,esi
1007b3c4:	ff 92 d0 00 00 00    	call   DWORD PTR [edx+0xd0]
1007b3ca:	85 c0                	test   eax,eax
1007b3cc:	74 2d                	je     0x1007b3fb
1007b3ce:	8b 06                	mov    eax,DWORD PTR [esi]
1007b3d0:	8b ce                	mov    ecx,esi
1007b3d2:	ff 90 bc 00 00 00    	call   DWORD PTR [eax+0xbc]
1007b3d8:	85 c0                	test   eax,eax
1007b3da:	75 1f                	jne    0x1007b3fb
1007b3dc:	ff 76 04             	push   DWORD PTR [esi+0x4]
1007b3df:	e8 fc 71 f9 ff       	call   0x100125e0
1007b3e4:	83 c4 04             	add    esp,0x4
1007b3e7:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1007b3ea:	85 c0                	test   eax,eax
1007b3ec:	74 0d                	je     0x1007b3fb
1007b3ee:	80 b8 01 05 00 00 00 	cmp    BYTE PTR [eax+0x501],0x0
1007b3f5:	0f 84 38 01 00 00    	je     0x1007b533
1007b3fb:	51                   	push   ecx
1007b3fc:	8d 45 bc             	lea    eax,[ebp-0x44]
1007b3ff:	c7 04 24 00 00 80 42 	mov    DWORD PTR [esp],0x42800000
1007b406:	50                   	push   eax
1007b407:	56                   	push   esi
1007b408:	e8 a3 d2 09 00       	call   0x101186b0
1007b40d:	8b f0                	mov    esi,eax
1007b40f:	83 c4 0c             	add    esp,0xc
1007b412:	85 f6                	test   esi,esi
1007b414:	75 aa                	jne    0x1007b3c0
1007b416:	8b 03                	mov    eax,DWORD PTR [ebx]
1007b418:	8b cb                	mov    ecx,ebx
1007b41a:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1007b420:	85 c0                	test   eax,eax
1007b422:	0f 84 f1 fe ff ff    	je     0x1007b319
1007b428:	ff 73 04             	push   DWORD PTR [ebx+0x4]
1007b42b:	e8 b0 71 f9 ff       	call   0x100125e0
1007b430:	8b f0                	mov    esi,eax
1007b432:	83 c4 04             	add    esp,0x4
1007b435:	85 f6                	test   esi,esi
1007b437:	0f 84 2d ff ff ff    	je     0x1007b36a
1007b43d:	8b 16                	mov    edx,DWORD PTR [esi]
1007b43f:	8b ce                	mov    ecx,esi
1007b441:	ff 92 bc 00 00 00    	call   DWORD PTR [edx+0xbc]
1007b447:	85 c0                	test   eax,eax
1007b449:	0f 84 1b ff ff ff    	je     0x1007b36a
1007b44f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007b452:	f3 0f 10 05 1c 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f1c
1007b459:	10 
1007b45a:	0f 2f 80 64 01 00 00 	comiss xmm0,DWORD PTR [eax+0x164]
1007b461:	0f 86 03 ff ff ff    	jbe    0x1007b36a
1007b467:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1007b46d:	51                   	push   ecx
1007b46e:	c7 04 24 00 80 26 44 	mov    DWORD PTR [esp],0x44268000
1007b475:	6a 01                	push   0x1
1007b477:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007b47a:	c7 80 60 02 00 00 00 	mov    DWORD PTR [eax+0x260],0x41c80000
1007b481:	00 c8 41 
1007b484:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1007b48a:	e8 b1 dc 07 00       	call   0x100f9140
1007b48f:	8b 07                	mov    eax,DWORD PTR [edi]
1007b491:	8b cf                	mov    ecx,edi
1007b493:	6a 00                	push   0x0
1007b495:	6a 01                	push   0x1
1007b497:	6a 04                	push   0x4
1007b499:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1007b49f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007b4a4:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1007b4aa:	6a 00                	push   0x0
1007b4ac:	68 a4 be 1b 10       	push   0x101bbea4
1007b4b1:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007b4b5:	f3 0f 58 05 d8 1e 1a 	addss  xmm0,DWORD PTR ds:0x101a1ed8
1007b4bc:	10 
1007b4bd:	f3 0f 11 87 d0 01 00 	movss  DWORD PTR [edi+0x1d0],xmm0
1007b4c4:	00 
1007b4c5:	f3 0f 11 87 cc 01 00 	movss  DWORD PTR [edi+0x1cc],xmm0
1007b4cc:	00 
1007b4cd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007b4d2:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007b4d6:	0f 5a c0             	cvtps2pd xmm0,xmm0
1007b4d9:	f2 0f 58 05 c8 be 1b 	addsd  xmm0,QWORD PTR ds:0x101bbec8
1007b4e0:	10 
1007b4e1:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1007b4e5:	f3 0f 11 87 d8 01 00 	movss  DWORD PTR [edi+0x1d8],xmm0
1007b4ec:	00 
1007b4ed:	e8 4e ed 06 00       	call   0x100ea240
1007b4f2:	89 b7 f8 01 00 00    	mov    DWORD PTR [edi+0x1f8],esi
1007b4f8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007b4fb:	51                   	push   ecx
1007b4fc:	c7 04 24 00 80 26 44 	mov    DWORD PTR [esp],0x44268000
1007b503:	8b ce                	mov    ecx,esi
1007b505:	6a 01                	push   0x1
1007b507:	c7 80 60 02 00 00 00 	mov    DWORD PTR [eax+0x260],0x41c80000
1007b50e:	00 c8 41 
1007b511:	e8 2a dc 07 00       	call   0x100f9140
1007b516:	8b 07                	mov    eax,DWORD PTR [edi]
1007b518:	51                   	push   ecx
1007b519:	8b cf                	mov    ecx,edi
1007b51b:	c7 04 24 00 00 c0 3f 	mov    DWORD PTR [esp],0x3fc00000
1007b522:	ff 50 08             	call   DWORD PTR [eax+0x8]
1007b525:	5e                   	pop    esi
1007b526:	5b                   	pop    ebx
1007b527:	c7 47 78 40 a5 07 10 	mov    DWORD PTR [edi+0x78],0x1007a540
1007b52e:	5f                   	pop    edi
1007b52f:	8b e5                	mov    esp,ebp
1007b531:	5d                   	pop    ebp
1007b532:	c3                   	ret
1007b533:	8b 07                	mov    eax,DWORD PTR [edi]
1007b535:	8b cf                	mov    ecx,edi
1007b537:	6a 00                	push   0x0
1007b539:	6a 01                	push   0x1
1007b53b:	6a 04                	push   0x4
1007b53d:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1007b543:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1007b549:	51                   	push   ecx
1007b54a:	c7 04 24 00 80 26 44 	mov    DWORD PTR [esp],0x44268000
1007b551:	6a 01                	push   0x1
1007b553:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007b556:	c7 80 60 02 00 00 00 	mov    DWORD PTR [eax+0x260],0x41c80000
1007b55d:	00 c8 41 
1007b560:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1007b566:	e8 d5 db 07 00       	call   0x100f9140
1007b56b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007b570:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1007b576:	6a 00                	push   0x0
1007b578:	68 a4 be 1b 10       	push   0x101bbea4
1007b57d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007b581:	f3 0f 58 05 d8 1e 1a 	addss  xmm0,DWORD PTR ds:0x101a1ed8
1007b588:	10 
1007b589:	f3 0f 11 87 d0 01 00 	movss  DWORD PTR [edi+0x1d0],xmm0
1007b590:	00 
1007b591:	f3 0f 11 87 cc 01 00 	movss  DWORD PTR [edi+0x1cc],xmm0
1007b598:	00 
1007b599:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007b59e:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007b5a2:	0f 5a c0             	cvtps2pd xmm0,xmm0
1007b5a5:	f2 0f 58 05 c8 be 1b 	addsd  xmm0,QWORD PTR ds:0x101bbec8
1007b5ac:	10 
1007b5ad:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1007b5b1:	f3 0f 11 87 d8 01 00 	movss  DWORD PTR [edi+0x1d8],xmm0
1007b5b8:	00 
1007b5b9:	e8 82 ec 06 00       	call   0x100ea240
1007b5be:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1007b5c1:	89 87 f8 01 00 00    	mov    DWORD PTR [edi+0x1f8],eax
1007b5c7:	8b 07                	mov    eax,DWORD PTR [edi]
1007b5c9:	51                   	push   ecx
1007b5ca:	8b cf                	mov    ecx,edi
1007b5cc:	c7 04 24 71 3d 0a 40 	mov    DWORD PTR [esp],0x400a3d71
1007b5d3:	ff 50 08             	call   DWORD PTR [eax+0x8]
1007b5d6:	5e                   	pop    esi
1007b5d7:	5b                   	pop    ebx
1007b5d8:	c7 47 78 40 a5 07 10 	mov    DWORD PTR [edi+0x78],0x1007a540
1007b5df:	5f                   	pop    edi
1007b5e0:	8b e5                	mov    esp,ebp
1007b5e2:	5d                   	pop    ebp
1007b5e3:	c3                   	ret
