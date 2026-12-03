
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1004e410 <.text+0x4d410>:
1004e410:	55                   	push   ebp
1004e411:	8b ec                	mov    ebp,esp
1004e413:	83 ec 0c             	sub    esp,0xc
1004e416:	53                   	push   ebx
1004e417:	56                   	push   esi
1004e418:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1004e41b:	57                   	push   edi
1004e41c:	8b 7d 0c             	mov    edi,DWORD PTR [ebp+0xc]
1004e41f:	83 fe 01             	cmp    esi,0x1
1004e422:	7c 0e                	jl     0x1004e432
1004e424:	ff 15 98 26 1b 10    	call   DWORD PTR ds:0x101b2698
1004e42a:	c6 45 0b 01          	mov    BYTE PTR [ebp+0xb],0x1
1004e42e:	3b f0                	cmp    esi,eax
1004e430:	7e 04                	jle    0x1004e436
1004e432:	c6 45 0b 00          	mov    BYTE PTR [ebp+0xb],0x0
1004e436:	8b 5d 20             	mov    ebx,DWORD PTR [ebp+0x20]
1004e439:	85 db                	test   ebx,ebx
1004e43b:	0f 84 e3 00 00 00    	je     0x1004e524
1004e441:	8b 75 24             	mov    esi,DWORD PTR [ebp+0x24]
1004e444:	8b 0e                	mov    ecx,DWORD PTR [esi]
1004e446:	8b c1                	mov    eax,ecx
1004e448:	99                   	cdq
1004e449:	f7 fb                	idiv   ebx
1004e44b:	8d 41 01             	lea    eax,[ecx+0x1]
1004e44e:	89 06                	mov    DWORD PTR [esi],eax
1004e450:	85 d2                	test   edx,edx
1004e452:	0f 85 cc 00 00 00    	jne    0x1004e524
1004e458:	f3 0f 10 07          	movss  xmm0,DWORD PTR [edi]
1004e45c:	38 55 0b             	cmp    BYTE PTR [ebp+0xb],dl
1004e45f:	0f 84 88 00 00 00    	je     0x1004e4ed
1004e465:	8b 4d 18             	mov    ecx,DWORD PTR [ebp+0x18]
1004e468:	0f 57 d2             	xorps  xmm2,xmm2
1004e46b:	8b 45 14             	mov    eax,DWORD PTR [ebp+0x14]
1004e46e:	f3 0f 58 c2          	addss  xmm0,xmm2
1004e472:	f3 0f 10 1d 2c ef 13 	movss  xmm3,DWORD PTR ds:0x1013ef2c
1004e479:	10 
1004e47a:	f3 0f 10 09          	movss  xmm1,DWORD PTR [ecx]
1004e47e:	f3 0f 58 c9          	addss  xmm1,xmm1
1004e482:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e486:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1004e48a:	f3 0f 59 c3          	mulss  xmm0,xmm3
1004e48e:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e492:	f3 0f 10 47 04       	movss  xmm0,DWORD PTR [edi+0x4]
1004e497:	f3 0f 58 c2          	addss  xmm0,xmm2
1004e49b:	f3 0f 11 4d f4       	movss  DWORD PTR [ebp-0xc],xmm1
1004e4a0:	f3 0f 10 49 04       	movss  xmm1,DWORD PTR [ecx+0x4]
1004e4a5:	f3 0f 58 c9          	addss  xmm1,xmm1
1004e4a9:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e4ad:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [eax+0x4]
1004e4b2:	f3 0f 59 c3          	mulss  xmm0,xmm3
1004e4b6:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e4ba:	f3 0f 10 47 08       	movss  xmm0,DWORD PTR [edi+0x8]
1004e4bf:	f3 0f 5c 05 00 ef 13 	subss  xmm0,DWORD PTR ds:0x1013ef00
1004e4c6:	10 
1004e4c7:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
1004e4cc:	f3 0f 10 49 08       	movss  xmm1,DWORD PTR [ecx+0x8]
1004e4d1:	f3 0f 58 c9          	addss  xmm1,xmm1
1004e4d5:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e4d9:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
1004e4de:	f3 0f 59 c3          	mulss  xmm0,xmm3
1004e4e2:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e4e6:	f3 0f 11 4d fc       	movss  DWORD PTR [ebp-0x4],xmm1
1004e4eb:	eb 19                	jmp    0x1004e506
1004e4ed:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
1004e4f2:	f3 0f 10 47 04       	movss  xmm0,DWORD PTR [edi+0x4]
1004e4f7:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
1004e4fc:	f3 0f 10 47 08       	movss  xmm0,DWORD PTR [edi+0x8]
1004e501:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1004e506:	ff 75 10             	push   DWORD PTR [ebp+0x10]
1004e509:	8d 45 f4             	lea    eax,[ebp-0xc]
1004e50c:	50                   	push   eax
1004e50d:	e8 ce fa ff ff       	call   0x1004dfe0
1004e512:	83 c4 08             	add    esp,0x8
1004e515:	33 c0                	xor    eax,eax
1004e517:	83 fb 01             	cmp    ebx,0x1
1004e51a:	0f 95 c0             	setne  al
1004e51d:	5f                   	pop    edi
1004e51e:	5e                   	pop    esi
1004e51f:	5b                   	pop    ebx
1004e520:	8b e5                	mov    esp,ebp
1004e522:	5d                   	pop    ebp
1004e523:	c3                   	ret
1004e524:	5f                   	pop    edi
1004e525:	5e                   	pop    esi
1004e526:	33 c0                	xor    eax,eax
1004e528:	5b                   	pop    ebx
1004e529:	8b e5                	mov    esp,ebp
1004e52b:	5d                   	pop    ebp
1004e52c:	c3                   	ret
