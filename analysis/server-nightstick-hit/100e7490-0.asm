
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e7490 <.text+0xe6490>:
100e7490:	55                   	push   ebp
100e7491:	8b ec                	mov    ebp,esp
100e7493:	83 ec 68             	sub    esp,0x68
100e7496:	56                   	push   esi
100e7497:	57                   	push   edi
100e7498:	8b f1                	mov    esi,ecx
100e749a:	e8 11 e9 00 00       	call   0x100f5db0
100e749f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e74a2:	83 c0 74             	add    eax,0x74
100e74a5:	50                   	push   eax
100e74a6:	e8 75 1e 03 00       	call   0x10119320
100e74ab:	8b 06                	mov    eax,DWORD PTR [esi]
100e74ad:	8d 4d f4             	lea    ecx,[ebp-0xc]
100e74b0:	83 c4 04             	add    esp,0x4
100e74b3:	51                   	push   ecx
100e74b4:	8b ce                	mov    ecx,esi
100e74b6:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
100e74bc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e74c1:	f3 0f 10 05 28 97 1a 	movss  xmm0,DWORD PTR ds:0x101a9728
100e74c8:	10 
100e74c9:	f3 0f 10 65 f4       	movss  xmm4,DWORD PTR [ebp-0xc]
100e74ce:	f3 0f 10 48 28       	movss  xmm1,DWORD PTR [eax+0x28]
100e74d3:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
100e74d8:	f3 0f 10 58 30       	movss  xmm3,DWORD PTR [eax+0x30]
100e74dd:	8d 45 98             	lea    eax,[ebp-0x68]
100e74e0:	f3 0f 59 c8          	mulss  xmm1,xmm0
100e74e4:	50                   	push   eax
100e74e5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e74e8:	f3 0f 59 d0          	mulss  xmm2,xmm0
100e74ec:	f3 0f 59 d8          	mulss  xmm3,xmm0
100e74f0:	f3 0f 58 e1          	addss  xmm4,xmm1
100e74f4:	f3 0f 10 4d f8       	movss  xmm1,DWORD PTR [ebp-0x8]
100e74f9:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100e74fe:	f3 0f 58 ca          	addss  xmm1,xmm2
100e7502:	f3 0f 58 c3          	addss  xmm0,xmm3
100e7506:	f3 0f 11 65 e8       	movss  DWORD PTR [ebp-0x18],xmm4
100e750b:	f3 0f 11 4d ec       	movss  DWORD PTR [ebp-0x14],xmm1
100e7510:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
100e7515:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e751b:	8d 45 e8             	lea    eax,[ebp-0x18]
100e751e:	6a 00                	push   0x0
100e7520:	50                   	push   eax
100e7521:	8d 45 f4             	lea    eax,[ebp-0xc]
100e7524:	50                   	push   eax
100e7525:	e8 d6 32 03 00       	call   0x1011a800
100e752a:	83 c4 08             	add    esp,0x8
100e752d:	8b ce                	mov    ecx,esi
100e752f:	c7 44 24 08 00 00 00 	mov    DWORD PTR [esp+0x8],0x0
100e7536:	00 
100e7537:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x40000000
100e753e:	40 
100e753f:	c7 04 24 00 00 c0 40 	mov    DWORD PTR [esp],0x40c00000
100e7546:	e8 65 1c 01 00       	call   0x100f91b0
100e754b:	f3 0f 10 45 a8       	movss  xmm0,DWORD PTR [ebp-0x58]
100e7550:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
100e7557:	10 
100e7558:	0f 2f c1             	comiss xmm0,xmm1
100e755b:	0f 82 c3 00 00 00    	jb     0x100e7624
100e7561:	8d 45 98             	lea    eax,[ebp-0x68]
100e7564:	50                   	push   eax
100e7565:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e7568:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e756e:	8d 45 e8             	lea    eax,[ebp-0x18]
100e7571:	6a 03                	push   0x3
100e7573:	6a 00                	push   0x0
100e7575:	50                   	push   eax
100e7576:	8d 45 f4             	lea    eax,[ebp-0xc]
100e7579:	50                   	push   eax
100e757a:	e8 61 32 03 00       	call   0x1011a7e0
100e757f:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100e7586:	10 
100e7587:	83 c4 18             	add    esp,0x18
100e758a:	0f 2f 45 a8          	comiss xmm0,DWORD PTR [ebp-0x58]
100e758e:	0f 86 18 02 00 00    	jbe    0x100e77ac
100e7594:	8b 45 c8             	mov    eax,DWORD PTR [ebp-0x38]
100e7597:	85 c0                	test   eax,eax
100e7599:	75 0e                	jne    0x100e75a9
100e759b:	50                   	push   eax
100e759c:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100e75a2:	83 c4 04             	add    esp,0x4
100e75a5:	85 c0                	test   eax,eax
100e75a7:	74 13                	je     0x100e75bc
100e75a9:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
100e75ac:	85 c9                	test   ecx,ecx
100e75ae:	74 0c                	je     0x100e75bc
100e75b0:	8b 01                	mov    eax,DWORD PTR [ecx]
100e75b2:	ff 90 c0 00 00 00    	call   DWORD PTR [eax+0xc0]
100e75b8:	85 c0                	test   eax,eax
100e75ba:	74 4b                	je     0x100e7607
100e75bc:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e75bf:	8b ce                	mov    ecx,esi
100e75c1:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100e75c7:	50                   	push   eax
100e75c8:	8d 45 dc             	lea    eax,[ebp-0x24]
100e75cb:	c7 45 dc 00 00 80 41 	mov    DWORD PTR [ebp-0x24],0x41800000
100e75d2:	50                   	push   eax
100e75d3:	8d 45 d0             	lea    eax,[ebp-0x30]
100e75d6:	c7 45 e0 00 00 80 41 	mov    DWORD PTR [ebp-0x20],0x41800000
100e75dd:	50                   	push   eax
100e75de:	8d 45 98             	lea    eax,[ebp-0x68]
100e75e1:	c7 45 e4 00 00 90 41 	mov    DWORD PTR [ebp-0x1c],0x41900000
100e75e8:	50                   	push   eax
100e75e9:	8d 45 f4             	lea    eax,[ebp-0xc]
100e75ec:	c7 45 d0 00 00 80 c1 	mov    DWORD PTR [ebp-0x30],0xc1800000
100e75f3:	50                   	push   eax
100e75f4:	c7 45 d4 00 00 80 c1 	mov    DWORD PTR [ebp-0x2c],0xc1800000
100e75fb:	c7 45 d8 00 00 90 c1 	mov    DWORD PTR [ebp-0x28],0xc1900000
100e7602:	e8 19 82 ff ff       	call   0x100df820
100e7607:	f3 0f 7e 45 ac       	movq   xmm0,QWORD PTR [ebp-0x54]
100e760c:	8b 45 b4             	mov    eax,DWORD PTR [ebp-0x4c]
100e760f:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
100e7616:	10 
100e7617:	66 0f d6 45 e8       	movq   QWORD PTR [ebp-0x18],xmm0
100e761c:	f3 0f 10 45 a8       	movss  xmm0,DWORD PTR [ebp-0x58]
100e7621:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
100e7624:	0f 2f c8             	comiss xmm1,xmm0
100e7627:	0f 86 7f 01 00 00    	jbe    0x100e77ac
100e762d:	8b 45 c8             	mov    eax,DWORD PTR [ebp-0x38]
100e7630:	85 c0                	test   eax,eax
100e7632:	75 12                	jne    0x100e7646
100e7634:	50                   	push   eax
100e7635:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100e763b:	83 c4 04             	add    esp,0x4
100e763e:	85 c0                	test   eax,eax
100e7640:	0f 84 f1 00 00 00    	je     0x100e7737
100e7646:	8b 78 7c             	mov    edi,DWORD PTR [eax+0x7c]
100e7649:	85 ff                	test   edi,edi
100e764b:	0f 84 e6 00 00 00    	je     0x100e7737
100e7651:	e8 1a 4a 03 00       	call   0x1011c070
100e7656:	8b 15 88 31 22 10    	mov    edx,DWORD PTR ds:0x10223188
100e765c:	8d 45 98             	lea    eax,[ebp-0x68]
100e765f:	68 00 10 00 04       	push   0x4001000
100e7664:	50                   	push   eax
100e7665:	83 ec 0c             	sub    esp,0xc
100e7668:	8b 42 28             	mov    eax,DWORD PTR [edx+0x28]
100e766b:	8b cc                	mov    ecx,esp
100e766d:	51                   	push   ecx
100e766e:	89 01                	mov    DWORD PTR [ecx],eax
100e7670:	8b 42 2c             	mov    eax,DWORD PTR [edx+0x2c]
100e7673:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100e7676:	8b 42 30             	mov    eax,DWORD PTR [edx+0x30]
100e7679:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100e767c:	8b cf                	mov    ecx,edi
100e767e:	f3 0f 10 05 38 68 22 	movss  xmm0,DWORD PTR ds:0x10226838
100e7685:	10 
100e7686:	8b 07                	mov    eax,DWORD PTR [edi]
100e7688:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100e768d:	ff 76 04             	push   DWORD PTR [esi+0x4]
100e7690:	ff 50 60             	call   DWORD PTR [eax+0x60]
100e7693:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e7696:	50                   	push   eax
100e7697:	50                   	push   eax
100e7698:	e8 53 42 03 00       	call   0x1011b8f0
100e769d:	8b 07                	mov    eax,DWORD PTR [edi]
100e769f:	83 c4 08             	add    esp,0x8
100e76a2:	8b cf                	mov    ecx,edi
100e76a4:	ff 50 50             	call   DWORD PTR [eax+0x50]
100e76a7:	85 c0                	test   eax,eax
100e76a9:	0f 84 88 00 00 00    	je     0x100e7737
100e76af:	8b 07                	mov    eax,DWORD PTR [edi]
100e76b1:	8b cf                	mov    ecx,edi
100e76b3:	ff 50 50             	call   DWORD PTR [eax+0x50]
100e76b6:	83 f8 01             	cmp    eax,0x1
100e76b9:	74 7c                	je     0x100e7737
100e76bb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e76be:	83 ec 10             	sub    esp,0x10
100e76c1:	83 c0 08             	add    eax,0x8
100e76c4:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
100e76cb:	40 
100e76cc:	c7 44 24 08 cd cc cc 	mov    DWORD PTR [esp+0x8],0x3dcccccd
100e76d3:	3d 
100e76d4:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3e800000
100e76db:	3e 
100e76dc:	c7 04 24 00 00 a0 40 	mov    DWORD PTR [esp],0x40a00000
100e76e3:	50                   	push   eax
100e76e4:	e8 f7 26 03 00       	call   0x10119de0
100e76e9:	6a 01                	push   0x1
100e76eb:	6a 00                	push   0x0
100e76ed:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e76f3:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100e76f6:	83 c4 1c             	add    esp,0x1c
100e76f9:	83 f8 01             	cmp    eax,0x1
100e76fc:	b9 18 4e 1b 10       	mov    ecx,0x101b4e18
100e7701:	be 44 4e 1b 10       	mov    esi,0x101b4e44
100e7706:	0f 45 ce             	cmovne ecx,esi
100e7709:	6a 64                	push   0x64
100e770b:	6a 00                	push   0x0
100e770d:	83 ec 08             	sub    esp,0x8
100e7710:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e7717:	3f 
100e7718:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e771f:	8b 82 0c 02 00 00    	mov    eax,DWORD PTR [edx+0x20c]
100e7725:	51                   	push   ecx
100e7726:	6a 01                	push   0x1
100e7728:	50                   	push   eax
100e7729:	e8 c2 52 01 00       	call   0x100fc9f0
100e772e:	83 c4 1c             	add    esp,0x1c
100e7731:	5f                   	pop    edi
100e7732:	5e                   	pop    esi
100e7733:	8b e5                	mov    esp,ebp
100e7735:	5d                   	pop    ebp
100e7736:	c3                   	ret
100e7737:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e773a:	83 ec 10             	sub    esp,0x10
100e773d:	83 c0 08             	add    eax,0x8
100e7740:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
100e7747:	40 
100e7748:	c7 44 24 08 9a 99 19 	mov    DWORD PTR [esp+0x8],0x3e19999a
100e774f:	3e 
100e7750:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3e800000
100e7757:	3e 
100e7758:	c7 04 24 00 00 a0 40 	mov    DWORD PTR [esp],0x40a00000
100e775f:	50                   	push   eax
100e7760:	e8 7b 26 03 00       	call   0x10119de0
100e7765:	6a 01                	push   0x1
100e7767:	6a 00                	push   0x0
100e7769:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e776f:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100e7772:	83 c4 1c             	add    esp,0x1c
100e7775:	6a 64                	push   0x64
100e7777:	6a 00                	push   0x0
100e7779:	83 ec 08             	sub    esp,0x8
100e777c:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e7783:	3f 
100e7784:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e778b:	83 f8 01             	cmp    eax,0x1
100e778e:	75 07                	jne    0x100e7797
100e7790:	68 c0 4d 1b 10       	push   0x101b4dc0
100e7795:	eb 05                	jmp    0x100e779c
100e7797:	68 ec 4d 1b 10       	push   0x101b4dec
100e779c:	6a 01                	push   0x1
100e779e:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100e77a4:	e8 47 52 01 00       	call   0x100fc9f0
100e77a9:	83 c4 1c             	add    esp,0x1c
100e77ac:	5f                   	pop    edi
100e77ad:	5e                   	pop    esi
100e77ae:	8b e5                	mov    esp,ebp
100e77b0:	5d                   	pop    ebp
100e77b1:	c3                   	ret
