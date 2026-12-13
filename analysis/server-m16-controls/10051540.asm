
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10051540 <.text+0x50540>:
10051540:	55                   	push   ebp
10051541:	8b ec                	mov    ebp,esp
10051543:	83 e4 f8             	and    esp,0xfffffff8
10051546:	83 ec 18             	sub    esp,0x18
10051549:	56                   	push   esi
1005154a:	8b f1                	mov    esi,ecx
1005154c:	57                   	push   edi
1005154d:	8b 8e 28 01 00 00    	mov    ecx,DWORD PTR [esi+0x128]
10051553:	83 f9 02             	cmp    ecx,0x2
10051556:	75 15                	jne    0x1005156d
10051558:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
1005155f:	75 0c                	jne    0x1005156d
10051561:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10051568:	00 00 00 
1005156b:	33 c9                	xor    ecx,ecx
1005156d:	80 be a4 01 00 00 00 	cmp    BYTE PTR [esi+0x1a4],0x0
10051574:	0f 84 81 00 00 00    	je     0x100515fb
1005157a:	8b 96 60 01 00 00    	mov    edx,DWORD PTR [esi+0x160]
10051580:	80 ba e8 1e 00 00 00 	cmp    BYTE PTR [edx+0x1ee8],0x0
10051587:	75 72                	jne    0x100515fb
10051589:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005158e:	f3 0f 10 82 e4 1e 00 	movss  xmm0,DWORD PTR [edx+0x1ee4]
10051595:	00 
10051596:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1005159a:	0f 2f c1             	comiss xmm0,xmm1
1005159d:	77 5c                	ja     0x100515fb
1005159f:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
100515a6:	00 
100515a7:	0f 2f c1             	comiss xmm0,xmm1
100515aa:	77 4f                	ja     0x100515fb
100515ac:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
100515b3:	00 
100515b4:	0f 2f c1             	comiss xmm0,xmm1
100515b7:	77 42                	ja     0x100515fb
100515b9:	f3 0f 10 86 d4 01 00 	movss  xmm0,DWORD PTR [esi+0x1d4]
100515c0:	00 
100515c1:	0f 2f c1             	comiss xmm0,xmm1
100515c4:	77 35                	ja     0x100515fb
100515c6:	85 c9                	test   ecx,ecx
100515c8:	75 31                	jne    0x100515fb
100515ca:	39 8e 40 01 00 00    	cmp    DWORD PTR [esi+0x140],ecx
100515d0:	75 29                	jne    0x100515fb
100515d2:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
100515d9:	8b ce                	mov    ecx,esi
100515db:	8b 06                	mov    eax,DWORD PTR [esi]
100515dd:	74 0f                	je     0x100515ee
100515df:	c6 86 78 01 00 00 00 	mov    BYTE PTR [esi+0x178],0x0
100515e6:	ff 90 30 01 00 00    	call   DWORD PTR [eax+0x130]
100515ec:	eb 0d                	jmp    0x100515fb
100515ee:	c6 86 a4 01 00 00 00 	mov    BYTE PTR [esi+0x1a4],0x0
100515f5:	ff 90 c0 01 00 00    	call   DWORD PTR [eax+0x1c0]
100515fb:	83 be 40 01 00 00 02 	cmp    DWORD PTR [esi+0x140],0x2
10051602:	0f 85 23 01 00 00    	jne    0x1005172b
10051608:	6a 00                	push   0x0
1005160a:	68 80 00 00 00       	push   0x80
1005160f:	83 ec 08             	sub    esp,0x8
10051612:	c7 44 24 24 00 00 00 	mov    DWORD PTR [esp+0x24],0x0
10051619:	00 
1005161a:	8d 44 24 24          	lea    eax,[esp+0x24]
1005161e:	c7 44 24 28 00 00 00 	mov    DWORD PTR [esp+0x28],0x0
10051625:	00 
10051626:	c7 44 24 2c 00 00 00 	mov    DWORD PTR [esp+0x2c],0x0
1005162d:	00 
1005162e:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x3f000000
10051635:	3f 
10051636:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
1005163d:	50                   	push   eax
1005163e:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10051644:	e8 b7 85 0c 00       	call   0x10119c00
10051649:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005164f:	83 c4 18             	add    esp,0x18
10051652:	f7 80 b0 22 00 00 01 	test   DWORD PTR [eax+0x22b0],0x801
10051659:	08 00 00 
1005165c:	0f 84 b1 00 00 00    	je     0x10051713
10051662:	ff 86 48 01 00 00    	inc    DWORD PTR [esi+0x148]
10051668:	83 ec 08             	sub    esp,0x8
1005166b:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x40000000
10051672:	40 
10051673:	c7 04 24 9a 99 19 3e 	mov    DWORD PTR [esp],0x3e19999a
1005167a:	6a 09                	push   0x9
1005167c:	6a 05                	push   0x5
1005167e:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10051684:	83 c4 04             	add    esp,0x4
10051687:	66 0f 6e c0          	movd   xmm0,eax
1005168b:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1005168e:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10051693:	6a 09                	push   0x9
10051695:	6a 05                	push   0x5
10051697:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1005169d:	83 c4 04             	add    esp,0x4
100516a0:	66 0f 6e c0          	movd   xmm0,eax
100516a4:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100516aa:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100516ad:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100516b0:	83 c0 08             	add    eax,0x8
100516b3:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100516b8:	50                   	push   eax
100516b9:	e8 22 87 0c 00       	call   0x10119de0
100516be:	6a 02                	push   0x2
100516c0:	6a 00                	push   0x0
100516c2:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100516c8:	83 c4 1c             	add    esp,0x1c
100516cb:	83 f8 02             	cmp    eax,0x2
100516ce:	75 43                	jne    0x10051713
100516d0:	6a 0f                	push   0xf
100516d2:	6a 00                	push   0x0
100516d4:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100516da:	83 c4 08             	add    esp,0x8
100516dd:	83 c0 5a             	add    eax,0x5a
100516e0:	50                   	push   eax
100516e1:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100516e7:	6a 00                	push   0x0
100516e9:	83 ec 08             	sub    esp,0x8
100516ec:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100516ef:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100516f6:	3f 
100516f7:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100516fe:	68 30 8b 1a 10       	push   0x101a8b30
10051703:	6a 00                	push   0x0
10051705:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005170b:	e8 e0 b2 0a 00       	call   0x100fc9f0
10051710:	83 c4 1c             	add    esp,0x1c
10051713:	8b 86 48 01 00 00    	mov    eax,DWORD PTR [esi+0x148]
10051719:	3b 86 44 01 00 00    	cmp    eax,DWORD PTR [esi+0x144]
1005171f:	7c 0a                	jl     0x1005172b
10051721:	8b 06                	mov    eax,DWORD PTR [esi]
10051723:	8b ce                	mov    ecx,esi
10051725:	ff 90 7c 01 00 00    	call   DWORD PTR [eax+0x17c]
1005172b:	83 be 40 01 00 00 01 	cmp    DWORD PTR [esi+0x140],0x1
10051732:	0f 85 bd 00 00 00    	jne    0x100517f5
10051738:	8b 8e 28 01 00 00    	mov    ecx,DWORD PTR [esi+0x128]
1005173e:	85 c9                	test   ecx,ecx
10051740:	0f 84 85 00 00 00    	je     0x100517cb
10051746:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005174b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005174f:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
10051756:	76 73                	jbe    0x100517cb
10051758:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005175b:	6a 00                	push   0x0
1005175d:	6a 01                	push   0x1
1005175f:	6a 10                	push   0x10
10051761:	8b ce                	mov    ecx,esi
10051763:	f2 0f 58 05 00 99 1a 	addsd  xmm0,QWORD PTR ds:0x101a9900
1005176a:	10 
1005176b:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1005176f:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10051776:	00 
10051777:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005177c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10051780:	0f 5a c0             	cvtps2pd xmm0,xmm0
10051783:	f2 0f 58 05 28 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e28
1005178a:	10 
1005178b:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1005178f:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10051796:	00 
10051797:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005179c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100517a0:	8b 06                	mov    eax,DWORD PTR [esi]
100517a2:	0f 5a c0             	cvtps2pd xmm0,xmm0
100517a5:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
100517ac:	00 00 00 
100517af:	f2 0f 58 05 00 99 1a 	addsd  xmm0,QWORD PTR ds:0x101a9900
100517b6:	10 
100517b7:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100517bb:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
100517c2:	00 
100517c3:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100517c9:	eb 2a                	jmp    0x100517f5
100517cb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100517d0:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100517d4:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
100517db:	76 18                	jbe    0x100517f5
100517dd:	85 c9                	test   ecx,ecx
100517df:	75 14                	jne    0x100517f5
100517e1:	8b 06                	mov    eax,DWORD PTR [esi]
100517e3:	8b ce                	mov    ecx,esi
100517e5:	c7 86 40 01 00 00 02 	mov    DWORD PTR [esi+0x140],0x2
100517ec:	00 00 00 
100517ef:	ff 90 78 01 00 00    	call   DWORD PTR [eax+0x178]
100517f5:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
100517fb:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100517fe:	f3 0f 10 48 24       	movss  xmm1,DWORD PTR [eax+0x24]
10051803:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
10051808:	f3 0f 59 c0          	mulss  xmm0,xmm0
1005180c:	f3 0f 59 c9          	mulss  xmm1,xmm1
10051810:	f3 0f 58 c1          	addss  xmm0,xmm1
10051814:	0f 57 c9             	xorps  xmm1,xmm1
10051817:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005181a:	66 0f 2e c8          	ucomisd xmm1,xmm0
1005181e:	77 06                	ja     0x10051826
10051820:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10051824:	eb 05                	jmp    0x1005182b
10051826:	e8 65 a6 11 00       	call   0x1016be90
1005182b:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
10051832:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10051836:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
1005183c:	0f 85 12 04 00 00    	jne    0x10051c54
10051842:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10051849:	0f 85 05 04 00 00    	jne    0x10051c54
1005184f:	83 be 28 01 00 00 02 	cmp    DWORD PTR [esi+0x128],0x2
10051856:	0f 84 f8 03 00 00    	je     0x10051c54
1005185c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10051861:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10051865:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
1005186c:	0f 86 e2 03 00 00    	jbe    0x10051c54
10051872:	8b cf                	mov    ecx,edi
10051874:	e8 27 45 0a 00       	call   0x100f5da0
10051879:	85 c0                	test   eax,eax
1005187b:	0f 84 b5 00 00 00    	je     0x10051936
10051881:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
10051888:	0f 85 a8 00 00 00    	jne    0x10051936
1005188e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10051893:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10051897:	0f 2f 86 d4 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1d4]
1005189e:	0f 86 92 00 00 00    	jbe    0x10051936
100518a4:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
100518ab:	0f 85 01 01 00 00    	jne    0x100519b2
100518b1:	8b 06                	mov    eax,DWORD PTR [esi]
100518b3:	8b ce                	mov    ecx,esi
100518b5:	6a 00                	push   0x0
100518b7:	6a 01                	push   0x1
100518b9:	6a 0e                	push   0xe
100518bb:	c7 86 28 01 00 00 05 	mov    DWORD PTR [esi+0x128],0x5
100518c2:	00 00 00 
100518c5:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100518cb:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100518d1:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100518d4:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
100518da:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100518dd:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100518e3:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100518e9:	83 c4 04             	add    esp,0x4
100518ec:	50                   	push   eax
100518ed:	e8 9e da fb ff       	call   0x1000f390
100518f2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100518f7:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
100518fb:	f3 0f 10 54 24 14    	movss  xmm2,DWORD PTR [esp+0x14]
10051901:	0f 5a ca             	cvtps2pd xmm1,xmm2
10051904:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10051908:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
1005190f:	10 
10051910:	0f 5a c0             	cvtps2pd xmm0,xmm0
10051913:	f2 0f 58 c8          	addsd  xmm1,xmm0
10051917:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1005191b:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10051922:	00 
10051923:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10051928:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
1005192c:	f3 0f 11 96 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm2
10051933:	00 
10051934:	eb 79                	jmp    0x100519af
10051936:	83 be 28 01 00 00 05 	cmp    DWORD PTR [esi+0x128],0x5
1005193d:	75 73                	jne    0x100519b2
1005193f:	8b 06                	mov    eax,DWORD PTR [esi]
10051941:	8b ce                	mov    ecx,esi
10051943:	6a 00                	push   0x0
10051945:	6a 01                	push   0x1
10051947:	6a 10                	push   0x10
10051949:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005194f:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10051955:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10051958:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1005195e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10051961:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10051967:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1005196d:	83 c4 04             	add    esp,0x4
10051970:	50                   	push   eax
10051971:	e8 1a da fb ff       	call   0x1000f390
10051976:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005197b:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
1005197f:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
10051985:	0f 28 c1             	movaps xmm0,xmm1
10051988:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1005198c:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10051993:	00 
10051994:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10051999:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
1005199d:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
100519a4:	00 00 00 
100519a7:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
100519ae:	00 
100519af:	83 c4 08             	add    esp,0x8
100519b2:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
100519b8:	0f 57 c0             	xorps  xmm0,xmm0
100519bb:	0f 2f c8             	comiss xmm1,xmm0
100519be:	0f 86 e4 00 00 00    	jbe    0x10051aa8
100519c4:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100519ca:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100519cd:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
100519d4:	00 04 00 
100519d7:	0f 84 cb 00 00 00    	je     0x10051aa8
100519dd:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
100519e3:	83 f8 05             	cmp    eax,0x5
100519e6:	0f 84 bc 00 00 00    	je     0x10051aa8
100519ec:	83 f8 01             	cmp    eax,0x1
100519ef:	0f 84 b3 00 00 00    	je     0x10051aa8
100519f5:	8b 06                	mov    eax,DWORD PTR [esi]
100519f7:	8b ce                	mov    ecx,esi
100519f9:	6a 00                	push   0x0
100519fb:	6a 01                	push   0x1
100519fd:	6a 0e                	push   0xe
100519ff:	c7 86 28 01 00 00 01 	mov    DWORD PTR [esi+0x128],0x1
10051a06:	00 00 00 
10051a09:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10051a0f:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10051a15:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10051a18:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10051a1e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10051a21:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10051a27:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10051a2d:	83 c4 04             	add    esp,0x4
10051a30:	50                   	push   eax
10051a31:	e8 5a d9 fb ff       	call   0x1000f390
10051a36:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10051a3b:	83 c4 08             	add    esp,0x8
10051a3e:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
10051a42:	f3 0f 10 54 24 0c    	movss  xmm2,DWORD PTR [esp+0xc]
10051a48:	0f 5a ca             	cvtps2pd xmm1,xmm2
10051a4b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10051a4f:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
10051a56:	10 
10051a57:	0f 5a c0             	cvtps2pd xmm0,xmm0
10051a5a:	f2 0f 58 c8          	addsd  xmm1,xmm0
10051a5e:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
10051a62:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
10051a68:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10051a6f:	00 
10051a70:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10051a77:	00 
10051a78:	0f 28 c2             	movaps xmm0,xmm2
10051a7b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10051a80:	f3 0f 59 15 d8 1d 1a 	mulss  xmm2,DWORD PTR ds:0x101a1dd8
10051a87:	10 
10051a88:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10051a8c:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
10051a93:	00 
10051a94:	0f 57 c0             	xorps  xmm0,xmm0
10051a97:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10051a9c:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
10051aa0:	f3 0f 11 96 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm2
10051aa7:	00 
10051aa8:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10051aae:	8b f9                	mov    edi,ecx
10051ab0:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
10051ab3:	f7 82 a8 01 00 00 00 	test   DWORD PTR [edx+0x1a8],0x40000
10051aba:	00 04 00 
10051abd:	0f 84 cf 00 00 00    	je     0x10051b92
10051ac3:	0f 2f c8             	comiss xmm1,xmm0
10051ac6:	0f 86 c6 00 00 00    	jbe    0x10051b92
10051acc:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10051ad2:	83 f8 05             	cmp    eax,0x5
10051ad5:	0f 84 b7 00 00 00    	je     0x10051b92
10051adb:	83 f8 01             	cmp    eax,0x1
10051ade:	0f 85 ae 00 00 00    	jne    0x10051b92
10051ae4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10051ae9:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10051aed:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
10051af4:	0f 86 98 00 00 00    	jbe    0x10051b92
10051afa:	f3 0f 10 4a 24       	movss  xmm1,DWORD PTR [edx+0x24]
10051aff:	f3 0f 10 42 20       	movss  xmm0,DWORD PTR [edx+0x20]
10051b04:	f3 0f 59 c0          	mulss  xmm0,xmm0
10051b08:	f3 0f 59 c9          	mulss  xmm1,xmm1
10051b0c:	f3 0f 58 c1          	addss  xmm0,xmm1
10051b10:	0f 57 c9             	xorps  xmm1,xmm1
10051b13:	0f 5a c0             	cvtps2pd xmm0,xmm0
10051b16:	66 0f 2e c8          	ucomisd xmm1,xmm0
10051b1a:	77 06                	ja     0x10051b22
10051b1c:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10051b20:	eb 05                	jmp    0x10051b27
10051b22:	e8 69 a3 11 00       	call   0x1016be90
10051b27:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10051b2b:	0f 57 c9             	xorps  xmm1,xmm1
10051b2e:	0f 2e c1             	ucomiss xmm0,xmm1
10051b31:	9f                   	lahf
10051b32:	f6 c4 44             	test   ah,0x44
10051b35:	7b 5e                	jnp    0x10051b95
10051b37:	8b 06                	mov    eax,DWORD PTR [esi]
10051b39:	8b ce                	mov    ecx,esi
10051b3b:	6a 00                	push   0x0
10051b3d:	6a 01                	push   0x1
10051b3f:	6a 0f                	push   0xf
10051b41:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10051b47:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10051b4d:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10051b50:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10051b56:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10051b59:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10051b5f:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10051b65:	83 c4 04             	add    esp,0x4
10051b68:	50                   	push   eax
10051b69:	e8 22 d8 fb ff       	call   0x1000f390
10051b6e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10051b73:	83 c4 08             	add    esp,0x8
10051b76:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
10051b7c:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
10051b80:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
10051b86:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10051b8a:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
10051b91:	00 
10051b92:	0f 57 c9             	xorps  xmm1,xmm1
10051b95:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10051b98:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
10051b9f:	00 04 00 
10051ba2:	74 0b                	je     0x10051baf
10051ba4:	0f 2f 4c 24 10       	comiss xmm1,DWORD PTR [esp+0x10]
10051ba9:	0f 82 a5 00 00 00    	jb     0x10051c54
10051baf:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10051bb4:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10051bb8:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
10051bbf:	0f 86 8f 00 00 00    	jbe    0x10051c54
10051bc5:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10051bcb:	83 f8 05             	cmp    eax,0x5
10051bce:	0f 84 80 00 00 00    	je     0x10051c54
10051bd4:	83 f8 01             	cmp    eax,0x1
10051bd7:	75 7b                	jne    0x10051c54
10051bd9:	8b 06                	mov    eax,DWORD PTR [esi]
10051bdb:	8b ce                	mov    ecx,esi
10051bdd:	6a 00                	push   0x0
10051bdf:	6a 01                	push   0x1
10051be1:	6a 10                	push   0x10
10051be3:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10051be9:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10051bef:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10051bf2:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10051bf8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10051bfb:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10051c01:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10051c07:	83 c4 04             	add    esp,0x4
10051c0a:	50                   	push   eax
10051c0b:	e8 80 d7 fb ff       	call   0x1000f390
10051c10:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10051c15:	83 c4 08             	add    esp,0x8
10051c18:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
10051c1c:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
10051c22:	0f 28 c1             	movaps xmm0,xmm1
10051c25:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10051c29:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10051c30:	00 
10051c31:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10051c38:	00 
10051c39:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10051c3e:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
10051c42:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10051c49:	00 00 00 
10051c4c:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
10051c53:	00 
10051c54:	8b ce                	mov    ecx,esi
10051c56:	e8 05 b9 0c 00       	call   0x1011d560
10051c5b:	5f                   	pop    edi
10051c5c:	5e                   	pop    esi
10051c5d:	8b e5                	mov    esp,ebp
10051c5f:	5d                   	pop    ebp
10051c60:	c3                   	ret
