
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ea310 <.text+0xe9310>:
100ea310:	55                   	push   ebp
100ea311:	8b ec                	mov    ebp,esp
100ea313:	83 e4 f0             	and    esp,0xfffffff0
100ea316:	83 ec 18             	sub    esp,0x18
100ea319:	56                   	push   esi
100ea31a:	8b f1                	mov    esi,ecx
100ea31c:	0f 57 c0             	xorps  xmm0,xmm0
100ea31f:	57                   	push   edi
100ea320:	0f 29 44 24 10       	movaps XMMWORD PTR [esp+0x10],xmm0
100ea325:	8b 8e ac 05 00 00    	mov    ecx,DWORD PTR [esi+0x5ac]
100ea32b:	85 c9                	test   ecx,ecx
100ea32d:	74 28                	je     0x100ea357
100ea32f:	51                   	push   ecx
100ea330:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100ea337:	e8 64 4a f2 ff       	call   0x1000eda0
100ea33c:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
100ea340:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
100ea346:	51                   	push   ecx
100ea347:	8b 8e ac 05 00 00    	mov    ecx,DWORD PTR [esi+0x5ac]
100ea34d:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ea352:	e8 99 42 f2 ff       	call   0x1000e5f0
100ea357:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ea35c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100ea360:	0f 2f 86 24 1f 00 00 	comiss xmm0,DWORD PTR [esi+0x1f24]
100ea367:	0f 86 bc 00 00 00    	jbe    0x100ea429
100ea36d:	80 be 28 1f 00 00 00 	cmp    BYTE PTR [esi+0x1f28],0x0
100ea374:	0f 85 af 00 00 00    	jne    0x100ea429
100ea37a:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100ea380:	85 c9                	test   ecx,ecx
100ea382:	0f 84 a1 00 00 00    	je     0x100ea429
100ea388:	8b 01                	mov    eax,DWORD PTR [ecx]
100ea38a:	8b 40 20             	mov    eax,DWORD PTR [eax+0x20]
100ea38d:	ff d0                	call   eax
100ea38f:	85 c0                	test   eax,eax
100ea391:	0f 85 92 00 00 00    	jne    0x100ea429
100ea397:	c6 86 28 1f 00 00 01 	mov    BYTE PTR [esi+0x1f28],0x1
100ea39e:	a1 90 31 22 10       	mov    eax,ds:0x10223190
100ea3a3:	85 c0                	test   eax,eax
100ea3a5:	74 40                	je     0x100ea3e7
100ea3a7:	8b b8 dc 00 00 00    	mov    edi,DWORD PTR [eax+0xdc]
100ea3ad:	85 ff                	test   edi,edi
100ea3af:	74 36                	je     0x100ea3e7
100ea3b1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ea3b4:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ea3ba:	6a 00                	push   0x0
100ea3bc:	ff 35 e0 66 22 10    	push   DWORD PTR ds:0x102266e0
100ea3c2:	6a 01                	push   0x1
100ea3c4:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100ea3ca:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ea3cf:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100ea3d5:	03 c7                	add    eax,edi
100ea3d7:	50                   	push   eax
100ea3d8:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100ea3de:	83 c4 14             	add    esp,0x14
100ea3e1:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100ea3e7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ea3ea:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ea3f0:	6a 00                	push   0x0
100ea3f2:	ff 35 80 65 22 10    	push   DWORD PTR ds:0x10226580
100ea3f8:	6a 01                	push   0x1
100ea3fa:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100ea400:	6a 23                	push   0x23
100ea402:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100ea408:	83 c4 14             	add    esp,0x14
100ea40b:	f6 86 b4 05 00 00 10 	test   BYTE PTR [esi+0x5b4],0x10
100ea412:	75 04                	jne    0x100ea418
100ea414:	6a 00                	push   0x0
100ea416:	eb 02                	jmp    0x100ea41a
100ea418:	6a 01                	push   0x1
100ea41a:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100ea420:	83 c4 04             	add    esp,0x4
100ea423:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100ea429:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
100ea42c:	f7 87 a8 01 00 00 00 	test   DWORD PTR [edi+0x1a8],0x200
100ea433:	02 00 00 
100ea436:	0f 84 c8 00 00 00    	je     0x100ea504
100ea43c:	f3 0f 10 4f 20       	movss  xmm1,DWORD PTR [edi+0x20]
100ea441:	f3 0f 10 47 24       	movss  xmm0,DWORD PTR [edi+0x24]
100ea446:	f3 0f 59 c0          	mulss  xmm0,xmm0
100ea44a:	f3 0f 59 c9          	mulss  xmm1,xmm1
100ea44e:	f3 0f 58 c8          	addss  xmm1,xmm0
100ea452:	f3 0f 10 47 28       	movss  xmm0,DWORD PTR [edi+0x28]
100ea457:	f3 0f 59 c0          	mulss  xmm0,xmm0
100ea45b:	f3 0f 58 c8          	addss  xmm1,xmm0
100ea45f:	0f 5a c1             	cvtps2pd xmm0,xmm1
100ea462:	0f 57 c9             	xorps  xmm1,xmm1
100ea465:	66 0f 2e c8          	ucomisd xmm1,xmm0
100ea469:	77 06                	ja     0x100ea471
100ea46b:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100ea46f:	eb 05                	jmp    0x100ea476
100ea471:	e8 1a 1a 08 00       	call   0x1016be90
100ea476:	0f 28 4c 24 10       	movaps xmm1,XMMWORD PTR [esp+0x10]
100ea47b:	0f 57 d2             	xorps  xmm2,xmm2
100ea47e:	f2 0f 5a d0          	cvtsd2ss xmm2,xmm0
100ea482:	0f 28 e2             	movaps xmm4,xmm2
100ea485:	f3 0f 5c 25 ec 1e 1a 	subss  xmm4,DWORD PTR ds:0x101a1eec
100ea48c:	10 
100ea48d:	0f 2f cc             	comiss xmm1,xmm4
100ea490:	72 14                	jb     0x100ea4a6
100ea492:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
100ea499:	10 
100ea49a:	66 0f d6 47 20       	movq   QWORD PTR [edi+0x20],xmm0
100ea49f:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
100ea4a4:	eb 5b                	jmp    0x100ea501
100ea4a6:	0f 2e d1             	ucomiss xmm2,xmm1
100ea4a9:	9f                   	lahf
100ea4aa:	f6 c4 44             	test   ah,0x44
100ea4ad:	7a 0d                	jp     0x100ea4bc
100ea4af:	f3 0f 10 15 90 13 1a 	movss  xmm2,DWORD PTR ds:0x101a1390
100ea4b6:	10 
100ea4b7:	0f 28 d9             	movaps xmm3,xmm1
100ea4ba:	eb 27                	jmp    0x100ea4e3
100ea4bc:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100ea4c3:	10 
100ea4c4:	f3 0f 5e c2          	divss  xmm0,xmm2
100ea4c8:	f3 0f 10 4f 20       	movss  xmm1,DWORD PTR [edi+0x20]
100ea4cd:	f3 0f 10 5f 24       	movss  xmm3,DWORD PTR [edi+0x24]
100ea4d2:	f3 0f 10 57 28       	movss  xmm2,DWORD PTR [edi+0x28]
100ea4d7:	f3 0f 59 c8          	mulss  xmm1,xmm0
100ea4db:	f3 0f 59 d8          	mulss  xmm3,xmm0
100ea4df:	f3 0f 59 d0          	mulss  xmm2,xmm0
100ea4e3:	f3 0f 59 cc          	mulss  xmm1,xmm4
100ea4e7:	f3 0f 59 dc          	mulss  xmm3,xmm4
100ea4eb:	f3 0f 59 d4          	mulss  xmm2,xmm4
100ea4ef:	0f 14 cb             	unpcklps xmm1,xmm3
100ea4f2:	66 0f d6 4f 20       	movq   QWORD PTR [edi+0x20],xmm1
100ea4f7:	f3 0f 11 54 24 18    	movss  DWORD PTR [esp+0x18],xmm2
100ea4fd:	8b 44 24 18          	mov    eax,DWORD PTR [esp+0x18]
100ea501:	89 47 28             	mov    DWORD PTR [edi+0x28],eax
100ea504:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100ea507:	8b c1                	mov    eax,ecx
100ea509:	83 b9 08 01 00 00 00 	cmp    DWORD PTR [ecx+0x108],0x0
100ea510:	74 19                	je     0x100ea52b
100ea512:	f7 81 a8 01 00 00 00 	test   DWORD PTR [ecx+0x1a8],0x200
100ea519:	02 00 00 
100ea51c:	74 0d                	je     0x100ea52b
100ea51e:	c7 81 08 01 00 00 00 	mov    DWORD PTR [ecx+0x108],0x0
100ea525:	00 00 00 
100ea528:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ea52b:	83 b8 74 01 00 00 01 	cmp    DWORD PTR [eax+0x174],0x1
100ea532:	75 0d                	jne    0x100ea541
100ea534:	c7 80 74 01 00 00 02 	mov    DWORD PTR [eax+0x174],0x2
100ea53b:	00 00 00 
100ea53e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ea541:	c7 80 3c 01 00 00 00 	mov    DWORD PTR [eax+0x13c],0x0
100ea548:	00 00 00 
100ea54b:	8b ce                	mov    ecx,esi
100ea54d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ea550:	83 88 18 01 00 00 20 	or     DWORD PTR [eax+0x118],0x20
100ea557:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ea55a:	c7 80 3c 01 00 00 00 	mov    DWORD PTR [eax+0x13c],0x0
100ea561:	00 00 00 
100ea564:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ea567:	c7 80 84 01 00 00 00 	mov    DWORD PTR [eax+0x184],0x0
100ea56e:	00 00 00 
100ea571:	c7 86 54 26 00 00 00 	mov    DWORD PTR [esi+0x2654],0x0
100ea578:	00 00 00 
100ea57b:	e8 50 d5 f2 ff       	call   0x10017ad0
100ea580:	5f                   	pop    edi
100ea581:	5e                   	pop    esi
100ea582:	8b e5                	mov    esp,ebp
100ea584:	5d                   	pop    ebp
100ea585:	c3                   	ret
