
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10028440 <.text+0x27440>:
10028440:	55                   	push   ebp
10028441:	8b ec                	mov    ebp,esp
10028443:	83 e4 f8             	and    esp,0xfffffff8
10028446:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10028449:	83 ec 14             	sub    esp,0x14
1002844c:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
10028452:	53                   	push   ebx
10028453:	56                   	push   esi
10028454:	8b f1                	mov    esi,ecx
10028456:	57                   	push   edi
10028457:	85 c0                	test   eax,eax
10028459:	75 12                	jne    0x1002846d
1002845b:	50                   	push   eax
1002845c:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
10028462:	83 c4 04             	add    esp,0x4
10028465:	85 c0                	test   eax,eax
10028467:	75 04                	jne    0x1002846d
10028469:	33 db                	xor    ebx,ebx
1002846b:	eb 03                	jmp    0x10028470
1002846d:	8b 58 7c             	mov    ebx,DWORD PTR [eax+0x7c]
10028470:	8b 45 20             	mov    eax,DWORD PTR [ebp+0x20]
10028473:	f3 0f 10 45 0c       	movss  xmm0,DWORD PTR [ebp+0xc]
10028478:	25 00 00 00 04       	and    eax,0x4000000
1002847d:	89 44 24 1c          	mov    DWORD PTR [esp+0x1c],eax
10028481:	74 04                	je     0x10028487
10028483:	f3 0f 58 c0          	addss  xmm0,xmm0
10028487:	8b 7d 1c             	mov    edi,DWORD PTR [ebp+0x1c]
1002848a:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
10028490:	85 db                	test   ebx,ebx
10028492:	0f 84 df 00 00 00    	je     0x10028577
10028498:	8b 03                	mov    eax,DWORD PTR [ebx]
1002849a:	8b cb                	mov    ecx,ebx
1002849c:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100284a2:	85 c0                	test   eax,eax
100284a4:	0f 84 cd 00 00 00    	je     0x10028577
100284aa:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100284ad:	83 c0 50             	add    eax,0x50
100284b0:	50                   	push   eax
100284b1:	e8 6a 0e 0f 00       	call   0x10119320
100284b6:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100284b9:	83 c4 04             	add    esp,0x4
100284bc:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100284bf:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
100284c4:	f3 0f 5c 41 08       	subss  xmm0,DWORD PTR [ecx+0x8]
100284c9:	f3 0f 10 50 0c       	movss  xmm2,DWORD PTR [eax+0xc]
100284ce:	f3 0f 5c 51 0c       	subss  xmm2,DWORD PTR [ecx+0xc]
100284d3:	0f 28 c8             	movaps xmm1,xmm0
100284d6:	f3 0f 11 44 24 14    	movss  DWORD PTR [esp+0x14],xmm0
100284dc:	f3 0f 59 c8          	mulss  xmm1,xmm0
100284e0:	0f 28 c2             	movaps xmm0,xmm2
100284e3:	f3 0f 11 54 24 18    	movss  DWORD PTR [esp+0x18],xmm2
100284e9:	f3 0f 59 c2          	mulss  xmm0,xmm2
100284ed:	f3 0f 58 c8          	addss  xmm1,xmm0
100284f1:	0f 5a c1             	cvtps2pd xmm0,xmm1
100284f4:	0f 57 c9             	xorps  xmm1,xmm1
100284f7:	66 0f 2e c8          	ucomisd xmm1,xmm0
100284fb:	77 06                	ja     0x10028503
100284fd:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10028501:	eb 05                	jmp    0x10028508
10028503:	e8 88 39 14 00       	call   0x1016be90
10028508:	0f 57 c9             	xorps  xmm1,xmm1
1002850b:	0f 57 d2             	xorps  xmm2,xmm2
1002850e:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
10028512:	0f 2e ca             	ucomiss xmm1,xmm2
10028515:	9f                   	lahf
10028516:	f6 c4 44             	test   ah,0x44
10028519:	7a 08                	jp     0x10028523
1002851b:	0f 57 db             	xorps  xmm3,xmm3
1002851e:	0f 57 c0             	xorps  xmm0,xmm0
10028521:	eb 1b                	jmp    0x1002853e
10028523:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
1002852a:	10 
1002852b:	f3 0f 5e c1          	divss  xmm0,xmm1
1002852f:	0f 28 d8             	movaps xmm3,xmm0
10028532:	f3 0f 59 44 24 18    	mulss  xmm0,DWORD PTR [esp+0x18]
10028538:	f3 0f 59 5c 24 14    	mulss  xmm3,DWORD PTR [esp+0x14]
1002853e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10028543:	f3 0f 10 48 2c       	movss  xmm1,DWORD PTR [eax+0x2c]
10028548:	f3 0f 59 c8          	mulss  xmm1,xmm0
1002854c:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
10028551:	f3 0f 59 c3          	mulss  xmm0,xmm3
10028555:	f3 0f 58 c8          	addss  xmm1,xmm0
10028559:	0f 2f d1             	comiss xmm2,xmm1
1002855c:	76 1c                	jbe    0x1002857a
1002855e:	83 be 14 02 00 00 19 	cmp    DWORD PTR [esi+0x214],0x19
10028565:	75 13                	jne    0x1002857a
10028567:	83 7c 24 1c 00       	cmp    DWORD PTR [esp+0x1c],0x0
1002856c:	74 0c                	je     0x1002857a
1002856e:	c7 47 34 09 00 00 00 	mov    DWORD PTR [edi+0x34],0x9
10028575:	eb 03                	jmp    0x1002857a
10028577:	0f 57 d2             	xorps  xmm2,xmm2
1002857a:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1002857d:	f3 0f 10 82 70 01 00 	movss  xmm0,DWORD PTR [edx+0x170]
10028584:	00 
10028585:	0f 2e c2             	ucomiss xmm0,xmm2
10028588:	9f                   	lahf
10028589:	f6 c4 44             	test   ah,0x44
1002858c:	0f 8b 3e 03 00 00    	jnp    0x100288d0
10028592:	8b 47 34             	mov    eax,DWORD PTR [edi+0x34]
10028595:	89 86 1c 02 00 00    	mov    DWORD PTR [esi+0x21c],eax
1002859b:	8b 47 34             	mov    eax,DWORD PTR [edi+0x34]
1002859e:	83 f8 13             	cmp    eax,0x13
100285a1:	77 7f                	ja     0x10028622
100285a3:	0f b6 80 e8 88 02 10 	movzx  eax,BYTE PTR [eax+0x100288e8]
100285aa:	ff 24 85 dc 88 02 10 	jmp    DWORD PTR [eax*4+0x100288dc]
100285b1:	83 be 14 02 00 00 19 	cmp    DWORD PTR [esi+0x214],0x19
100285b8:	74 1b                	je     0x100285d5
100285ba:	66 0f 6e 86 7c 03 00 	movd   xmm0,DWORD PTR [esi+0x37c]
100285c1:	00 
100285c2:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100285c5:	f3 0f 58 44 24 10    	addss  xmm0,DWORD PTR [esp+0x10]
100285cb:	f3 0f 2c c0          	cvttss2si eax,xmm0
100285cf:	89 86 7c 03 00 00    	mov    DWORD PTR [esi+0x37c],eax
100285d5:	8b 42 20             	mov    eax,DWORD PTR [edx+0x20]
100285d8:	83 ec 0c             	sub    esp,0xc
100285db:	8b cc                	mov    ecx,esp
100285dd:	51                   	push   ecx
100285de:	89 01                	mov    DWORD PTR [ecx],eax
100285e0:	8b 42 24             	mov    eax,DWORD PTR [edx+0x24]
100285e3:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100285e6:	8b 42 28             	mov    eax,DWORD PTR [edx+0x28]
100285e9:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100285ec:	8b ce                	mov    ecx,esi
100285ee:	8b 06                	mov    eax,DWORD PTR [esi]
100285f0:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
100285f7:	ff 50 70             	call   DWORD PTR [eax+0x70]
100285fa:	50                   	push   eax
100285fb:	8b 47 14             	mov    eax,DWORD PTR [edi+0x14]
100285fe:	83 ec 0c             	sub    esp,0xc
10028601:	8b cc                	mov    ecx,esp
10028603:	89 01                	mov    DWORD PTR [ecx],eax
10028605:	8b 47 18             	mov    eax,DWORD PTR [edi+0x18]
10028608:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
1002860b:	8b 47 1c             	mov    eax,DWORD PTR [edi+0x1c]
1002860e:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
10028611:	e8 ea 72 0f 00       	call   0x1011f900
10028616:	0f 57 c0             	xorps  xmm0,xmm0
10028619:	f3 0f 11 44 24 30    	movss  DWORD PTR [esp+0x30],xmm0
1002861f:	83 c4 20             	add    esp,0x20
10028622:	a1 fc 2e 22 10       	mov    eax,ds:0x10222efc
10028627:	48                   	dec    eax
10028628:	83 f8 03             	cmp    eax,0x3
1002862b:	0f 87 cf 01 00 00    	ja     0x10028800
10028631:	ff 24 85 fc 88 02 10 	jmp    DWORD PTR [eax*4+0x100288fc]
10028638:	f3 0f 11 54 24 10    	movss  DWORD PTR [esp+0x10],xmm2
1002863e:	eb e2                	jmp    0x10028622
10028640:	83 be 14 02 00 00 19 	cmp    DWORD PTR [esi+0x214],0x19
10028647:	0f 85 6d ff ff ff    	jne    0x100285ba
1002864d:	83 ba 10 01 00 00 01 	cmp    DWORD PTR [edx+0x110],0x1
10028654:	0f 85 7b ff ff ff    	jne    0x100285d5
1002865a:	6a 09                	push   0x9
1002865c:	6a 00                	push   0x0
1002865e:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10028664:	6a 03                	push   0x3
10028666:	6a 00                	push   0x0
10028668:	8d 58 5f             	lea    ebx,[eax+0x5f]
1002866b:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10028671:	83 c4 10             	add    esp,0x10
10028674:	83 f8 02             	cmp    eax,0x2
10028677:	7d 3d                	jge    0x100286b6
10028679:	53                   	push   ebx
1002867a:	6a 00                	push   0x0
1002867c:	83 ec 08             	sub    esp,0x8
1002867f:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10028686:	3f 
10028687:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002868e:	6a 01                	push   0x1
10028690:	6a 00                	push   0x0
10028692:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10028698:	83 c4 08             	add    esp,0x8
1002869b:	8b 04 85 24 20 21 10 	mov    eax,DWORD PTR [eax*4+0x10212024]
100286a2:	50                   	push   eax
100286a3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100286a6:	6a 02                	push   0x2
100286a8:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100286ae:	e8 3d 43 0d 00       	call   0x100fc9f0
100286b3:	83 c4 1c             	add    esp,0x1c
100286b6:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100286b9:	83 ec 0c             	sub    esp,0xc
100286bc:	f3 0f 10 05 84 68 22 	movss  xmm0,DWORD PTR ds:0x10226884
100286c3:	10 
100286c4:	8b cc                	mov    ecx,esp
100286c6:	f3 0f 11 44 24 1c    	movss  DWORD PTR [esp+0x1c],xmm0
100286cc:	8b 42 20             	mov    eax,DWORD PTR [edx+0x20]
100286cf:	89 01                	mov    DWORD PTR [ecx],eax
100286d1:	8b 42 24             	mov    eax,DWORD PTR [edx+0x24]
100286d4:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100286d7:	8b 42 28             	mov    eax,DWORD PTR [edx+0x28]
100286da:	51                   	push   ecx
100286db:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100286de:	8b 47 14             	mov    eax,DWORD PTR [edi+0x14]
100286e1:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100286e6:	68 c3 00 00 00       	push   0xc3
100286eb:	83 ec 0c             	sub    esp,0xc
100286ee:	8b cc                	mov    ecx,esp
100286f0:	89 01                	mov    DWORD PTR [ecx],eax
100286f2:	8b 47 18             	mov    eax,DWORD PTR [edi+0x18]
100286f5:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100286f8:	8b 47 1c             	mov    eax,DWORD PTR [edi+0x1c]
100286fb:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100286fe:	e8 fd 71 0f 00       	call   0x1011f900
10028703:	e9 17 ff ff ff       	jmp    0x1002861f
10028708:	83 be 7c 03 00 00 32 	cmp    DWORD PTR [esi+0x37c],0x32
1002870f:	0f 8c eb 00 00 00    	jl     0x10028800
10028715:	83 be 14 02 00 00 19 	cmp    DWORD PTR [esi+0x214],0x19
1002871c:	0f 84 de 00 00 00    	je     0x10028800
10028722:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10028725:	8b ce                	mov    ecx,esi
10028727:	c7 80 10 01 00 00 01 	mov    DWORD PTR [eax+0x110],0x1
1002872e:	00 00 00 
10028731:	8b 06                	mov    eax,DWORD PTR [esi]
10028733:	ff 90 6c 01 00 00    	call   DWORD PTR [eax+0x16c]
10028739:	8b ce                	mov    ecx,esi
1002873b:	e8 30 93 09 00       	call   0x100c1a70
10028740:	8b 06                	mov    eax,DWORD PTR [esi]
10028742:	8b ce                	mov    ecx,esi
10028744:	6a 19                	push   0x19
10028746:	ff 90 b0 01 00 00    	call   DWORD PTR [eax+0x1b0]
1002874c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002874f:	6a 64                	push   0x64
10028751:	6a 00                	push   0x0
10028753:	83 ec 08             	sub    esp,0x8
10028756:	c7 86 7c 03 00 00 00 	mov    DWORD PTR [esi+0x37c],0x0
1002875d:	00 00 00 
10028760:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10028767:	3f 
10028768:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002876f:	68 98 bf 1a 10       	push   0x101abf98
10028774:	6a 02                	push   0x2
10028776:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002877c:	e8 6f 42 0d 00       	call   0x100fc9f0
10028781:	eb 7a                	jmp    0x100287fd
10028783:	83 be 7c 03 00 00 46 	cmp    DWORD PTR [esi+0x37c],0x46
1002878a:	eb 83                	jmp    0x1002870f
1002878c:	83 be 7c 03 00 00 78 	cmp    DWORD PTR [esi+0x37c],0x78
10028793:	7c 6b                	jl     0x10028800
10028795:	83 be 14 02 00 00 19 	cmp    DWORD PTR [esi+0x214],0x19
1002879c:	74 62                	je     0x10028800
1002879e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100287a1:	8b ce                	mov    ecx,esi
100287a3:	c7 80 10 01 00 00 01 	mov    DWORD PTR [eax+0x110],0x1
100287aa:	00 00 00 
100287ad:	8b 06                	mov    eax,DWORD PTR [esi]
100287af:	ff 90 6c 01 00 00    	call   DWORD PTR [eax+0x16c]
100287b5:	8b ce                	mov    ecx,esi
100287b7:	e8 b4 92 09 00       	call   0x100c1a70
100287bc:	8b 06                	mov    eax,DWORD PTR [esi]
100287be:	8b ce                	mov    ecx,esi
100287c0:	6a 19                	push   0x19
100287c2:	ff 90 b0 01 00 00    	call   DWORD PTR [eax+0x1b0]
100287c8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100287cb:	6a 64                	push   0x64
100287cd:	6a 00                	push   0x0
100287cf:	83 ec 08             	sub    esp,0x8
100287d2:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100287d9:	3f 
100287da:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100287e1:	68 98 bf 1a 10       	push   0x101abf98
100287e6:	6a 02                	push   0x2
100287e8:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100287ee:	e8 fd 41 0d 00       	call   0x100fc9f0
100287f3:	c7 86 7c 03 00 00 00 	mov    DWORD PTR [esi+0x37c],0x0
100287fa:	00 00 00 
100287fd:	83 c4 1c             	add    esp,0x1c
10028800:	8b 5d 20             	mov    ebx,DWORD PTR [ebp+0x20]
10028803:	83 fb 02             	cmp    ebx,0x2
10028806:	74 17                	je     0x1002881f
10028808:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002880b:	83 b8 10 01 00 00 01 	cmp    DWORD PTR [eax+0x110],0x1
10028812:	74 0b                	je     0x1002881f
10028814:	0f 57 c9             	xorps  xmm1,xmm1
10028817:	f3 0f 11 4c 24 10    	movss  DWORD PTR [esp+0x10],xmm1
1002881d:	eb 06                	jmp    0x10028825
1002881f:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
10028825:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10028828:	83 ec 0c             	sub    esp,0xc
1002882b:	8b cc                	mov    ecx,esp
1002882d:	0f 28 c1             	movaps xmm0,xmm1
10028830:	f3 0f 59 05 a0 1e 1a 	mulss  xmm0,DWORD PTR ds:0x101a1ea0
10028837:	10 
10028838:	8b 42 20             	mov    eax,DWORD PTR [edx+0x20]
1002883b:	89 01                	mov    DWORD PTR [ecx],eax
1002883d:	8b 42 24             	mov    eax,DWORD PTR [edx+0x24]
10028840:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
10028843:	8b 42 28             	mov    eax,DWORD PTR [edx+0x28]
10028846:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
10028849:	8b 06                	mov    eax,DWORD PTR [esi]
1002884b:	51                   	push   ecx
1002884c:	8b ce                	mov    ecx,esi
1002884e:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10028853:	ff 50 70             	call   DWORD PTR [eax+0x70]
10028856:	50                   	push   eax
10028857:	8b 47 14             	mov    eax,DWORD PTR [edi+0x14]
1002885a:	83 ec 0c             	sub    esp,0xc
1002885d:	8b cc                	mov    ecx,esp
1002885f:	89 01                	mov    DWORD PTR [ecx],eax
10028861:	8b 47 18             	mov    eax,DWORD PTR [edi+0x18]
10028864:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
10028867:	8b 47 1c             	mov    eax,DWORD PTR [edi+0x1c]
1002886a:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1002886d:	e8 8e 70 0f 00       	call   0x1011f900
10028872:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
10028877:	83 c4 20             	add    esp,0x20
1002887a:	53                   	push   ebx
1002887b:	57                   	push   edi
1002887c:	83 ec 0c             	sub    esp,0xc
1002887f:	8b c4                	mov    eax,esp
10028881:	51                   	push   ecx
10028882:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10028886:	8b ce                	mov    ecx,esi
10028888:	f3 0f 10 45 14       	movss  xmm0,DWORD PTR [ebp+0x14]
1002888d:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10028892:	f3 0f 10 45 18       	movss  xmm0,DWORD PTR [ebp+0x18]
10028897:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1002889c:	8b 06                	mov    eax,DWORD PTR [esi]
1002889e:	f3 0f 10 44 24 28    	movss  xmm0,DWORD PTR [esp+0x28]
100288a4:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100288a9:	ff 50 74             	call   DWORD PTR [eax+0x74]
100288ac:	83 fb 02             	cmp    ebx,0x2
100288af:	74 06                	je     0x100288b7
100288b1:	83 7f 34 09          	cmp    DWORD PTR [edi+0x34],0x9
100288b5:	75 19                	jne    0x100288d0
100288b7:	f3 0f 10 44 24 10    	movss  xmm0,DWORD PTR [esp+0x10]
100288bd:	53                   	push   ebx
100288be:	51                   	push   ecx
100288bf:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100288c4:	56                   	push   esi
100288c5:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100288c8:	e8 73 2d 0f 00       	call   0x1011b640
100288cd:	83 c4 10             	add    esp,0x10
100288d0:	5f                   	pop    edi
100288d1:	5e                   	pop    esi
100288d2:	5b                   	pop    ebx
100288d3:	8b e5                	mov    esp,ebp
100288d5:	5d                   	pop    ebp
100288d6:	c2 1c 00             	ret    0x1c
