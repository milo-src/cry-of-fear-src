
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10113380 <.text+0x112380>:
10113380:	55                   	push   ebp
10113381:	8b ec                	mov    ebp,esp
10113383:	83 ec 18             	sub    esp,0x18
10113386:	53                   	push   ebx
10113387:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
1011338a:	56                   	push   esi
1011338b:	57                   	push   edi
1011338c:	8b f9                	mov    edi,ecx
1011338e:	8b 73 04             	mov    esi,DWORD PTR [ebx+0x4]
10113391:	8b 86 08 01 00 00    	mov    eax,DWORD PTR [esi+0x108]
10113397:	83 f8 0c             	cmp    eax,0xc
1011339a:	77 0e                	ja     0x101133aa
1011339c:	0f b6 80 6c 35 11 10 	movzx  eax,BYTE PTR [eax+0x1011356c]
101133a3:	ff 24 85 64 35 11 10 	jmp    DWORD PTR [eax*4+0x10113564]
101133aa:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101133ad:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
101133b4:	74 0d                	je     0x101133c3
101133b6:	f6 86 a8 01 00 00 20 	test   BYTE PTR [esi+0x1a8],0x20
101133bd:	0f 84 96 01 00 00    	je     0x10113559
101133c3:	8b 8f 80 01 00 00    	mov    ecx,DWORD PTR [edi+0x180]
101133c9:	85 c9                	test   ecx,ecx
101133cb:	74 25                	je     0x101133f2
101133cd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101133d2:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
101133d8:	03 c1                	add    eax,ecx
101133da:	50                   	push   eax
101133db:	53                   	push   ebx
101133dc:	8d 45 e8             	lea    eax,[ebp-0x18]
101133df:	57                   	push   edi
101133e0:	50                   	push   eax
101133e1:	e8 5a 4e fa ff       	call   0x100b8240
101133e6:	83 c4 10             	add    esp,0x10
101133e9:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
101133ed:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
101133f0:	eb 08                	jmp    0x101133fa
101133f2:	f3 0f 7e 40 44       	movq   xmm0,QWORD PTR [eax+0x44]
101133f7:	8b 40 4c             	mov    eax,DWORD PTR [eax+0x4c]
101133fa:	8b 8f 84 01 00 00    	mov    ecx,DWORD PTR [edi+0x184]
10113400:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10113403:	66 0f d6 45 f4       	movq   QWORD PTR [ebp-0xc],xmm0
10113408:	85 c9                	test   ecx,ecx
1011340a:	74 3c                	je     0x10113448
1011340c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10113411:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10113417:	03 c1                	add    eax,ecx
10113419:	50                   	push   eax
1011341a:	53                   	push   ebx
1011341b:	e8 c0 4d fa ff       	call   0x100b81e0
10113420:	f3 0f 10 4d f4       	movss  xmm1,DWORD PTR [ebp-0xc]
10113425:	83 c4 08             	add    esp,0x8
10113428:	f3 0f 10 5d f8       	movss  xmm3,DWORD PTR [ebp-0x8]
1011342d:	f3 0f 10 65 fc       	movss  xmm4,DWORD PTR [ebp-0x4]
10113432:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
10113435:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
1011343a:	f3 0f 59 c8          	mulss  xmm1,xmm0
1011343e:	f3 0f 59 d8          	mulss  xmm3,xmm0
10113442:	f3 0f 59 e0          	mulss  xmm4,xmm0
10113446:	eb 0f                	jmp    0x10113457
10113448:	f3 0f 10 65 fc       	movss  xmm4,DWORD PTR [ebp-0x4]
1011344d:	f3 0f 10 5d f8       	movss  xmm3,DWORD PTR [ebp-0x8]
10113452:	f3 0f 10 4d f4       	movss  xmm1,DWORD PTR [ebp-0xc]
10113457:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1011345a:	0f 57 ed             	xorps  xmm5,xmm5
1011345d:	f3 0f 10 81 fc 01 00 	movss  xmm0,DWORD PTR [ecx+0x1fc]
10113464:	00 
10113465:	0f 2e c5             	ucomiss xmm0,xmm5
10113468:	9f                   	lahf
10113469:	f6 c4 44             	test   ah,0x44
1011346c:	7a 08                	jp     0x10113476
1011346e:	f3 0f 10 05 1c 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f1c
10113475:	10 
10113476:	8b 86 0c 01 00 00    	mov    eax,DWORD PTR [esi+0x10c]
1011347c:	f3 0f 59 e0          	mulss  xmm4,xmm0
10113480:	f3 0f 59 d8          	mulss  xmm3,xmm0
10113484:	f3 0f 59 c8          	mulss  xmm1,xmm0
10113488:	f3 0f 11 65 fc       	movss  DWORD PTR [ebp-0x4],xmm4
1011348d:	f3 0f 11 5d f8       	movss  DWORD PTR [ebp-0x8],xmm3
10113492:	f3 0f 11 4d f4       	movss  DWORD PTR [ebp-0xc],xmm1
10113497:	85 c0                	test   eax,eax
10113499:	0f 84 ba 00 00 00    	je     0x10113559
1011349f:	83 f8 04             	cmp    eax,0x4
101134a2:	0f 84 b1 00 00 00    	je     0x10113559
101134a8:	f6 81 a4 01 00 00 01 	test   BYTE PTR [ecx+0x1a4],0x1
101134af:	74 54                	je     0x10113505
101134b1:	f3 0f 10 56 20       	movss  xmm2,DWORD PTR [esi+0x20]
101134b6:	f3 0f 10 46 28       	movss  xmm0,DWORD PTR [esi+0x28]
101134bb:	f3 0f 58 d1          	addss  xmm2,xmm1
101134bf:	f3 0f 10 4e 24       	movss  xmm1,DWORD PTR [esi+0x24]
101134c4:	f3 0f 58 c4          	addss  xmm0,xmm4
101134c8:	f3 0f 58 cb          	addss  xmm1,xmm3
101134cc:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
101134d1:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
101134d4:	0f 14 d1             	unpcklps xmm2,xmm1
101134d7:	66 0f d6 56 20       	movq   QWORD PTR [esi+0x20],xmm2
101134dc:	89 46 28             	mov    DWORD PTR [esi+0x28],eax
101134df:	f3 0f 10 46 28       	movss  xmm0,DWORD PTR [esi+0x28]
101134e4:	0f 2f c5             	comiss xmm0,xmm5
101134e7:	76 0a                	jbe    0x101134f3
101134e9:	81 a6 a8 01 00 00 ff 	and    DWORD PTR [esi+0x1a8],0xfffffdff
101134f0:	fd ff ff 
101134f3:	57                   	push   edi
101134f4:	e8 07 64 00 00       	call   0x10119900
101134f9:	83 c4 04             	add    esp,0x4
101134fc:	5f                   	pop    edi
101134fd:	5e                   	pop    esi
101134fe:	5b                   	pop    ebx
101134ff:	8b e5                	mov    esp,ebp
10113501:	5d                   	pop    ebp
10113502:	c2 04 00             	ret    0x4
10113505:	8b 8e a8 01 00 00    	mov    ecx,DWORD PTR [esi+0x1a8]
1011350b:	f7 c1 00 00 40 00    	test   ecx,0x400000
10113511:	74 2a                	je     0x1011353d
10113513:	f3 0f 10 46 2c       	movss  xmm0,DWORD PTR [esi+0x2c]
10113518:	f3 0f 58 c1          	addss  xmm0,xmm1
1011351c:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
10113521:	f3 0f 10 46 30       	movss  xmm0,DWORD PTR [esi+0x30]
10113526:	f3 0f 58 c3          	addss  xmm0,xmm3
1011352a:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
1011352f:	f3 0f 10 46 34       	movss  xmm0,DWORD PTR [esi+0x34]
10113534:	f3 0f 58 c4          	addss  xmm0,xmm4
10113538:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1011353d:	f3 0f 7e 45 f4       	movq   xmm0,QWORD PTR [ebp-0xc]
10113542:	81 c9 00 00 40 00    	or     ecx,0x400000
10113548:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1011354b:	66 0f d6 46 2c       	movq   QWORD PTR [esi+0x2c],xmm0
10113550:	89 46 34             	mov    DWORD PTR [esi+0x34],eax
10113553:	89 8e a8 01 00 00    	mov    DWORD PTR [esi+0x1a8],ecx
10113559:	5f                   	pop    edi
1011355a:	5e                   	pop    esi
1011355b:	5b                   	pop    ebx
1011355c:	8b e5                	mov    esp,ebp
1011355e:	5d                   	pop    ebp
1011355f:	c2 04 00             	ret    0x4
