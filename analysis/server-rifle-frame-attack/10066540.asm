
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10066540 <.text+0x65540>:
10066540:	55                   	push   ebp
10066541:	8b ec                	mov    ebp,esp
10066543:	83 e4 f8             	and    esp,0xfffffff8
10066546:	83 ec 14             	sub    esp,0x14
10066549:	53                   	push   ebx
1006654a:	56                   	push   esi
1006654b:	57                   	push   edi
1006654c:	8b f9                	mov    edi,ecx
1006654e:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
10066554:	8b d1                	mov    edx,ecx
10066556:	85 c9                	test   ecx,ecx
10066558:	0f 84 e5 00 00 00    	je     0x10066643
1006655e:	80 bf 06 01 00 00 00 	cmp    BYTE PTR [edi+0x106],0x0
10066565:	0f 84 e9 00 00 00    	je     0x10066654
1006656b:	8b 71 04             	mov    esi,DWORD PTR [ecx+0x4]
1006656e:	f7 86 84 01 00 00 00 	test   DWORD PTR [esi+0x184],0x1000
10066575:	10 00 00 
10066578:	0f 84 cd 00 00 00    	je     0x1006664b
1006657e:	f3 0f 10 81 f0 21 00 	movss  xmm0,DWORD PTR [ecx+0x21f0]
10066585:	00 
10066586:	0f 2f 05 90 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1390
1006658d:	0f 82 b8 00 00 00    	jb     0x1006664b
10066593:	80 b9 bc 03 00 00 00 	cmp    BYTE PTR [ecx+0x3bc],0x0
1006659a:	0f 85 ab 00 00 00    	jne    0x1006664b
100665a0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100665a5:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100665a9:	0f 2f 81 c0 03 00 00 	comiss xmm0,DWORD PTR [ecx+0x3c0]
100665b0:	0f 86 95 00 00 00    	jbe    0x1006664b
100665b6:	ff b6 0c 02 00 00    	push   DWORD PTR [esi+0x20c]
100665bc:	6a 00                	push   0x0
100665be:	ff 35 c4 66 22 10    	push   DWORD PTR ds:0x102266c4
100665c4:	6a 08                	push   0x8
100665c6:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100665cc:	6a 01                	push   0x1
100665ce:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100665d4:	83 c4 14             	add    esp,0x14
100665d7:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100665dd:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
100665e3:	6a 64                	push   0x64
100665e5:	6a 00                	push   0x0
100665e7:	83 ec 08             	sub    esp,0x8
100665ea:	c6 80 bc 03 00 00 01 	mov    BYTE PTR [eax+0x3bc],0x1
100665f1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100665f6:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
100665fc:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10066603:	3f 
10066604:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1006660b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006660f:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10066616:	10 
10066617:	68 ec 76 1b 10       	push   0x101b76ec
1006661c:	6a 02                	push   0x2
1006661e:	f3 0f 11 81 c0 03 00 	movss  DWORD PTR [ecx+0x3c0],xmm0
10066625:	00 
10066626:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1006662c:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006662f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10066635:	e8 b6 63 09 00       	call   0x100fc9f0
1006663a:	8b 97 60 01 00 00    	mov    edx,DWORD PTR [edi+0x160]
10066640:	83 c4 1c             	add    esp,0x1c
10066643:	85 d2                	test   edx,edx
10066645:	0f 84 41 01 00 00    	je     0x1006678c
1006664b:	80 bf 06 01 00 00 00 	cmp    BYTE PTR [edi+0x106],0x0
10066652:	75 1c                	jne    0x10066670
10066654:	83 bf f8 01 00 00 00 	cmp    DWORD PTR [edi+0x1f8],0x0
1006665b:	0f 8e 2b 01 00 00    	jle    0x1006678c
10066661:	c7 87 f8 01 00 00 00 	mov    DWORD PTR [edi+0x1f8],0x0
10066668:	00 00 00 
1006666b:	e9 1c 01 00 00       	jmp    0x1006678c
10066670:	8b 87 f8 01 00 00    	mov    eax,DWORD PTR [edi+0x1f8]
10066676:	83 f8 01             	cmp    eax,0x1
10066679:	0f 85 9c 00 00 00    	jne    0x1006671b
1006667f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066684:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10066688:	0f 2f 87 fc 01 00 00 	comiss xmm0,DWORD PTR [edi+0x1fc]
1006668f:	0f 86 f7 00 00 00    	jbe    0x1006678c
10066695:	c7 87 f8 01 00 00 02 	mov    DWORD PTR [edi+0x1f8],0x2
1006669c:	00 00 00 
1006669f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100666a4:	6a 64                	push   0x64
100666a6:	6a 00                	push   0x0
100666a8:	83 ec 08             	sub    esp,0x8
100666ab:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100666af:	0f 5a c0             	cvtps2pd xmm0,xmm0
100666b2:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100666b9:	3f 
100666ba:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100666c1:	68 90 77 1b 10       	push   0x101b7790
100666c6:	6a 01                	push   0x1
100666c8:	f2 0f 58 05 00 99 1a 	addsd  xmm0,QWORD PTR ds:0x101a9900
100666cf:	10 
100666d0:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100666d4:	f3 0f 11 87 fc 01 00 	movss  DWORD PTR [edi+0x1fc],xmm0
100666db:	00 
100666dc:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
100666df:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100666e5:	e8 06 63 09 00       	call   0x100fc9f0
100666ea:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
100666f0:	83 c4 10             	add    esp,0x10
100666f3:	c7 44 24 08 00 00 70 	mov    DWORD PTR [esp+0x8],0x41700000
100666fa:	41 
100666fb:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10066702:	00 
10066703:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1006670a:	e8 a1 2a 09 00       	call   0x100f91b0
1006670f:	8b 87 f8 01 00 00    	mov    eax,DWORD PTR [edi+0x1f8]
10066715:	8b 97 60 01 00 00    	mov    edx,DWORD PTR [edi+0x160]
1006671b:	83 f8 02             	cmp    eax,0x2
1006671e:	75 6c                	jne    0x1006678c
10066720:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066725:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10066729:	0f 2f 87 fc 01 00 00 	comiss xmm0,DWORD PTR [edi+0x1fc]
10066730:	76 5a                	jbe    0x1006678c
10066732:	6a 64                	push   0x64
10066734:	6a 00                	push   0x0
10066736:	83 ec 08             	sub    esp,0x8
10066739:	c7 87 f8 01 00 00 00 	mov    DWORD PTR [edi+0x1f8],0x0
10066740:	00 00 00 
10066743:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
10066746:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1006674d:	3f 
1006674e:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10066755:	68 b4 77 1b 10       	push   0x101b77b4
1006675a:	6a 01                	push   0x1
1006675c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10066762:	e8 89 62 09 00       	call   0x100fc9f0
10066767:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1006676d:	83 c4 10             	add    esp,0x10
10066770:	c7 44 24 08 00 00 70 	mov    DWORD PTR [esp+0x8],0xc1700000
10066777:	c1 
10066778:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1006677f:	00 
10066780:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10066787:	e8 24 2a 09 00       	call   0x100f91b0
1006678c:	8b 8f 00 02 00 00    	mov    ecx,DWORD PTR [edi+0x200]
10066792:	85 c9                	test   ecx,ecx
10066794:	74 2e                	je     0x100667c4
10066796:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006679b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006679f:	0f 2f 87 04 02 00 00 	comiss xmm0,DWORD PTR [edi+0x204]
100667a6:	76 1c                	jbe    0x100667c4
100667a8:	83 f9 02             	cmp    ecx,0x2
100667ab:	75 06                	jne    0x100667b3
100667ad:	ff 8f e4 01 00 00    	dec    DWORD PTR [edi+0x1e4]
100667b3:	8b cf                	mov    ecx,edi
100667b5:	c7 87 00 02 00 00 00 	mov    DWORD PTR [edi+0x200],0x0
100667bc:	00 00 00 
100667bf:	e8 cc 13 00 00       	call   0x10067b90
100667c4:	83 bf 40 01 00 00 02 	cmp    DWORD PTR [edi+0x140],0x2
100667cb:	0f 85 1f 01 00 00    	jne    0x100668f0
100667d1:	6a 00                	push   0x0
100667d3:	68 80 00 00 00       	push   0x80
100667d8:	83 ec 08             	sub    esp,0x8
100667db:	c7 44 24 24 00 00 00 	mov    DWORD PTR [esp+0x24],0x0
100667e2:	00 
100667e3:	8d 44 24 24          	lea    eax,[esp+0x24]
100667e7:	c7 44 24 28 00 00 00 	mov    DWORD PTR [esp+0x28],0x0
100667ee:	00 
100667ef:	c7 44 24 2c 00 00 00 	mov    DWORD PTR [esp+0x2c],0x0
100667f6:	00 
100667f7:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x3f000000
100667fe:	3f 
100667ff:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
10066806:	50                   	push   eax
10066807:	ff b7 60 01 00 00    	push   DWORD PTR [edi+0x160]
1006680d:	e8 ee 33 0b 00       	call   0x10119c00
10066812:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10066818:	83 c4 18             	add    esp,0x18
1006681b:	f7 80 b0 22 00 00 01 	test   DWORD PTR [eax+0x22b0],0x801
10066822:	08 00 00 
10066825:	0f 84 ad 00 00 00    	je     0x100668d8
1006682b:	ff 87 48 01 00 00    	inc    DWORD PTR [edi+0x148]
10066831:	83 ec 08             	sub    esp,0x8
10066834:	8b f0                	mov    esi,eax
10066836:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x40000000
1006683d:	40 
1006683e:	c7 04 24 9a 99 19 3e 	mov    DWORD PTR [esp],0x3e19999a
10066845:	6a 09                	push   0x9
10066847:	6a 05                	push   0x5
10066849:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1006684f:	83 c4 04             	add    esp,0x4
10066852:	66 0f 6e c0          	movd   xmm0,eax
10066856:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10066859:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1006685e:	6a 09                	push   0x9
10066860:	6a 05                	push   0x5
10066862:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10066868:	83 c4 04             	add    esp,0x4
1006686b:	66 0f 6e c0          	movd   xmm0,eax
1006686f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10066872:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10066875:	83 c0 08             	add    eax,0x8
10066878:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1006687d:	50                   	push   eax
1006687e:	e8 5d 35 0b 00       	call   0x10119de0
10066883:	6a 02                	push   0x2
10066885:	6a 00                	push   0x0
10066887:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1006688d:	83 c4 1c             	add    esp,0x1c
10066890:	83 f8 02             	cmp    eax,0x2
10066893:	75 43                	jne    0x100668d8
10066895:	6a 0f                	push   0xf
10066897:	6a 00                	push   0x0
10066899:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1006689f:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
100668a5:	83 c4 08             	add    esp,0x8
100668a8:	83 c0 5a             	add    eax,0x5a
100668ab:	50                   	push   eax
100668ac:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100668af:	6a 00                	push   0x0
100668b1:	83 ec 08             	sub    esp,0x8
100668b4:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100668bb:	3f 
100668bc:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100668c3:	68 30 8b 1a 10       	push   0x101a8b30
100668c8:	6a 00                	push   0x0
100668ca:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100668d0:	e8 1b 61 09 00       	call   0x100fc9f0
100668d5:	83 c4 1c             	add    esp,0x1c
100668d8:	8b 87 48 01 00 00    	mov    eax,DWORD PTR [edi+0x148]
100668de:	3b 87 44 01 00 00    	cmp    eax,DWORD PTR [edi+0x144]
100668e4:	7c 0a                	jl     0x100668f0
100668e6:	8b 07                	mov    eax,DWORD PTR [edi]
100668e8:	8b cf                	mov    ecx,edi
100668ea:	ff 90 7c 01 00 00    	call   DWORD PTR [eax+0x17c]
100668f0:	83 bf 40 01 00 00 01 	cmp    DWORD PTR [edi+0x140],0x1
100668f7:	0f 85 bd 00 00 00    	jne    0x100669ba
100668fd:	8b 8f 28 01 00 00    	mov    ecx,DWORD PTR [edi+0x128]
10066903:	85 c9                	test   ecx,ecx
10066905:	0f 84 85 00 00 00    	je     0x10066990
1006690b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066910:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10066914:	0f 2f 87 2c 01 00 00 	comiss xmm0,DWORD PTR [edi+0x12c]
1006691b:	76 73                	jbe    0x10066990
1006691d:	0f 5a c0             	cvtps2pd xmm0,xmm0
10066920:	6a 00                	push   0x0
10066922:	6a 01                	push   0x1
10066924:	6a 0b                	push   0xb
10066926:	8b cf                	mov    ecx,edi
10066928:	f2 0f 58 05 00 99 1a 	addsd  xmm0,QWORD PTR ds:0x101a9900
1006692f:	10 
10066930:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10066934:	f3 0f 11 87 cc 01 00 	movss  DWORD PTR [edi+0x1cc],xmm0
1006693b:	00 
1006693c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066941:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10066945:	0f 5a c0             	cvtps2pd xmm0,xmm0
10066948:	f2 0f 58 05 28 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e28
1006694f:	10 
10066950:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10066954:	f3 0f 11 87 d8 01 00 	movss  DWORD PTR [edi+0x1d8],xmm0
1006695b:	00 
1006695c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066961:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10066965:	8b 07                	mov    eax,DWORD PTR [edi]
10066967:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006696a:	c7 87 28 01 00 00 00 	mov    DWORD PTR [edi+0x128],0x0
10066971:	00 00 00 
10066974:	f2 0f 58 05 00 99 1a 	addsd  xmm0,QWORD PTR ds:0x101a9900
1006697b:	10 
1006697c:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10066980:	f3 0f 11 87 2c 01 00 	movss  DWORD PTR [edi+0x12c],xmm0
10066987:	00 
10066988:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006698e:	eb 2a                	jmp    0x100669ba
10066990:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066995:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10066999:	0f 2f 87 2c 01 00 00 	comiss xmm0,DWORD PTR [edi+0x12c]
100669a0:	76 18                	jbe    0x100669ba
100669a2:	85 c9                	test   ecx,ecx
100669a4:	75 14                	jne    0x100669ba
100669a6:	8b 07                	mov    eax,DWORD PTR [edi]
100669a8:	8b cf                	mov    ecx,edi
100669aa:	c7 87 40 01 00 00 02 	mov    DWORD PTR [edi+0x140],0x2
100669b1:	00 00 00 
100669b4:	ff 90 78 01 00 00    	call   DWORD PTR [eax+0x178]
100669ba:	80 bf 06 01 00 00 00 	cmp    BYTE PTR [edi+0x106],0x0
100669c1:	0f 84 00 01 00 00    	je     0x10066ac7
100669c7:	80 3d 77 64 22 10 00 	cmp    BYTE PTR ds:0x10226477,0x0
100669ce:	0f 84 f3 00 00 00    	je     0x10066ac7
100669d4:	8b 07                	mov    eax,DWORD PTR [edi]
100669d6:	8b cf                	mov    ecx,edi
100669d8:	6a 00                	push   0x0
100669da:	6a 01                	push   0x1
100669dc:	6a 08                	push   0x8
100669de:	c6 87 06 01 00 00 00 	mov    BYTE PTR [edi+0x106],0x0
100669e5:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100669eb:	8b cf                	mov    ecx,edi
100669ed:	e8 6e 05 00 00       	call   0x10066f60
100669f2:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
100669f8:	80 b8 bc 03 00 00 00 	cmp    BYTE PTR [eax+0x3bc],0x0
100669ff:	74 71                	je     0x10066a72
10066a01:	c6 80 bc 03 00 00 00 	mov    BYTE PTR [eax+0x3bc],0x0
10066a08:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10066a0e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10066a11:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10066a17:	6a 00                	push   0x0
10066a19:	ff 35 c4 66 22 10    	push   DWORD PTR ds:0x102266c4
10066a1f:	6a 08                	push   0x8
10066a21:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10066a27:	6a 00                	push   0x0
10066a29:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10066a2f:	83 c4 14             	add    esp,0x14
10066a32:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10066a38:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10066a3e:	6a 64                	push   0x64
10066a40:	6a 00                	push   0x0
10066a42:	83 ec 08             	sub    esp,0x8
10066a45:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10066a48:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10066a4f:	3f 
10066a50:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10066a57:	68 14 77 1b 10       	push   0x101b7714
10066a5c:	6a 02                	push   0x2
10066a5e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10066a64:	e8 87 5f 09 00       	call   0x100fc9f0
10066a69:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10066a6f:	83 c4 1c             	add    esp,0x1c
10066a72:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10066a75:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10066a7b:	6a 00                	push   0x0
10066a7d:	ff 35 cc 65 22 10    	push   DWORD PTR ds:0x102265cc
10066a83:	6a 01                	push   0x1
10066a85:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10066a8b:	83 c4 0c             	add    esp,0xc
10066a8e:	c7 04 24 00 80 26 44 	mov    DWORD PTR [esp],0x44268000
10066a95:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10066a9b:	6a 00                	push   0x0
10066a9d:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10066aa3:	6a 00                	push   0x0
10066aa5:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10066aab:	83 c4 0c             	add    esp,0xc
10066aae:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10066ab4:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10066aba:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10066abd:	c7 80 74 02 00 00 00 	mov    DWORD PTR [eax+0x274],0x42b40000
10066ac4:	00 b4 42 
10066ac7:	80 bf 08 02 00 00 00 	cmp    BYTE PTR [edi+0x208],0x0
10066ace:	74 0a                	je     0x10066ada
10066ad0:	8b 07                	mov    eax,DWORD PTR [edi]
10066ad2:	8b cf                	mov    ecx,edi
10066ad4:	ff 90 c0 01 00 00    	call   DWORD PTR [eax+0x1c0]
10066ada:	8a 9f 04 01 00 00    	mov    bl,BYTE PTR [edi+0x104]
10066ae0:	84 db                	test   bl,bl
10066ae2:	74 1f                	je     0x10066b03
10066ae4:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10066aea:	f6 80 b0 22 00 00 01 	test   BYTE PTR [eax+0x22b0],0x1
10066af1:	74 10                	je     0x10066b03
10066af3:	80 bf 05 01 00 00 00 	cmp    BYTE PTR [edi+0x105],0x0
10066afa:	75 07                	jne    0x10066b03
10066afc:	c6 87 05 01 00 00 01 	mov    BYTE PTR [edi+0x105],0x1
10066b03:	8b b7 28 01 00 00    	mov    esi,DWORD PTR [edi+0x128]
10066b09:	83 fe 02             	cmp    esi,0x2
10066b0c:	75 10                	jne    0x10066b1e
10066b0e:	84 db                	test   bl,bl
10066b10:	75 0c                	jne    0x10066b1e
10066b12:	c7 87 28 01 00 00 00 	mov    DWORD PTR [edi+0x128],0x0
10066b19:	00 00 00 
10066b1c:	33 f6                	xor    esi,esi
10066b1e:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10066b24:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10066b27:	f3 0f 10 48 24       	movss  xmm1,DWORD PTR [eax+0x24]
10066b2c:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
10066b31:	f3 0f 59 c0          	mulss  xmm0,xmm0
10066b35:	f3 0f 59 c9          	mulss  xmm1,xmm1
10066b39:	f3 0f 58 c1          	addss  xmm0,xmm1
10066b3d:	0f 57 c9             	xorps  xmm1,xmm1
10066b40:	0f 5a c0             	cvtps2pd xmm0,xmm0
10066b43:	66 0f 2e c8          	ucomisd xmm1,xmm0
10066b47:	77 06                	ja     0x10066b4f
10066b49:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10066b4d:	eb 05                	jmp    0x10066b54
10066b4f:	e8 3c 53 10 00       	call   0x1016be90
10066b54:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10066b58:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
10066b5e:	84 db                	test   bl,bl
10066b60:	0f 85 dd 03 00 00    	jne    0x10066f43
10066b66:	83 fe 02             	cmp    esi,0x2
10066b69:	0f 84 d4 03 00 00    	je     0x10066f43
10066b6f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066b74:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10066b78:	0f 2f 87 cc 01 00 00 	comiss xmm0,DWORD PTR [edi+0x1cc]
10066b7f:	0f 86 be 03 00 00    	jbe    0x10066f43
10066b85:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
10066b8b:	e8 10 f2 08 00       	call   0x100f5da0
10066b90:	85 c0                	test   eax,eax
10066b92:	0f 84 a4 00 00 00    	je     0x10066c3c
10066b98:	38 9f 78 01 00 00    	cmp    BYTE PTR [edi+0x178],bl
10066b9e:	0f 85 98 00 00 00    	jne    0x10066c3c
10066ba4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066ba9:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10066bad:	0f 2f 87 d4 01 00 00 	comiss xmm0,DWORD PTR [edi+0x1d4]
10066bb4:	0f 86 82 00 00 00    	jbe    0x10066c3c
10066bba:	83 bf 28 01 00 00 00 	cmp    DWORD PTR [edi+0x128],0x0
10066bc1:	0f 85 fa 00 00 00    	jne    0x10066cc1
10066bc7:	8b 07                	mov    eax,DWORD PTR [edi]
10066bc9:	8b cf                	mov    ecx,edi
10066bcb:	6a 00                	push   0x0
10066bcd:	6a 01                	push   0x1
10066bcf:	6a 14                	push   0x14
10066bd1:	c7 87 28 01 00 00 05 	mov    DWORD PTR [edi+0x128],0x5
10066bd8:	00 00 00 
10066bdb:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10066be1:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10066be7:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10066bea:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10066bf0:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10066bf3:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10066bf9:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10066bff:	83 c4 04             	add    esp,0x4
10066c02:	50                   	push   eax
10066c03:	e8 88 87 fa ff       	call   0x1000f390
10066c08:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066c0d:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
10066c11:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
10066c17:	0f 28 c1             	movaps xmm0,xmm1
10066c1a:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10066c1e:	f3 0f 11 87 cc 01 00 	movss  DWORD PTR [edi+0x1cc],xmm0
10066c25:	00 
10066c26:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066c2b:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
10066c2f:	f3 0f 11 8f 2c 01 00 	movss  DWORD PTR [edi+0x12c],xmm1
10066c36:	00 
10066c37:	e9 82 00 00 00       	jmp    0x10066cbe
10066c3c:	83 bf 28 01 00 00 05 	cmp    DWORD PTR [edi+0x128],0x5
10066c43:	75 7c                	jne    0x10066cc1
10066c45:	80 bf 04 01 00 00 00 	cmp    BYTE PTR [edi+0x104],0x0
10066c4c:	75 73                	jne    0x10066cc1
10066c4e:	8b 07                	mov    eax,DWORD PTR [edi]
10066c50:	8b cf                	mov    ecx,edi
10066c52:	6a 00                	push   0x0
10066c54:	6a 01                	push   0x1
10066c56:	6a 15                	push   0x15
10066c58:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10066c5e:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10066c64:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10066c67:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10066c6d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10066c70:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10066c76:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10066c7c:	83 c4 04             	add    esp,0x4
10066c7f:	50                   	push   eax
10066c80:	e8 0b 87 fa ff       	call   0x1000f390
10066c85:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066c8a:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
10066c8e:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
10066c94:	0f 28 c1             	movaps xmm0,xmm1
10066c97:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10066c9b:	f3 0f 11 87 cc 01 00 	movss  DWORD PTR [edi+0x1cc],xmm0
10066ca2:	00 
10066ca3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066ca8:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
10066cac:	c7 87 28 01 00 00 00 	mov    DWORD PTR [edi+0x128],0x0
10066cb3:	00 00 00 
10066cb6:	f3 0f 11 8f d8 01 00 	movss  DWORD PTR [edi+0x1d8],xmm1
10066cbd:	00 
10066cbe:	83 c4 08             	add    esp,0x8
10066cc1:	f3 0f 10 44 24 10    	movss  xmm0,DWORD PTR [esp+0x10]
10066cc7:	0f 57 c9             	xorps  xmm1,xmm1
10066cca:	0f 2f c1             	comiss xmm0,xmm1
10066ccd:	0f 86 b6 00 00 00    	jbe    0x10066d89
10066cd3:	80 bf 04 01 00 00 00 	cmp    BYTE PTR [edi+0x104],0x0
10066cda:	0f 85 a9 00 00 00    	jne    0x10066d89
10066ce0:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10066ce6:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10066ce9:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
10066cf0:	00 04 00 
10066cf3:	0f 84 90 00 00 00    	je     0x10066d89
10066cf9:	8b 87 28 01 00 00    	mov    eax,DWORD PTR [edi+0x128]
10066cff:	83 f8 05             	cmp    eax,0x5
10066d02:	0f 84 81 00 00 00    	je     0x10066d89
10066d08:	83 f8 01             	cmp    eax,0x1
10066d0b:	74 7c                	je     0x10066d89
10066d0d:	8b 07                	mov    eax,DWORD PTR [edi]
10066d0f:	8b cf                	mov    ecx,edi
10066d11:	6a 00                	push   0x0
10066d13:	6a 01                	push   0x1
10066d15:	6a 09                	push   0x9
10066d17:	c7 87 28 01 00 00 01 	mov    DWORD PTR [edi+0x128],0x1
10066d1e:	00 00 00 
10066d21:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10066d27:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10066d2d:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10066d30:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10066d36:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10066d39:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10066d3f:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10066d45:	83 c4 04             	add    esp,0x4
10066d48:	50                   	push   eax
10066d49:	e8 42 86 fa ff       	call   0x1000f390
10066d4e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066d53:	83 c4 08             	add    esp,0x8
10066d56:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
10066d5a:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
10066d60:	0f 28 c1             	movaps xmm0,xmm1
10066d63:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10066d67:	f3 0f 11 87 cc 01 00 	movss  DWORD PTR [edi+0x1cc],xmm0
10066d6e:	00 
10066d6f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066d74:	f3 0f 10 44 24 10    	movss  xmm0,DWORD PTR [esp+0x10]
10066d7a:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
10066d7e:	f3 0f 11 8f 2c 01 00 	movss  DWORD PTR [edi+0x12c],xmm1
10066d85:	00 
10066d86:	0f 57 c9             	xorps  xmm1,xmm1
10066d89:	8a 87 04 01 00 00    	mov    al,BYTE PTR [edi+0x104]
10066d8f:	84 c0                	test   al,al
10066d91:	0f 85 ac 01 00 00    	jne    0x10066f43
10066d97:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10066d9d:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
10066da0:	f7 81 a8 01 00 00 00 	test   DWORD PTR [ecx+0x1a8],0x40000
10066da7:	00 04 00 
10066daa:	0f 84 da 00 00 00    	je     0x10066e8a
10066db0:	0f 2f c1             	comiss xmm0,xmm1
10066db3:	0f 86 d1 00 00 00    	jbe    0x10066e8a
10066db9:	8b 87 28 01 00 00    	mov    eax,DWORD PTR [edi+0x128]
10066dbf:	83 f8 05             	cmp    eax,0x5
10066dc2:	0f 84 c2 00 00 00    	je     0x10066e8a
10066dc8:	83 f8 01             	cmp    eax,0x1
10066dcb:	0f 85 b9 00 00 00    	jne    0x10066e8a
10066dd1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066dd6:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10066dda:	0f 2f 87 2c 01 00 00 	comiss xmm0,DWORD PTR [edi+0x12c]
10066de1:	0f 86 a3 00 00 00    	jbe    0x10066e8a
10066de7:	f3 0f 10 49 24       	movss  xmm1,DWORD PTR [ecx+0x24]
10066dec:	f3 0f 10 41 20       	movss  xmm0,DWORD PTR [ecx+0x20]
10066df1:	f3 0f 59 c0          	mulss  xmm0,xmm0
10066df5:	f3 0f 59 c9          	mulss  xmm1,xmm1
10066df9:	f3 0f 58 c1          	addss  xmm0,xmm1
10066dfd:	0f 57 c9             	xorps  xmm1,xmm1
10066e00:	0f 5a c0             	cvtps2pd xmm0,xmm0
10066e03:	66 0f 2e c8          	ucomisd xmm1,xmm0
10066e07:	77 06                	ja     0x10066e0f
10066e09:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10066e0d:	eb 05                	jmp    0x10066e14
10066e0f:	e8 7c 50 10 00       	call   0x1016be90
10066e14:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10066e18:	0f 57 c9             	xorps  xmm1,xmm1
10066e1b:	0f 2e c1             	ucomiss xmm0,xmm1
10066e1e:	9f                   	lahf
10066e1f:	f6 c4 44             	test   ah,0x44
10066e22:	7b 66                	jnp    0x10066e8a
10066e24:	8b 07                	mov    eax,DWORD PTR [edi]
10066e26:	8b cf                	mov    ecx,edi
10066e28:	6a 00                	push   0x0
10066e2a:	6a 01                	push   0x1
10066e2c:	6a 0a                	push   0xa
10066e2e:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10066e34:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10066e3a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10066e3d:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10066e43:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10066e46:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10066e4c:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10066e52:	83 c4 04             	add    esp,0x4
10066e55:	50                   	push   eax
10066e56:	e8 35 85 fa ff       	call   0x1000f390
10066e5b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066e60:	83 c4 08             	add    esp,0x8
10066e63:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
10066e67:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
10066e6d:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10066e71:	8a 87 04 01 00 00    	mov    al,BYTE PTR [edi+0x104]
10066e77:	f3 0f 11 87 2c 01 00 	movss  DWORD PTR [edi+0x12c],xmm0
10066e7e:	00 
10066e7f:	84 c0                	test   al,al
10066e81:	0f 85 bc 00 00 00    	jne    0x10066f43
10066e87:	0f 57 c9             	xorps  xmm1,xmm1
10066e8a:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10066e90:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10066e93:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
10066e9a:	00 04 00 
10066e9d:	74 0b                	je     0x10066eaa
10066e9f:	0f 2f 4c 24 10       	comiss xmm1,DWORD PTR [esp+0x10]
10066ea4:	0f 82 99 00 00 00    	jb     0x10066f43
10066eaa:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066eaf:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10066eb3:	0f 2f 87 2c 01 00 00 	comiss xmm0,DWORD PTR [edi+0x12c]
10066eba:	0f 86 83 00 00 00    	jbe    0x10066f43
10066ec0:	8b 87 28 01 00 00    	mov    eax,DWORD PTR [edi+0x128]
10066ec6:	83 f8 05             	cmp    eax,0x5
10066ec9:	74 78                	je     0x10066f43
10066ecb:	83 f8 01             	cmp    eax,0x1
10066ece:	75 73                	jne    0x10066f43
10066ed0:	8b 07                	mov    eax,DWORD PTR [edi]
10066ed2:	8b cf                	mov    ecx,edi
10066ed4:	6a 00                	push   0x0
10066ed6:	6a 01                	push   0x1
10066ed8:	6a 0b                	push   0xb
10066eda:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10066ee0:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10066ee6:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10066ee9:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10066eef:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10066ef2:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10066ef8:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10066efe:	83 c4 04             	add    esp,0x4
10066f01:	50                   	push   eax
10066f02:	e8 89 84 fa ff       	call   0x1000f390
10066f07:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066f0c:	83 c4 08             	add    esp,0x8
10066f0f:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
10066f13:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
10066f19:	0f 28 c1             	movaps xmm0,xmm1
10066f1c:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10066f20:	f3 0f 11 87 cc 01 00 	movss  DWORD PTR [edi+0x1cc],xmm0
10066f27:	00 
10066f28:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066f2d:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
10066f31:	c7 87 28 01 00 00 00 	mov    DWORD PTR [edi+0x128],0x0
10066f38:	00 00 00 
10066f3b:	f3 0f 11 8f d8 01 00 	movss  DWORD PTR [edi+0x1d8],xmm1
10066f42:	00 
10066f43:	8b cf                	mov    ecx,edi
10066f45:	e8 16 66 0b 00       	call   0x1011d560
10066f4a:	5f                   	pop    edi
10066f4b:	5e                   	pop    esi
10066f4c:	5b                   	pop    ebx
10066f4d:	8b e5                	mov    esp,ebp
10066f4f:	5d                   	pop    ebp
10066f50:	c3                   	ret
