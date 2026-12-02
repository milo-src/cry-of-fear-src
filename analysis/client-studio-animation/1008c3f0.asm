
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008c3f0 <.text+0x8b3f0>:
1008c3f0:	55                   	push   ebp
1008c3f1:	8b ec                	mov    ebp,esp
1008c3f3:	83 ec 44             	sub    esp,0x44
1008c3f6:	a1 00 06 19 10       	mov    eax,ds:0x10190600
1008c3fb:	33 c5                	xor    eax,ebp
1008c3fd:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1008c400:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
1008c403:	f3 0f 10 55 18       	movss  xmm2,DWORD PTR [ebp+0x18]
1008c408:	53                   	push   ebx
1008c409:	56                   	push   esi
1008c40a:	8b 75 10             	mov    esi,DWORD PTR [ebp+0x10]
1008c40d:	8b d9                	mov    ebx,ecx
1008c40f:	89 45 d0             	mov    DWORD PTR [ebp-0x30],eax
1008c412:	8b 45 14             	mov    eax,DWORD PTR [ebp+0x14]
1008c415:	89 45 c4             	mov    DWORD PTR [ebp-0x3c],eax
1008c418:	8b 46 38             	mov    eax,DWORD PTR [esi+0x38]
1008c41b:	48                   	dec    eax
1008c41c:	89 75 c0             	mov    DWORD PTR [ebp-0x40],esi
1008c41f:	57                   	push   edi
1008c420:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1008c423:	89 7d bc             	mov    DWORD PTR [ebp-0x44],edi
1008c426:	66 0f 6e c0          	movd   xmm0,eax
1008c42a:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1008c42d:	0f 2f d0             	comiss xmm2,xmm0
1008c430:	76 05                	jbe    0x1008c437
1008c432:	0f 57 d2             	xorps  xmm2,xmm2
1008c435:	eb 19                	jmp    0x1008c450
1008c437:	f2 0f 10 05 10 c8 14 	movsd  xmm0,QWORD PTR ds:0x1014c810
1008c43e:	10 
1008c43f:	0f 5a ca             	cvtps2pd xmm1,xmm2
1008c442:	66 0f 2f c1          	comisd xmm0,xmm1
1008c446:	76 0d                	jbe    0x1008c455
1008c448:	f3 0f 10 15 cc 17 15 	movss  xmm2,DWORD PTR ds:0x101517cc
1008c44f:	10 
1008c450:	f3 0f 11 55 18       	movss  DWORD PTR [ebp+0x18],xmm2
1008c455:	f3 0f 2c c2          	cvttss2si eax,xmm2
1008c459:	89 45 d4             	mov    DWORD PTR [ebp-0x2c],eax
1008c45c:	8b 03                	mov    eax,DWORD PTR [ebx]
1008c45e:	8b 40 28             	mov    eax,DWORD PTR [eax+0x28]
1008c461:	ff d0                	call   eax
1008c463:	8b 43 44             	mov    eax,DWORD PTR [ebx+0x44]
1008c466:	66 0f 6e 45 d4       	movd   xmm0,DWORD PTR [ebp-0x2c]
1008c46b:	f3 0f 10 4d 18       	movss  xmm1,DWORD PTR [ebp+0x18]
1008c470:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1008c473:	8b 88 90 00 00 00    	mov    ecx,DWORD PTR [eax+0x90]
1008c479:	03 c8                	add    ecx,eax
1008c47b:	89 4d c8             	mov    DWORD PTR [ebp-0x38],ecx
1008c47e:	8b 4b 30             	mov    ecx,DWORD PTR [ebx+0x30]
1008c481:	d9 5d d8             	fstp   DWORD PTR [ebp-0x28]
1008c484:	f3 0f 5c c8          	subss  xmm1,xmm0
1008c488:	83 b9 04 03 00 00 33 	cmp    DWORD PTR [ecx+0x304],0x33
1008c48f:	f3 0f 11 4d 18       	movss  DWORD PTR [ebp+0x18],xmm1
1008c494:	75 0a                	jne    0x1008c4a0
1008c496:	f3 0f 10 05 f0 cc 13 	movss  xmm0,DWORD PTR ds:0x1013ccf0
1008c49d:	10 
1008c49e:	eb 05                	jmp    0x1008c4a5
1008c4a0:	f3 0f 10 45 d8       	movss  xmm0,DWORD PTR [ebp-0x28]
1008c4a5:	0f b6 81 08 0b 00 00 	movzx  eax,BYTE PTR [ecx+0xb08]
1008c4ac:	8b 13                	mov    edx,DWORD PTR [ebx]
1008c4ae:	50                   	push   eax
1008c4af:	8d 81 3c 0b 00 00    	lea    eax,[ecx+0xb3c]
1008c4b5:	50                   	push   eax
1008c4b6:	8d 81 18 03 00 00    	lea    eax,[ecx+0x318]
1008c4bc:	50                   	push   eax
1008c4bd:	8d 45 dc             	lea    eax,[ebp-0x24]
1008c4c0:	50                   	push   eax
1008c4c1:	51                   	push   ecx
1008c4c2:	8b cb                	mov    ecx,ebx
1008c4c4:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1008c4c9:	ff 52 38             	call   DWORD PTR [edx+0x38]
1008c4cc:	8b 43 44             	mov    eax,DWORD PTR [ebx+0x44]
1008c4cf:	c7 45 d8 00 00 00 00 	mov    DWORD PTR [ebp-0x28],0x0
1008c4d6:	83 b8 8c 00 00 00 00 	cmp    DWORD PTR [eax+0x8c],0x0
1008c4dd:	7e 73                	jle    0x1008c552
1008c4df:	8b 75 c8             	mov    esi,DWORD PTR [ebp-0x38]
1008c4e2:	89 7d cc             	mov    DWORD PTR [ebp-0x34],edi
1008c4e5:	8b 7d c4             	mov    edi,DWORD PTR [ebp-0x3c]
1008c4e8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
1008c4ef:	00 
1008c4f0:	ff 75 d0             	push   DWORD PTR [ebp-0x30]
1008c4f3:	f3 0f 10 45 18       	movss  xmm0,DWORD PTR [ebp+0x18]
1008c4f8:	8d 4d dc             	lea    ecx,[ebp-0x24]
1008c4fb:	8b 03                	mov    eax,DWORD PTR [ebx]
1008c4fd:	51                   	push   ecx
1008c4fe:	57                   	push   edi
1008c4ff:	56                   	push   esi
1008c500:	51                   	push   ecx
1008c501:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1008c506:	8b cb                	mov    ecx,ebx
1008c508:	ff 75 d4             	push   DWORD PTR [ebp-0x2c]
1008c50b:	ff 50 3c             	call   DWORD PTR [eax+0x3c]
1008c50e:	ff 75 cc             	push   DWORD PTR [ebp-0x34]
1008c511:	f3 0f 10 45 18       	movss  xmm0,DWORD PTR [ebp+0x18]
1008c516:	8d 4d dc             	lea    ecx,[ebp-0x24]
1008c519:	8b 03                	mov    eax,DWORD PTR [ebx]
1008c51b:	51                   	push   ecx
1008c51c:	57                   	push   edi
1008c51d:	56                   	push   esi
1008c51e:	51                   	push   ecx
1008c51f:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1008c524:	8b cb                	mov    ecx,ebx
1008c526:	ff 75 d4             	push   DWORD PTR [ebp-0x2c]
1008c529:	ff 50 40             	call   DWORD PTR [eax+0x40]
1008c52c:	8b 4d d8             	mov    ecx,DWORD PTR [ebp-0x28]
1008c52f:	83 c6 70             	add    esi,0x70
1008c532:	8b 43 44             	mov    eax,DWORD PTR [ebx+0x44]
1008c535:	41                   	inc    ecx
1008c536:	83 45 d0 10          	add    DWORD PTR [ebp-0x30],0x10
1008c53a:	83 c7 0c             	add    edi,0xc
1008c53d:	83 45 cc 0c          	add    DWORD PTR [ebp-0x34],0xc
1008c541:	89 4d d8             	mov    DWORD PTR [ebp-0x28],ecx
1008c544:	3b 88 8c 00 00 00    	cmp    ecx,DWORD PTR [eax+0x8c]
1008c54a:	7c a4                	jl     0x1008c4f0
1008c54c:	8b 75 c0             	mov    esi,DWORD PTR [ebp-0x40]
1008c54f:	8b 7d bc             	mov    edi,DWORD PTR [ebp-0x44]
1008c552:	8b 4e 44             	mov    ecx,DWORD PTR [esi+0x44]
1008c555:	f6 c1 01             	test   cl,0x1
1008c558:	74 10                	je     0x1008c56a
1008c55a:	8b 46 48             	mov    eax,DWORD PTR [esi+0x48]
1008c55d:	8d 04 40             	lea    eax,[eax+eax*2]
1008c560:	c7 04 87 00 00 00 00 	mov    DWORD PTR [edi+eax*4],0x0
1008c567:	8b 4e 44             	mov    ecx,DWORD PTR [esi+0x44]
1008c56a:	f6 c1 02             	test   cl,0x2
1008c56d:	74 11                	je     0x1008c580
1008c56f:	8b 46 48             	mov    eax,DWORD PTR [esi+0x48]
1008c572:	8d 04 40             	lea    eax,[eax+eax*2]
1008c575:	c7 44 87 04 00 00 00 	mov    DWORD PTR [edi+eax*4+0x4],0x0
1008c57c:	00 
1008c57d:	8b 4e 44             	mov    ecx,DWORD PTR [esi+0x44]
1008c580:	f6 c1 04             	test   cl,0x4
1008c583:	74 11                	je     0x1008c596
1008c585:	8b 46 48             	mov    eax,DWORD PTR [esi+0x48]
1008c588:	8d 04 40             	lea    eax,[eax+eax*2]
1008c58b:	c7 44 87 08 00 00 00 	mov    DWORD PTR [edi+eax*4+0x8],0x0
1008c592:	00 
1008c593:	8b 4e 44             	mov    ecx,DWORD PTR [esi+0x44]
1008c596:	f3 0f 10 45 18       	movss  xmm0,DWORD PTR [ebp+0x18]
1008c59b:	f2 0f 10 0d c0 ee 13 	movsd  xmm1,QWORD PTR ds:0x1013eec0
1008c5a2:	10 
1008c5a3:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008c5a6:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008c5a9:	f2 0f 5c c8          	subsd  xmm1,xmm0
1008c5ad:	66 0f 6e 46 38       	movd   xmm0,DWORD PTR [esi+0x38]
1008c5b2:	f3 0f e6 c0          	cvtdq2pd xmm0,xmm0
1008c5b6:	f2 0f 5e c8          	divsd  xmm1,xmm0
1008c5ba:	f3 0f 10 80 10 03 00 	movss  xmm0,DWORD PTR [eax+0x310]
1008c5c1:	00 
1008c5c2:	f2 0f 59 0d 08 f5 13 	mulsd  xmm1,QWORD PTR ds:0x1013f508
1008c5c9:	10 
1008c5ca:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008c5cd:	f2 0f 59 c8          	mulsd  xmm1,xmm0
1008c5d1:	66 0f 5a c9          	cvtpd2ps xmm1,xmm1
1008c5d5:	f6 c1 40             	test   cl,0x40
1008c5d8:	74 1c                	je     0x1008c5f6
1008c5da:	8b 46 48             	mov    eax,DWORD PTR [esi+0x48]
1008c5dd:	f3 0f 10 46 4c       	movss  xmm0,DWORD PTR [esi+0x4c]
1008c5e2:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008c5e6:	8d 04 40             	lea    eax,[eax+eax*2]
1008c5e9:	f3 0f 58 04 87       	addss  xmm0,DWORD PTR [edi+eax*4]
1008c5ee:	f3 0f 11 04 87       	movss  DWORD PTR [edi+eax*4],xmm0
1008c5f3:	8b 4e 44             	mov    ecx,DWORD PTR [esi+0x44]
1008c5f6:	84 c9                	test   cl,cl
1008c5f8:	79 1e                	jns    0x1008c618
1008c5fa:	8b 46 48             	mov    eax,DWORD PTR [esi+0x48]
1008c5fd:	f3 0f 10 46 50       	movss  xmm0,DWORD PTR [esi+0x50]
1008c602:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008c606:	8d 04 40             	lea    eax,[eax+eax*2]
1008c609:	f3 0f 58 44 87 04    	addss  xmm0,DWORD PTR [edi+eax*4+0x4]
1008c60f:	f3 0f 11 44 87 04    	movss  DWORD PTR [edi+eax*4+0x4],xmm0
1008c615:	8b 4e 44             	mov    ecx,DWORD PTR [esi+0x44]
1008c618:	f7 c1 00 01 00 00    	test   ecx,0x100
1008c61e:	74 1b                	je     0x1008c63b
1008c620:	8b 46 48             	mov    eax,DWORD PTR [esi+0x48]
1008c623:	f3 0f 10 46 54       	movss  xmm0,DWORD PTR [esi+0x54]
1008c628:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008c62c:	8d 04 40             	lea    eax,[eax+eax*2]
1008c62f:	f3 0f 58 44 87 08    	addss  xmm0,DWORD PTR [edi+eax*4+0x8]
1008c635:	f3 0f 11 44 87 08    	movss  DWORD PTR [edi+eax*4+0x8],xmm0
1008c63b:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1008c63e:	5f                   	pop    edi
1008c63f:	5e                   	pop    esi
1008c640:	33 cd                	xor    ecx,ebp
1008c642:	5b                   	pop    ebx
1008c643:	e8 78 7c 02 00       	call   0x100b42c0
1008c648:	8b e5                	mov    esp,ebp
1008c64a:	5d                   	pop    ebp
1008c64b:	c2 14 00             	ret    0x14
