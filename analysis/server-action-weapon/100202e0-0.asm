
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100202e0 <.text+0x1f2e0>:
100202e0:	55                   	push   ebp
100202e1:	8b ec                	mov    ebp,esp
100202e3:	83 e4 f8             	and    esp,0xfffffff8
100202e6:	51                   	push   ecx
100202e7:	53                   	push   ebx
100202e8:	56                   	push   esi
100202e9:	57                   	push   edi
100202ea:	8b f9                	mov    edi,ecx
100202ec:	e8 2f a8 0f 00       	call   0x1011ab20
100202f1:	f3 0f 10 87 d8 01 00 	movss  xmm0,DWORD PTR [edi+0x1d8]
100202f8:	00 
100202f9:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
100202fd:	0f 2f 44 24 0c       	comiss xmm0,DWORD PTR [esp+0xc]
10020302:	0f 87 97 02 00 00    	ja     0x1002059f
10020308:	8b 35 88 31 22 10    	mov    esi,DWORD PTR ds:0x10223188
1002030e:	f3 0f 10 87 cc 01 00 	movss  xmm0,DWORD PTR [edi+0x1cc]
10020315:	00 
10020316:	f3 0f 10 0e          	movss  xmm1,DWORD PTR [esi]
1002031a:	0f 2f c1             	comiss xmm0,xmm1
1002031d:	0f 87 7c 02 00 00    	ja     0x1002059f
10020323:	f3 0f 10 87 d0 01 00 	movss  xmm0,DWORD PTR [edi+0x1d0]
1002032a:	00 
1002032b:	0f 2f c1             	comiss xmm0,xmm1
1002032e:	0f 87 6b 02 00 00    	ja     0x1002059f
10020334:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1002033a:	8b 58 04             	mov    ebx,DWORD PTR [eax+0x4]
1002033d:	f3 0f 10 4b 24       	movss  xmm1,DWORD PTR [ebx+0x24]
10020342:	f3 0f 10 43 20       	movss  xmm0,DWORD PTR [ebx+0x20]
10020347:	f3 0f 59 c0          	mulss  xmm0,xmm0
1002034b:	f3 0f 59 c9          	mulss  xmm1,xmm1
1002034f:	f3 0f 58 c1          	addss  xmm0,xmm1
10020353:	0f 57 c9             	xorps  xmm1,xmm1
10020356:	0f 5a c0             	cvtps2pd xmm0,xmm0
10020359:	66 0f 2e c8          	ucomisd xmm1,xmm0
1002035d:	77 06                	ja     0x10020365
1002035f:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10020363:	eb 05                	jmp    0x1002036a
10020365:	e8 26 bb 14 00       	call   0x1016be90
1002036a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002036d:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10020371:	f3 0f 2c 80 68 01 00 	cvttss2si eax,DWORD PTR [eax+0x168]
10020378:	00 
10020379:	48                   	dec    eax
1002037a:	83 f8 0c             	cmp    eax,0xc
1002037d:	0f 87 1c 02 00 00    	ja     0x1002059f
10020383:	ff 24 85 a8 05 02 10 	jmp    DWORD PTR [eax*4+0x100205a8]
1002038a:	0f 2f 05 e0 1e 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1ee0
10020391:	76 73                	jbe    0x10020406
10020393:	f7 83 a8 01 00 00 00 	test   DWORD PTR [ebx+0x1a8],0x200
1002039a:	02 00 00 
1002039d:	75 67                	jne    0x10020406
1002039f:	8b 07                	mov    eax,DWORD PTR [edi]
100203a1:	8b cf                	mov    ecx,edi
100203a3:	6a 00                	push   0x0
100203a5:	6a 01                	push   0x1
100203a7:	6a 01                	push   0x1
100203a9:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100203af:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
100203b5:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100203b8:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
100203bf:	00 04 00 
100203c2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100203c7:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100203cb:	0f 5a c0             	cvtps2pd xmm0,xmm0
100203ce:	74 1b                	je     0x100203eb
100203d0:	f2 0f 58 05 68 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e68
100203d7:	10 
100203d8:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100203dc:	f3 0f 11 87 d8 01 00 	movss  DWORD PTR [edi+0x1d8],xmm0
100203e3:	00 
100203e4:	5f                   	pop    edi
100203e5:	5e                   	pop    esi
100203e6:	5b                   	pop    ebx
100203e7:	8b e5                	mov    esp,ebp
100203e9:	5d                   	pop    ebp
100203ea:	c3                   	ret
100203eb:	f2 0f 58 05 90 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e90
100203f2:	10 
100203f3:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100203f7:	f3 0f 11 87 d8 01 00 	movss  DWORD PTR [edi+0x1d8],xmm0
100203fe:	00 
100203ff:	5f                   	pop    edi
10020400:	5e                   	pop    esi
10020401:	5b                   	pop    ebx
10020402:	8b e5                	mov    esp,ebp
10020404:	5d                   	pop    ebp
10020405:	c3                   	ret
10020406:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
1002040a:	0f 5a c0             	cvtps2pd xmm0,xmm0
1002040d:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
10020414:	10 
10020415:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10020419:	f3 0f 11 87 d8 01 00 	movss  DWORD PTR [edi+0x1d8],xmm0
10020420:	00 
10020421:	5f                   	pop    edi
10020422:	5e                   	pop    esi
10020423:	5b                   	pop    ebx
10020424:	8b e5                	mov    esp,ebp
10020426:	5d                   	pop    ebp
10020427:	c3                   	ret
10020428:	0f 2f 05 e0 1e 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1ee0
1002042f:	76 d5                	jbe    0x10020406
10020431:	f7 83 a8 01 00 00 00 	test   DWORD PTR [ebx+0x1a8],0x40000
10020438:	00 04 00 
1002043b:	74 c9                	je     0x10020406
1002043d:	8b 07                	mov    eax,DWORD PTR [edi]
1002043f:	8b cf                	mov    ecx,edi
10020441:	6a 00                	push   0x0
10020443:	6a 01                	push   0x1
10020445:	6a 02                	push   0x2
10020447:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1002044d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10020452:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10020456:	0f 5a c0             	cvtps2pd xmm0,xmm0
10020459:	f2 0f 58 05 58 9b 1a 	addsd  xmm0,QWORD PTR ds:0x101a9b58
10020460:	10 
10020461:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10020465:	f3 0f 11 87 d8 01 00 	movss  DWORD PTR [edi+0x1d8],xmm0
1002046c:	00 
1002046d:	5f                   	pop    edi
1002046e:	5e                   	pop    esi
1002046f:	5b                   	pop    ebx
10020470:	8b e5                	mov    esp,ebp
10020472:	5d                   	pop    ebp
10020473:	c3                   	ret
10020474:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1002047a:	80 b8 0c 05 00 00 00 	cmp    BYTE PTR [eax+0x50c],0x0
10020481:	75 2a                	jne    0x100204ad
10020483:	f3 0f 10 83 64 01 00 	movss  xmm0,DWORD PTR [ebx+0x164]
1002048a:	00 
1002048b:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
10020492:	0f 86 6e ff ff ff    	jbe    0x10020406
10020498:	f3 0f 10 80 c4 22 00 	movss  xmm0,DWORD PTR [eax+0x22c4]
1002049f:	00 
100204a0:	0f 2f 05 34 1f 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1f34
100204a7:	0f 82 59 ff ff ff    	jb     0x10020406
100204ad:	f7 83 a8 01 00 00 00 	test   DWORD PTR [ebx+0x1a8],0x200
100204b4:	02 00 00 
100204b7:	0f 85 49 ff ff ff    	jne    0x10020406
100204bd:	8b 07                	mov    eax,DWORD PTR [edi]
100204bf:	8b cf                	mov    ecx,edi
100204c1:	6a 00                	push   0x0
100204c3:	6a 01                	push   0x1
100204c5:	6a 04                	push   0x4
100204c7:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100204cd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100204d2:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100204d6:	0f 5a c0             	cvtps2pd xmm0,xmm0
100204d9:	f2 0f 58 05 58 9b 1a 	addsd  xmm0,QWORD PTR ds:0x101a9b58
100204e0:	10 
100204e1:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100204e5:	f3 0f 11 87 d8 01 00 	movss  DWORD PTR [edi+0x1d8],xmm0
100204ec:	00 
100204ed:	5f                   	pop    edi
100204ee:	5e                   	pop    esi
100204ef:	5b                   	pop    ebx
100204f0:	8b e5                	mov    esp,ebp
100204f2:	5d                   	pop    ebp
100204f3:	c3                   	ret
100204f4:	6a 00                	push   0x0
100204f6:	6a 01                	push   0x1
100204f8:	6a 06                	push   0x6
100204fa:	eb 5f                	jmp    0x1002055b
100204fc:	8b 07                	mov    eax,DWORD PTR [edi]
100204fe:	8b cf                	mov    ecx,edi
10020500:	6a 00                	push   0x0
10020502:	6a 01                	push   0x1
10020504:	6a 08                	push   0x8
10020506:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1002050c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10020511:	8b 00                	mov    eax,DWORD PTR [eax]
10020513:	89 87 d8 01 00 00    	mov    DWORD PTR [edi+0x1d8],eax
10020519:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002051e:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10020522:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10020525:	0f 5a c0             	cvtps2pd xmm0,xmm0
10020528:	f2 0f 58 05 50 9b 1a 	addsd  xmm0,QWORD PTR ds:0x101a9b50
1002052f:	10 
10020530:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10020534:	f3 0f 11 87 cc 01 00 	movss  DWORD PTR [edi+0x1cc],xmm0
1002053b:	00 
1002053c:	c7 80 68 01 00 00 00 	mov    DWORD PTR [eax+0x168],0x41a00000
10020543:	00 a0 41 
10020546:	5f                   	pop    edi
10020547:	5e                   	pop    esi
10020548:	5b                   	pop    ebx
10020549:	8b e5                	mov    esp,ebp
1002054b:	5d                   	pop    ebp
1002054c:	c3                   	ret
1002054d:	6a 00                	push   0x0
1002054f:	6a 01                	push   0x1
10020551:	6a 07                	push   0x7
10020553:	eb 06                	jmp    0x1002055b
10020555:	6a 00                	push   0x0
10020557:	6a 01                	push   0x1
10020559:	6a 09                	push   0x9
1002055b:	8b 07                	mov    eax,DWORD PTR [edi]
1002055d:	8b cf                	mov    ecx,edi
1002055f:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10020565:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002056a:	8b 00                	mov    eax,DWORD PTR [eax]
1002056c:	89 87 d8 01 00 00    	mov    DWORD PTR [edi+0x1d8],eax
10020572:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10020575:	c7 80 68 01 00 00 00 	mov    DWORD PTR [eax+0x168],0x41a00000
1002057c:	00 a0 41 
1002057f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10020584:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10020588:	0f 5a c0             	cvtps2pd xmm0,xmm0
1002058b:	f2 0f 58 05 50 9b 1a 	addsd  xmm0,QWORD PTR ds:0x101a9b50
10020592:	10 
10020593:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10020597:	f3 0f 11 87 cc 01 00 	movss  DWORD PTR [edi+0x1cc],xmm0
1002059e:	00 
1002059f:	5f                   	pop    edi
100205a0:	5e                   	pop    esi
100205a1:	5b                   	pop    ebx
100205a2:	8b e5                	mov    esp,ebp
100205a4:	5d                   	pop    ebp
100205a5:	c3                   	ret
