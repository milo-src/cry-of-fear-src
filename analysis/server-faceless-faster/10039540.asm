
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10039540 <.text+0x38540>:
10039540:	55                   	push   ebp
10039541:	8b ec                	mov    ebp,esp
10039543:	83 ec 0c             	sub    esp,0xc
10039546:	56                   	push   esi
10039547:	8b f1                	mov    esi,ecx
10039549:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1003954c:	57                   	push   edi
1003954d:	8b 01                	mov    eax,DWORD PTR [ecx]
1003954f:	83 e8 01             	sub    eax,0x1
10039552:	0f 84 61 01 00 00    	je     0x100396b9
10039558:	83 e8 01             	sub    eax,0x1
1003955b:	0f 84 cc 00 00 00    	je     0x1003962d
10039561:	83 e8 01             	sub    eax,0x1
10039564:	74 10                	je     0x10039576
10039566:	51                   	push   ecx
10039567:	8b ce                	mov    ecx,esi
10039569:	e8 a2 5d 08 00       	call   0x100bf310
1003956e:	5f                   	pop    edi
1003956f:	5e                   	pop    esi
10039570:	8b e5                	mov    esp,ebp
10039572:	5d                   	pop    ebp
10039573:	c2 04 00             	ret    0x4
10039576:	f3 0f 2c 05 b8 67 22 	cvttss2si eax,DWORD PTR ds:0x102267b8
1003957d:	10 
1003957e:	6a 00                	push   0x0
10039580:	6a 00                	push   0x0
10039582:	6a 04                	push   0x4
10039584:	50                   	push   eax
10039585:	51                   	push   ecx
10039586:	8b ce                	mov    ecx,esi
10039588:	c7 04 24 00 00 5c 42 	mov    DWORD PTR [esp],0x425c0000
1003958f:	e8 bc e3 04 00       	call   0x10087950
10039594:	8b c8                	mov    ecx,eax
10039596:	85 c9                	test   ecx,ecx
10039598:	0f 84 91 01 00 00    	je     0x1003972f
1003959e:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100395a1:	f6 80 a8 01 00 00 28 	test   BYTE PTR [eax+0x1a8],0x28
100395a8:	74 60                	je     0x1003960a
100395aa:	f3 0f 10 1d 1c 1f 1a 	movss  xmm3,DWORD PTR ds:0x101a1f1c
100395b1:	10 
100395b2:	c7 40 68 00 00 a0 40 	mov    DWORD PTR [eax+0x68],0x40a00000
100395b9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100395be:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
100395c1:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
100395c6:	f3 0f 10 61 20       	movss  xmm4,DWORD PTR [ecx+0x20]
100395cb:	f3 0f 10 48 30       	movss  xmm1,DWORD PTR [eax+0x30]
100395d0:	f3 0f 59 c3          	mulss  xmm0,xmm3
100395d4:	f3 0f 5c e0          	subss  xmm4,xmm0
100395d8:	f3 0f 10 40 2c       	movss  xmm0,DWORD PTR [eax+0x2c]
100395dd:	f3 0f 10 51 24       	movss  xmm2,DWORD PTR [ecx+0x24]
100395e2:	f3 0f 59 c3          	mulss  xmm0,xmm3
100395e6:	f3 0f 59 cb          	mulss  xmm1,xmm3
100395ea:	f3 0f 5c d0          	subss  xmm2,xmm0
100395ee:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
100395f3:	f3 0f 5c c1          	subss  xmm0,xmm1
100395f7:	0f 14 e2             	unpcklps xmm4,xmm2
100395fa:	66 0f d6 61 20       	movq   QWORD PTR [ecx+0x20],xmm4
100395ff:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
10039604:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
10039607:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1003960a:	6a 05                	push   0x5
1003960c:	6a fb                	push   0xfffffffb
1003960e:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10039614:	6a 02                	push   0x2
10039616:	6a 00                	push   0x0
10039618:	8d 78 64             	lea    edi,[eax+0x64]
1003961b:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10039621:	8b 0c 85 64 22 21 10 	mov    ecx,DWORD PTR [eax*4+0x10212264]
10039628:	e9 20 01 00 00       	jmp    0x1003974d
1003962d:	f3 0f 2c 05 b4 67 22 	cvttss2si eax,DWORD PTR ds:0x102267b4
10039634:	10 
10039635:	6a 00                	push   0x0
10039637:	6a 00                	push   0x0
10039639:	6a 04                	push   0x4
1003963b:	50                   	push   eax
1003963c:	51                   	push   ecx
1003963d:	8b ce                	mov    ecx,esi
1003963f:	c7 04 24 00 00 5c 42 	mov    DWORD PTR [esp],0x425c0000
10039646:	e8 05 e3 04 00       	call   0x10087950
1003964b:	8b c8                	mov    ecx,eax
1003964d:	85 c9                	test   ecx,ecx
1003964f:	0f 84 da 00 00 00    	je     0x1003972f
10039655:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10039658:	f6 80 a8 01 00 00 28 	test   BYTE PTR [eax+0x1a8],0x28
1003965f:	74 a9                	je     0x1003960a
10039661:	f3 0f 10 0d 1c 1f 1a 	movss  xmm1,DWORD PTR ds:0x101a1f1c
10039668:	10 
10039669:	c7 40 70 00 00 90 41 	mov    DWORD PTR [eax+0x70],0x41900000
10039670:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10039673:	c7 40 68 00 00 a0 40 	mov    DWORD PTR [eax+0x68],0x40a00000
1003967a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003967f:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
10039682:	f3 0f 10 58 40       	movss  xmm3,DWORD PTR [eax+0x40]
10039687:	f3 0f 10 50 44       	movss  xmm2,DWORD PTR [eax+0x44]
1003968c:	f3 0f 10 40 48       	movss  xmm0,DWORD PTR [eax+0x48]
10039691:	f3 0f 59 d9          	mulss  xmm3,xmm1
10039695:	f3 0f 59 d1          	mulss  xmm2,xmm1
10039699:	f3 0f 58 59 20       	addss  xmm3,DWORD PTR [ecx+0x20]
1003969e:	f3 0f 59 c1          	mulss  xmm0,xmm1
100396a2:	f3 0f 58 51 24       	addss  xmm2,DWORD PTR [ecx+0x24]
100396a7:	f3 0f 58 41 28       	addss  xmm0,DWORD PTR [ecx+0x28]
100396ac:	0f 14 da             	unpcklps xmm3,xmm2
100396af:	66 0f d6 59 20       	movq   QWORD PTR [ecx+0x20],xmm3
100396b4:	e9 46 ff ff ff       	jmp    0x100395ff
100396b9:	f3 0f 2c 05 b4 67 22 	cvttss2si eax,DWORD PTR ds:0x102267b4
100396c0:	10 
100396c1:	6a 00                	push   0x0
100396c3:	6a 00                	push   0x0
100396c5:	6a 04                	push   0x4
100396c7:	50                   	push   eax
100396c8:	51                   	push   ecx
100396c9:	8b ce                	mov    ecx,esi
100396cb:	c7 04 24 00 00 5c 42 	mov    DWORD PTR [esp],0x425c0000
100396d2:	e8 79 e2 04 00       	call   0x10087950
100396d7:	8b c8                	mov    ecx,eax
100396d9:	85 c9                	test   ecx,ecx
100396db:	74 52                	je     0x1003972f
100396dd:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100396e0:	f6 80 a8 01 00 00 28 	test   BYTE PTR [eax+0x1a8],0x28
100396e7:	0f 84 1d ff ff ff    	je     0x1003960a
100396ed:	f3 0f 10 1d 1c 1f 1a 	movss  xmm3,DWORD PTR ds:0x101a1f1c
100396f4:	10 
100396f5:	c7 40 70 00 00 90 c1 	mov    DWORD PTR [eax+0x70],0xc1900000
100396fc:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100396ff:	c7 40 68 00 00 a0 40 	mov    DWORD PTR [eax+0x68],0x40a00000
10039706:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003970b:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
1003970e:	f3 0f 10 40 40       	movss  xmm0,DWORD PTR [eax+0x40]
10039713:	f3 0f 10 61 20       	movss  xmm4,DWORD PTR [ecx+0x20]
10039718:	f3 0f 10 48 48       	movss  xmm1,DWORD PTR [eax+0x48]
1003971d:	f3 0f 59 c3          	mulss  xmm0,xmm3
10039721:	f3 0f 5c e0          	subss  xmm4,xmm0
10039725:	f3 0f 10 40 44       	movss  xmm0,DWORD PTR [eax+0x44]
1003972a:	e9 ae fe ff ff       	jmp    0x100395dd
1003972f:	6a 05                	push   0x5
10039731:	6a fb                	push   0xfffffffb
10039733:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10039739:	6a 01                	push   0x1
1003973b:	6a 00                	push   0x0
1003973d:	8d 78 64             	lea    edi,[eax+0x64]
10039740:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10039746:	8b 0c 85 70 22 21 10 	mov    ecx,DWORD PTR [eax*4+0x10212270]
1003974d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10039750:	83 c4 10             	add    esp,0x10
10039753:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
10039759:	57                   	push   edi
1003975a:	6a 00                	push   0x0
1003975c:	83 ec 08             	sub    esp,0x8
1003975f:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10039766:	3f 
10039767:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1003976e:	51                   	push   ecx
1003976f:	6a 01                	push   0x1
10039771:	50                   	push   eax
10039772:	e8 79 32 0c 00       	call   0x100fc9f0
10039777:	6a 01                	push   0x1
10039779:	6a 00                	push   0x0
1003977b:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10039781:	83 c4 24             	add    esp,0x24
10039784:	85 c0                	test   eax,eax
10039786:	74 07                	je     0x1003978f
10039788:	8b ce                	mov    ecx,esi
1003978a:	e8 11 fd ff ff       	call   0x100394a0
1003978f:	5f                   	pop    edi
10039790:	5e                   	pop    esi
10039791:	8b e5                	mov    esp,ebp
10039793:	5d                   	pop    ebp
10039794:	c2 04 00             	ret    0x4
