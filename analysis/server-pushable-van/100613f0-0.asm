
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100613f0 <.text+0x603f0>:
100613f0:	55                   	push   ebp
100613f1:	8b ec                	mov    ebp,esp
100613f3:	83 e4 f0             	and    esp,0xfffffff0
100613f6:	83 ec 58             	sub    esp,0x58
100613f9:	8b d1                	mov    edx,ecx
100613fb:	c7 44 24 18 02 00 00 	mov    DWORD PTR [esp+0x18],0x2
10061402:	00 
10061403:	56                   	push   esi
10061404:	33 c0                	xor    eax,eax
10061406:	89 54 24 14          	mov    DWORD PTR [esp+0x14],edx
1006140a:	57                   	push   edi
1006140b:	89 44 24 14          	mov    DWORD PTR [esp+0x14],eax
1006140f:	8d b2 14 01 00 00    	lea    esi,[edx+0x114]
10061415:	33 ff                	xor    edi,edi
10061417:	8b 0e                	mov    ecx,DWORD PTR [esi]
10061419:	89 44 24 28          	mov    DWORD PTR [esp+0x28],eax
1006141d:	85 c9                	test   ecx,ecx
1006141f:	0f 84 cb 03 00 00    	je     0x100617f0
10061425:	40                   	inc    eax
10061426:	89 44 24 14          	mov    DWORD PTR [esp+0x14],eax
1006142a:	8b 01                	mov    eax,DWORD PTR [ecx]
1006142c:	8b 80 bc 00 00 00    	mov    eax,DWORD PTR [eax+0xbc]
10061432:	ff d0                	call   eax
10061434:	85 c0                	test   eax,eax
10061436:	0f 84 49 03 00 00    	je     0x10061785
1006143c:	8b 16                	mov    edx,DWORD PTR [esi]
1006143e:	0f 57 c9             	xorps  xmm1,xmm1
10061441:	8b 4a 04             	mov    ecx,DWORD PTR [edx+0x4]
10061444:	f3 0f 10 81 64 02 00 	movss  xmm0,DWORD PTR [ecx+0x264]
1006144b:	00 
1006144c:	0f 2e c1             	ucomiss xmm0,xmm1
1006144f:	9f                   	lahf
10061450:	f6 c4 44             	test   ah,0x44
10061453:	0f 8a 2c 03 00 00    	jp     0x10061785
10061459:	8b 81 0c 02 00 00    	mov    eax,DWORD PTR [ecx+0x20c]
1006145f:	83 38 00             	cmp    DWORD PTR [eax],0x0
10061462:	0f 85 1d 03 00 00    	jne    0x10061785
10061468:	8b 82 b4 22 00 00    	mov    eax,DWORD PTR [edx+0x22b4]
1006146e:	0b 82 b0 22 00 00    	or     eax,DWORD PTR [edx+0x22b0]
10061474:	0b 81 84 01 00 00    	or     eax,DWORD PTR [ecx+0x184]
1006147a:	a8 20                	test   al,0x20
1006147c:	0f 84 03 03 00 00    	je     0x10061785
10061482:	8b 54 24 18          	mov    edx,DWORD PTR [esp+0x18]
10061486:	c7 41 50 00 00 00 00 	mov    DWORD PTR [ecx+0x50],0x0
1006148d:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
10061490:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
10061495:	8b 06                	mov    eax,DWORD PTR [esi]
10061497:	f3 0f 58 05 c4 13 1a 	addss  xmm0,DWORD PTR ds:0x101a13c4
1006149e:	10 
1006149f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100614a2:	f3 0f 11 40 54       	movss  DWORD PTR [eax+0x54],xmm0
100614a7:	8b 06                	mov    eax,DWORD PTR [esi]
100614a9:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100614ac:	c7 80 a0 00 00 00 01 	mov    DWORD PTR [eax+0xa0],0x1
100614b3:	00 00 00 
100614b6:	8b 0e                	mov    ecx,DWORD PTR [esi]
100614b8:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100614bb:	8b 80 84 01 00 00    	mov    eax,DWORD PTR [eax+0x184]
100614c1:	0b 81 b4 22 00 00    	or     eax,DWORD PTR [ecx+0x22b4]
100614c7:	0b 81 b0 22 00 00    	or     eax,DWORD PTR [ecx+0x22b0]
100614cd:	a9 00 20 00 00       	test   eax,0x2000
100614d2:	0f 84 d3 00 00 00    	je     0x100615ab
100614d8:	47                   	inc    edi
100614d9:	83 ff 02             	cmp    edi,0x2
100614dc:	7e 05                	jle    0x100614e3
100614de:	bf 02 00 00 00       	mov    edi,0x2
100614e3:	8b 4a 04             	mov    ecx,DWORD PTR [edx+0x4]
100614e6:	83 ff 01             	cmp    edi,0x1
100614e9:	0f 8c ca 00 00 00    	jl     0x100615b9
100614ef:	f3 0f 10 1d 7c 61 1b 	movss  xmm3,DWORD PTR ds:0x101b617c
100614f6:	10 
100614f7:	c7 81 08 01 00 00 05 	mov    DWORD PTR [ecx+0x108],0x5
100614fe:	00 00 00 
10061501:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
10061504:	c7 80 0c 01 00 00 03 	mov    DWORD PTR [eax+0x10c],0x3
1006150b:	00 00 00 
1006150e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10061513:	8b 4a 04             	mov    ecx,DWORD PTR [edx+0x4]
10061516:	f3 0f 10 50 28       	movss  xmm2,DWORD PTR [eax+0x28]
1006151b:	f3 0f 10 48 2c       	movss  xmm1,DWORD PTR [eax+0x2c]
10061520:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [eax+0x30]
10061525:	f3 0f 59 cb          	mulss  xmm1,xmm3
10061529:	f3 0f 59 c3          	mulss  xmm0,xmm3
1006152d:	f3 0f 58 49 24       	addss  xmm1,DWORD PTR [ecx+0x24]
10061532:	f3 0f 59 d3          	mulss  xmm2,xmm3
10061536:	f3 0f 58 41 28       	addss  xmm0,DWORD PTR [ecx+0x28]
1006153b:	f3 0f 58 51 20       	addss  xmm2,DWORD PTR [ecx+0x20]
10061540:	f3 0f 11 44 24 34    	movss  DWORD PTR [esp+0x34],xmm0
10061546:	8b 44 24 34          	mov    eax,DWORD PTR [esp+0x34]
1006154a:	0f 14 d1             	unpcklps xmm2,xmm1
1006154d:	66 0f d6 51 20       	movq   QWORD PTR [ecx+0x20],xmm2
10061552:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
10061555:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
10061558:	89 44 24 1c          	mov    DWORD PTR [esp+0x1c],eax
1006155c:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
10061561:	f3 0f 10 58 24       	movss  xmm3,DWORD PTR [eax+0x24]
10061566:	0f 28 c8             	movaps xmm1,xmm0
10061569:	f3 0f 10 50 28       	movss  xmm2,DWORD PTR [eax+0x28]
1006156e:	f3 0f 59 c8          	mulss  xmm1,xmm0
10061572:	0f 29 44 24 50       	movaps XMMWORD PTR [esp+0x50],xmm0
10061577:	0f 28 c3             	movaps xmm0,xmm3
1006157a:	f3 0f 59 c3          	mulss  xmm0,xmm3
1006157e:	f3 0f 11 5c 24 24    	movss  DWORD PTR [esp+0x24],xmm3
10061584:	f3 0f 11 54 24 28    	movss  DWORD PTR [esp+0x28],xmm2
1006158a:	f3 0f 58 c8          	addss  xmm1,xmm0
1006158e:	0f 28 c2             	movaps xmm0,xmm2
10061591:	f3 0f 59 c2          	mulss  xmm0,xmm2
10061595:	f3 0f 58 c8          	addss  xmm1,xmm0
10061599:	0f 5a c1             	cvtps2pd xmm0,xmm1
1006159c:	0f 57 c9             	xorps  xmm1,xmm1
1006159f:	66 0f 2e c8          	ucomisd xmm1,xmm0
100615a3:	77 54                	ja     0x100615f9
100615a5:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100615a9:	eb 53                	jmp    0x100615fe
100615ab:	83 ef 01             	sub    edi,0x1
100615ae:	0f 89 2f ff ff ff    	jns    0x100614e3
100615b4:	8b 4a 04             	mov    ecx,DWORD PTR [edx+0x4]
100615b7:	33 ff                	xor    edi,edi
100615b9:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
100615c0:	10 
100615c1:	66 0f d6 41 20       	movq   QWORD PTR [ecx+0x20],xmm0
100615c6:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
100615cb:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
100615ce:	8b 06                	mov    eax,DWORD PTR [esi]
100615d0:	8b 52 04             	mov    edx,DWORD PTR [edx+0x4]
100615d3:	6a 01                	push   0x1
100615d5:	68 40 61 1b 10       	push   0x101b6140
100615da:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
100615dd:	f3 0f 7e 42 20       	movq   xmm0,QWORD PTR [edx+0x20]
100615e2:	66 0f d6 41 20       	movq   QWORD PTR [ecx+0x20],xmm0
100615e7:	8b 42 28             	mov    eax,DWORD PTR [edx+0x28]
100615ea:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
100615ed:	8b 0e                	mov    ecx,DWORD PTR [esi]
100615ef:	e8 4c 8c 08 00       	call   0x100ea240
100615f4:	e9 0d 02 00 00       	jmp    0x10061806
100615f9:	e8 92 a8 10 00       	call   0x1016be90
100615fe:	f3 0f 10 25 24 97 1a 	movss  xmm4,DWORD PTR ds:0x101a9724
10061605:	10 
10061606:	0f 57 c9             	xorps  xmm1,xmm1
10061609:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
1006160d:	0f 2f cc             	comiss xmm1,xmm4
10061610:	76 73                	jbe    0x10061685
10061612:	0f 57 c0             	xorps  xmm0,xmm0
10061615:	0f 2e c8             	ucomiss xmm1,xmm0
10061618:	9f                   	lahf
10061619:	f6 c4 44             	test   ah,0x44
1006161c:	7a 10                	jp     0x1006162e
1006161e:	f3 0f 10 15 90 13 1a 	movss  xmm2,DWORD PTR ds:0x101a1390
10061625:	10 
10061626:	0f 57 c9             	xorps  xmm1,xmm1
10061629:	0f 57 db             	xorps  xmm3,xmm3
1006162c:	eb 29                	jmp    0x10061657
1006162e:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
10061635:	10 
10061636:	f3 0f 5e c1          	divss  xmm0,xmm1
1006163a:	0f 28 4c 24 50       	movaps xmm1,XMMWORD PTR [esp+0x50]
1006163f:	f3 0f 10 5c 24 24    	movss  xmm3,DWORD PTR [esp+0x24]
10061645:	f3 0f 10 54 24 28    	movss  xmm2,DWORD PTR [esp+0x28]
1006164b:	f3 0f 59 c8          	mulss  xmm1,xmm0
1006164f:	f3 0f 59 d8          	mulss  xmm3,xmm0
10061653:	f3 0f 59 d0          	mulss  xmm2,xmm0
10061657:	8b 4c 24 1c          	mov    ecx,DWORD PTR [esp+0x1c]
1006165b:	f3 0f 59 cc          	mulss  xmm1,xmm4
1006165f:	f3 0f 59 dc          	mulss  xmm3,xmm4
10061663:	f3 0f 59 d4          	mulss  xmm2,xmm4
10061667:	0f 14 cb             	unpcklps xmm1,xmm3
1006166a:	66 0f d6 49 20       	movq   QWORD PTR [ecx+0x20],xmm1
1006166f:	f3 0f 11 54 24 40    	movss  DWORD PTR [esp+0x40],xmm2
10061675:	8b 44 24 40          	mov    eax,DWORD PTR [esp+0x40]
10061679:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1006167c:	8b 44 24 18          	mov    eax,DWORD PTR [esp+0x18]
10061680:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
10061683:	eb 04                	jmp    0x10061689
10061685:	8b 4c 24 1c          	mov    ecx,DWORD PTR [esp+0x1c]
10061689:	f3 0f 10 51 20       	movss  xmm2,DWORD PTR [ecx+0x20]
1006168e:	f3 0f 10 49 24       	movss  xmm1,DWORD PTR [ecx+0x24]
10061693:	8b 06                	mov    eax,DWORD PTR [esi]
10061695:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
1006169a:	f3 0f 10 1d e0 1e 1a 	movss  xmm3,DWORD PTR ds:0x101a1ee0
100616a1:	10 
100616a2:	f3 0f 59 d3          	mulss  xmm2,xmm3
100616a6:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
100616a9:	f3 0f 59 cb          	mulss  xmm1,xmm3
100616ad:	68 34 61 1b 10       	push   0x101b6134
100616b2:	f3 0f 59 c3          	mulss  xmm0,xmm3
100616b6:	0f 14 d1             	unpcklps xmm2,xmm1
100616b9:	66 0f d6 51 20       	movq   QWORD PTR [ecx+0x20],xmm2
100616be:	f3 0f 11 44 24 50    	movss  DWORD PTR [esp+0x50],xmm0
100616c4:	8b 44 24 50          	mov    eax,DWORD PTR [esp+0x50]
100616c8:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
100616cb:	8b 06                	mov    eax,DWORD PTR [esi]
100616cd:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100616d0:	c7 40 28 00 00 00 00 	mov    DWORD PTR [eax+0x28],0x0
100616d7:	8b 0e                	mov    ecx,DWORD PTR [esi]
100616d9:	e8 d2 d2 fa ff       	call   0x1000e9b0
100616de:	8b 0e                	mov    ecx,DWORD PTR [esi]
100616e0:	8b d0                	mov    edx,eax
100616e2:	33 c0                	xor    eax,eax
100616e4:	83 fa ff             	cmp    edx,0xffffffff
100616e7:	0f 44 d0             	cmove  edx,eax
100616ea:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100616ed:	89 54 24 24          	mov    DWORD PTR [esp+0x24],edx
100616f1:	39 90 2c 01 00 00    	cmp    DWORD PTR [eax+0x12c],edx
100616f7:	0f 84 09 01 00 00    	je     0x10061806
100616fd:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
10061704:	00 00 00 
10061707:	8b 06                	mov    eax,DWORD PTR [esi]
10061709:	52                   	push   edx
1006170a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006170d:	c7 80 30 01 00 00 00 	mov    DWORD PTR [eax+0x130],0x0
10061714:	00 00 00 
10061717:	8b 06                	mov    eax,DWORD PTR [esi]
10061719:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006171c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10061722:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10061728:	83 c4 04             	add    esp,0x4
1006172b:	50                   	push   eax
1006172c:	e8 5f dc fa ff       	call   0x1000f390
10061731:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10061736:	83 c4 08             	add    esp,0x8
10061739:	d8 00                	fadd   DWORD PTR [eax]
1006173b:	8b 06                	mov    eax,DWORD PTR [esi]
1006173d:	d9 5c 24 28          	fstp   DWORD PTR [esp+0x28]
10061741:	f3 0f 10 44 24 28    	movss  xmm0,DWORD PTR [esp+0x28]
10061747:	f3 0f 11 80 f4 04 00 	movss  DWORD PTR [eax+0x4f4],xmm0
1006174e:	00 
1006174f:	8b 06                	mov    eax,DWORD PTR [esi]
10061751:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
10061754:	8b 44 24 24          	mov    eax,DWORD PTR [esp+0x24]
10061758:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
1006175e:	0f 84 a2 00 00 00    	je     0x10061806
10061764:	89 81 2c 01 00 00    	mov    DWORD PTR [ecx+0x12c],eax
1006176a:	8b 06                	mov    eax,DWORD PTR [esi]
1006176c:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006176f:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
10061776:	00 00 00 
10061779:	8b 0e                	mov    ecx,DWORD PTR [esi]
1006177b:	e8 60 d2 fa ff       	call   0x1000e9e0
10061780:	e9 81 00 00 00       	jmp    0x10061806
10061785:	8b 0e                	mov    ecx,DWORD PTR [esi]
10061787:	85 c9                	test   ecx,ecx
10061789:	74 27                	je     0x100617b2
1006178b:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1006178e:	8b 88 d4 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d4]
10061794:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10061799:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1006179f:	51                   	push   ecx
100617a0:	68 1c 61 1b 10       	push   0x101b611c
100617a5:	6a 01                	push   0x1
100617a7:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100617ad:	8b 0e                	mov    ecx,DWORD PTR [esi]
100617af:	83 c4 0c             	add    esp,0xc
100617b2:	51                   	push   ecx
100617b3:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100617ba:	6a 00                	push   0x0
100617bc:	e8 7f 79 09 00       	call   0x100f9140
100617c1:	8b 06                	mov    eax,DWORD PTR [esi]
100617c3:	6a 00                	push   0x0
100617c5:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100617c8:	c7 80 60 02 00 00 00 	mov    DWORD PTR [eax+0x260],0x0
100617cf:	00 00 00 
100617d2:	8b 0e                	mov    ecx,DWORD PTR [esi]
100617d4:	e8 77 12 09 00       	call   0x100f2a50
100617d9:	8b 0e                	mov    ecx,DWORD PTR [esi]
100617db:	e8 10 50 09 00       	call   0x100f67f0
100617e0:	8b 44 24 28          	mov    eax,DWORD PTR [esp+0x28]
100617e4:	c7 06 00 00 00 00    	mov    DWORD PTR [esi],0x0
100617ea:	89 44 24 14          	mov    DWORD PTR [esp+0x14],eax
100617ee:	eb 1a                	jmp    0x1006180a
100617f0:	83 f8 02             	cmp    eax,0x2
100617f3:	7c 15                	jl     0x1006180a
100617f5:	50                   	push   eax
100617f6:	68 50 61 1b 10       	push   0x101b6150
100617fb:	6a 01                	push   0x1
100617fd:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10061803:	83 c4 0c             	add    esp,0xc
10061806:	8b 44 24 14          	mov    eax,DWORD PTR [esp+0x14]
1006180a:	83 c6 04             	add    esi,0x4
1006180d:	83 6c 24 20 01       	sub    DWORD PTR [esp+0x20],0x1
10061812:	0f 85 ff fb ff ff    	jne    0x10061417
10061818:	85 c0                	test   eax,eax
1006181a:	74 04                	je     0x10061820
1006181c:	85 ff                	test   edi,edi
1006181e:	75 20                	jne    0x10061840
10061820:	8b 54 24 18          	mov    edx,DWORD PTR [esp+0x18]
10061824:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
1006182b:	10 
1006182c:	8b 4a 04             	mov    ecx,DWORD PTR [edx+0x4]
1006182f:	83 c1 20             	add    ecx,0x20
10061832:	66 0f d6 01          	movq   QWORD PTR [ecx],xmm0
10061836:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
1006183b:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1006183e:	eb 04                	jmp    0x10061844
10061840:	8b 54 24 18          	mov    edx,DWORD PTR [esp+0x18]
10061844:	8b 02                	mov    eax,DWORD PTR [edx]
10061846:	51                   	push   ecx
10061847:	8b ca                	mov    ecx,edx
10061849:	c7 04 24 cd cc 4c 3d 	mov    DWORD PTR [esp],0x3d4ccccd
10061850:	ff 50 08             	call   DWORD PTR [eax+0x8]
10061853:	5f                   	pop    edi
10061854:	5e                   	pop    esi
10061855:	8b e5                	mov    esp,ebp
10061857:	5d                   	pop    ebp
10061858:	c3                   	ret
