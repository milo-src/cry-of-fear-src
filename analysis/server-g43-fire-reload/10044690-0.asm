
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10044690 <.text+0x43690>:
10044690:	55                   	push   ebp
10044691:	8b ec                	mov    ebp,esp
10044693:	83 ec 5c             	sub    esp,0x5c
10044696:	56                   	push   esi
10044697:	57                   	push   edi
10044698:	8b f9                	mov    edi,ecx
1004469a:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
100446a0:	f3 0f 10 09          	movss  xmm1,DWORD PTR [ecx]
100446a4:	f3 0f 10 87 cc 01 00 	movss  xmm0,DWORD PTR [edi+0x1cc]
100446ab:	00 
100446ac:	0f 2f c1             	comiss xmm0,xmm1
100446af:	0f 87 97 06 00 00    	ja     0x10044d4c
100446b5:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
100446bb:	f6 80 b0 22 00 00 01 	test   BYTE PTR [eax+0x22b0],0x1
100446c2:	0f 84 84 06 00 00    	je     0x10044d4c
100446c8:	83 bf 28 01 00 00 00 	cmp    DWORD PTR [edi+0x128],0x0
100446cf:	0f 85 77 06 00 00    	jne    0x10044d4c
100446d5:	83 bf 40 01 00 00 00 	cmp    DWORD PTR [edi+0x140],0x0
100446dc:	0f 85 6a 06 00 00    	jne    0x10044d4c
100446e2:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100446e5:	83 b8 c4 01 00 00 03 	cmp    DWORD PTR [eax+0x1c4],0x3
100446ec:	75 5c                	jne    0x1004474a
100446ee:	0f 2f 8f b0 01 00 00 	comiss xmm1,DWORD PTR [edi+0x1b0]
100446f5:	0f 86 51 06 00 00    	jbe    0x10044d4c
100446fb:	80 bf 78 01 00 00 00 	cmp    BYTE PTR [edi+0x178],0x0
10044702:	8b cf                	mov    ecx,edi
10044704:	8b 07                	mov    eax,DWORD PTR [edi]
10044706:	6a 00                	push   0x0
10044708:	6a 01                	push   0x1
1004470a:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
10044710:	74 04                	je     0x10044716
10044712:	6a 0b                	push   0xb
10044714:	eb 02                	jmp    0x10044718
10044716:	6a 02                	push   0x2
10044718:	ff d0                	call   eax
1004471a:	8b 07                	mov    eax,DWORD PTR [edi]
1004471c:	8b cf                	mov    ecx,edi
1004471e:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
10044724:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10044729:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1004472d:	0f 5a c0             	cvtps2pd xmm0,xmm0
10044730:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
10044737:	10 
10044738:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1004473c:	f3 0f 11 87 b0 01 00 	movss  DWORD PTR [edi+0x1b0],xmm0
10044743:	00 
10044744:	5f                   	pop    edi
10044745:	5e                   	pop    esi
10044746:	8b e5                	mov    esp,ebp
10044748:	5d                   	pop    ebp
10044749:	c3                   	ret
1004474a:	83 bf e4 01 00 00 00 	cmp    DWORD PTR [edi+0x1e4],0x0
10044751:	7f 19                	jg     0x1004476c
10044753:	83 bf b8 01 00 00 00 	cmp    DWORD PTR [edi+0x1b8],0x0
1004475a:	75 92                	jne    0x100446ee
1004475c:	8b 07                	mov    eax,DWORD PTR [edi]
1004475e:	8b cf                	mov    ecx,edi
10044760:	ff 90 c0 01 00 00    	call   DWORD PTR [eax+0x1c0]
10044766:	5f                   	pop    edi
10044767:	5e                   	pop    esi
10044768:	8b e5                	mov    esp,ebp
1004476a:	5d                   	pop    ebp
1004476b:	c3                   	ret
1004476c:	f3 0f 10 49 28       	movss  xmm1,DWORD PTR [ecx+0x28]
10044771:	f3 0f 10 05 70 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab670
10044778:	10 
10044779:	f3 0f 10 79 2c       	movss  xmm7,DWORD PTR [ecx+0x2c]
1004477e:	f3 0f 10 59 34       	movss  xmm3,DWORD PTR [ecx+0x34]
10044783:	f3 0f 10 51 3c       	movss  xmm2,DWORD PTR [ecx+0x3c]
10044788:	f3 0f 10 71 40       	movss  xmm6,DWORD PTR [ecx+0x40]
1004478d:	f3 0f 10 69 44       	movss  xmm5,DWORD PTR [ecx+0x44]
10044792:	f3 0f 10 61 48       	movss  xmm4,DWORD PTR [ecx+0x48]
10044797:	f3 0f 59 c8          	mulss  xmm1,xmm0
1004479b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1004479e:	f3 0f 59 f8          	mulss  xmm7,xmm0
100447a2:	6a 01                	push   0x1
100447a4:	f3 0f 11 4d fc       	movss  DWORD PTR [ebp-0x4],xmm1
100447a9:	f3 0f 10 49 30       	movss  xmm1,DWORD PTR [ecx+0x30]
100447ae:	f3 0f 59 c8          	mulss  xmm1,xmm0
100447b2:	f3 0f 10 05 28 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f28
100447b9:	10 
100447ba:	f3 0f 59 d8          	mulss  xmm3,xmm0
100447be:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
100447c3:	f3 0f 10 49 38       	movss  xmm1,DWORD PTR [ecx+0x38]
100447c8:	f3 0f 59 c8          	mulss  xmm1,xmm0
100447cc:	f3 0f 59 d0          	mulss  xmm2,xmm0
100447d0:	f3 0f 10 05 74 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab674
100447d7:	10 
100447d8:	f3 0f 59 e8          	mulss  xmm5,xmm0
100447dc:	f3 0f 59 e0          	mulss  xmm4,xmm0
100447e0:	f3 0f 59 f0          	mulss  xmm6,xmm0
100447e4:	f3 0f 58 e9          	addss  xmm5,xmm1
100447e8:	f3 0f 10 05 ec 1e 1a 	movss  xmm0,DWORD PTR ds:0x101a1eec
100447ef:	10 
100447f0:	f3 0f 58 e2          	addss  xmm4,xmm2
100447f4:	ff b7 f8 01 00 00    	push   DWORD PTR [edi+0x1f8]
100447fa:	f3 0f 58 f3          	addss  xmm6,xmm3
100447fe:	f3 0f 58 ef          	addss  xmm5,xmm7
10044802:	51                   	push   ecx
10044803:	f3 0f 58 65 f8       	addss  xmm4,DWORD PTR [ebp-0x8]
10044808:	f3 0f 58 75 fc       	addss  xmm6,DWORD PTR [ebp-0x4]
1004480d:	f3 0f 11 6d f0       	movss  DWORD PTR [ebp-0x10],xmm5
10044812:	f3 0f 11 65 f4       	movss  DWORD PTR [ebp-0xc],xmm4
10044817:	f3 0f 11 75 ec       	movss  DWORD PTR [ebp-0x14],xmm6
1004481c:	f3 0f 10 49 40       	movss  xmm1,DWORD PTR [ecx+0x40]
10044821:	f3 0f 10 71 44       	movss  xmm6,DWORD PTR [ecx+0x44]
10044826:	f3 0f 10 79 48       	movss  xmm7,DWORD PTR [ecx+0x48]
1004482b:	f3 0f 10 59 28       	movss  xmm3,DWORD PTR [ecx+0x28]
10044830:	f3 0f 10 51 30       	movss  xmm2,DWORD PTR [ecx+0x30]
10044835:	f3 0f 10 a8 78 01 00 	movss  xmm5,DWORD PTR [eax+0x178]
1004483c:	00 
1004483d:	f3 0f 10 a0 7c 01 00 	movss  xmm4,DWORD PTR [eax+0x17c]
10044844:	00 
10044845:	f3 0f 58 68 08       	addss  xmm5,DWORD PTR [eax+0x8]
1004484a:	f3 0f 58 60 0c       	addss  xmm4,DWORD PTR [eax+0xc]
1004484f:	f3 0f 59 c8          	mulss  xmm1,xmm0
10044853:	f3 0f 59 f0          	mulss  xmm6,xmm0
10044857:	f3 0f 59 f8          	mulss  xmm7,xmm0
1004485b:	f3 0f 10 05 14 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f14
10044862:	10 
10044863:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
10044868:	f3 0f 10 49 2c       	movss  xmm1,DWORD PTR [ecx+0x2c]
1004486d:	f3 0f 59 d8          	mulss  xmm3,xmm0
10044871:	f3 0f 59 c8          	mulss  xmm1,xmm0
10044875:	f3 0f 59 d0          	mulss  xmm2,xmm0
10044879:	f3 0f 58 eb          	addss  xmm5,xmm3
1004487d:	f3 0f 10 80 80 01 00 	movss  xmm0,DWORD PTR [eax+0x180]
10044884:	00 
10044885:	f3 0f 58 e1          	addss  xmm4,xmm1
10044889:	f3 0f 58 40 10       	addss  xmm0,DWORD PTR [eax+0x10]
1004488e:	f3 0f 58 6d f8       	addss  xmm5,DWORD PTR [ebp-0x8]
10044893:	f3 0f 58 e6          	addss  xmm4,xmm6
10044897:	f3 0f 58 c2          	addss  xmm0,xmm2
1004489b:	f3 0f 11 6d e0       	movss  DWORD PTR [ebp-0x20],xmm5
100448a0:	f3 0f 11 65 e4       	movss  DWORD PTR [ebp-0x1c],xmm4
100448a5:	f3 0f 58 c7          	addss  xmm0,xmm7
100448a9:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
100448ae:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
100448b3:	8d 45 ec             	lea    eax,[ebp-0x14]
100448b6:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100448bb:	50                   	push   eax
100448bc:	8d 45 e0             	lea    eax,[ebp-0x20]
100448bf:	50                   	push   eax
100448c0:	e8 ab 86 0d 00       	call   0x1011cf70
100448c5:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
100448cb:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100448ce:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100448d4:	6a 00                	push   0x0
100448d6:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
100448dc:	6a 01                	push   0x1
100448de:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100448e4:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100448e7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100448ed:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100448f3:	50                   	push   eax
100448f4:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100448fa:	68 e4 b5 1a 10       	push   0x101ab5e4
100448ff:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10044905:	6a 01                	push   0x1
10044907:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1004490d:	68 34 03 1b 10       	push   0x101b0334
10044912:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10044918:	6a 00                	push   0x0
1004491a:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10044920:	83 c4 3c             	add    esp,0x3c
10044923:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10044929:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1004492f:	80 b8 ea 21 00 00 00 	cmp    BYTE PTR [eax+0x21ea],0x0
10044936:	75 06                	jne    0x1004493e
10044938:	ff 8f e4 01 00 00    	dec    DWORD PTR [edi+0x1e4]
1004493e:	8b b0 14 28 00 00    	mov    esi,DWORD PTR [eax+0x2814]
10044944:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10044947:	83 c0 74             	add    eax,0x74
1004494a:	50                   	push   eax
1004494b:	e8 d0 49 0d 00       	call   0x10119320
10044950:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
10044956:	8d 55 d4             	lea    edx,[ebp-0x2c]
10044959:	83 c4 04             	add    esp,0x4
1004495c:	8b 01                	mov    eax,DWORD PTR [ecx]
1004495e:	52                   	push   edx
1004495f:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
10044965:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004496a:	f3 0f 10 05 28 97 1a 	movss  xmm0,DWORD PTR ds:0x101a9728
10044971:	10 
10044972:	f3 0f 10 65 d4       	movss  xmm4,DWORD PTR [ebp-0x2c]
10044977:	6a 00                	push   0x0
10044979:	f3 0f 10 48 40       	movss  xmm1,DWORD PTR [eax+0x40]
1004497e:	f3 0f 10 50 44       	movss  xmm2,DWORD PTR [eax+0x44]
10044983:	f3 0f 10 58 48       	movss  xmm3,DWORD PTR [eax+0x48]
10044988:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1004498e:	f3 0f 59 c8          	mulss  xmm1,xmm0
10044992:	6a 00                	push   0x0
10044994:	f3 0f 59 d0          	mulss  xmm2,xmm0
10044998:	6a 00                	push   0x0
1004499a:	ff b7 68 01 00 00    	push   DWORD PTR [edi+0x168]
100449a0:	f3 0f 59 d8          	mulss  xmm3,xmm0
100449a4:	f3 0f 58 e1          	addss  xmm4,xmm1
100449a8:	83 ec 08             	sub    esp,0x8
100449ab:	f3 0f 10 4d d8       	movss  xmm1,DWORD PTR [ebp-0x28]
100449b0:	f3 0f 10 45 dc       	movss  xmm0,DWORD PTR [ebp-0x24]
100449b5:	f3 0f 58 ca          	addss  xmm1,xmm2
100449b9:	f3 0f 58 c3          	addss  xmm0,xmm3
100449bd:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
100449c4:	00 
100449c5:	f3 0f 11 65 c8       	movss  DWORD PTR [ebp-0x38],xmm4
100449ca:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100449d1:	f3 0f 11 4d cc       	movss  DWORD PTR [ebp-0x34],xmm1
100449d6:	f3 0f 11 45 d0       	movss  DWORD PTR [ebp-0x30],xmm0
100449db:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
100449de:	8d 45 c8             	lea    eax,[ebp-0x38]
100449e1:	50                   	push   eax
100449e2:	8d 41 08             	lea    eax,[ecx+0x8]
100449e5:	50                   	push   eax
100449e6:	0f b7 05 50 1f 23 10 	movzx  eax,WORD PTR ds:0x10231f50
100449ed:	51                   	push   ecx
100449ee:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100449f5:	50                   	push   eax
100449f6:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100449fc:	33 c0                	xor    eax,eax
100449fe:	83 fe 01             	cmp    esi,0x1
10044a01:	0f 95 c0             	setne  al
10044a04:	50                   	push   eax
10044a05:	ff 15 34 31 22 10    	call   DWORD PTR ds:0x10223134
10044a0b:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
10044a11:	83 c4 30             	add    esp,0x30
10044a14:	6a 00                	push   0x0
10044a16:	68 a4 03 1b 10       	push   0x101b03a4
10044a1b:	e8 20 58 0a 00       	call   0x100ea240
10044a20:	83 ec 08             	sub    esp,0x8
10044a23:	c7 44 24 04 00 00 a0 	mov    DWORD PTR [esp+0x4],0x40a00000
10044a2a:	40 
10044a2b:	c7 04 24 00 00 a0 40 	mov    DWORD PTR [esp],0x40a00000
10044a32:	6a 08                	push   0x8
10044a34:	6a f8                	push   0xfffffff8
10044a36:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10044a3c:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
10044a42:	83 c4 04             	add    esp,0x4
10044a45:	66 0f 6e c0          	movd   xmm0,eax
10044a49:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10044a4c:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10044a51:	e8 5a 47 0b 00       	call   0x100f91b0
10044a56:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10044a5c:	f3 0f 10 0d 1c 5e 1a 	movss  xmm1,DWORD PTR ds:0x101a5e1c
10044a63:	10 
10044a64:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10044a67:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x4000
10044a6e:	40 00 00 
10044a71:	74 0a                	je     0x10044a7d
10044a73:	f3 0f 10 05 d8 1d 1a 	movss  xmm0,DWORD PTR ds:0x101a1dd8
10044a7a:	10 
10044a7b:	eb 10                	jmp    0x10044a8d
10044a7d:	f3 0f 10 0d d8 1e 1a 	movss  xmm1,DWORD PTR ds:0x101a1ed8
10044a84:	10 
10044a85:	f3 0f 10 05 0c 05 1b 	movss  xmm0,DWORD PTR ds:0x101b050c
10044a8c:	10 
10044a8d:	83 ec 10             	sub    esp,0x10
10044a90:	83 c0 08             	add    eax,0x8
10044a93:	c7 44 24 0c 00 00 40 	mov    DWORD PTR [esp+0xc],0x40400000
10044a9a:	40 
10044a9b:	c7 44 24 08 00 00 80 	mov    DWORD PTR [esp+0x8],0x3e800000
10044aa2:	3e 
10044aa3:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
10044aa9:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
10044aae:	50                   	push   eax
10044aaf:	e8 2c 53 0d 00       	call   0x10119de0
10044ab4:	8b 87 e4 01 00 00    	mov    eax,DWORD PTR [edi+0x1e4]
10044aba:	83 c4 14             	add    esp,0x14
10044abd:	80 bf 78 01 00 00 00 	cmp    BYTE PTR [edi+0x178],0x0
10044ac4:	8b 37                	mov    esi,DWORD PTR [edi]
10044ac6:	6a 00                	push   0x0
10044ac8:	6a 01                	push   0x1
10044aca:	74 1a                	je     0x10044ae6
10044acc:	85 c0                	test   eax,eax
10044ace:	75 04                	jne    0x10044ad4
10044ad0:	6a 0b                	push   0xb
10044ad2:	eb 2b                	jmp    0x10044aff
10044ad4:	6a 02                	push   0x2
10044ad6:	6a 00                	push   0x0
10044ad8:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10044ade:	83 c4 08             	add    esp,0x8
10044ae1:	83 c0 0d             	add    eax,0xd
10044ae4:	eb 18                	jmp    0x10044afe
10044ae6:	85 c0                	test   eax,eax
10044ae8:	75 04                	jne    0x10044aee
10044aea:	6a 03                	push   0x3
10044aec:	eb 11                	jmp    0x10044aff
10044aee:	6a 02                	push   0x2
10044af0:	6a 00                	push   0x0
10044af2:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10044af8:	83 c4 08             	add    esp,0x8
10044afb:	83 c0 04             	add    eax,0x4
10044afe:	50                   	push   eax
10044aff:	8b cf                	mov    ecx,edi
10044b01:	ff 96 98 01 00 00    	call   DWORD PTR [esi+0x198]
10044b07:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
10044b0d:	6a 05                	push   0x5
10044b0f:	e8 3c df 0a 00       	call   0x100f2a50
10044b14:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10044b1a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10044b1d:	83 88 18 01 00 00 02 	or     DWORD PTR [eax+0x118],0x2
10044b24:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10044b2a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10044b2d:	f3 0f 10 50 68       	movss  xmm2,DWORD PTR [eax+0x68]
10044b32:	f3 0f 10 48 6c       	movss  xmm1,DWORD PTR [eax+0x6c]
10044b37:	f3 0f 10 40 70       	movss  xmm0,DWORD PTR [eax+0x70]
10044b3c:	f3 0f 58 50 74       	addss  xmm2,DWORD PTR [eax+0x74]
10044b41:	f3 0f 58 48 78       	addss  xmm1,DWORD PTR [eax+0x78]
10044b46:	f3 0f 58 40 7c       	addss  xmm0,DWORD PTR [eax+0x7c]
10044b4b:	8d 45 bc             	lea    eax,[ebp-0x44]
10044b4e:	50                   	push   eax
10044b4f:	f3 0f 11 55 bc       	movss  DWORD PTR [ebp-0x44],xmm2
10044b54:	f3 0f 11 4d c0       	movss  DWORD PTR [ebp-0x40],xmm1
10044b59:	f3 0f 11 45 c4       	movss  DWORD PTR [ebp-0x3c],xmm0
10044b5e:	e8 bd 47 0d 00       	call   0x10119320
10044b63:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
10044b69:	8d 55 a4             	lea    edx,[ebp-0x5c]
10044b6c:	83 c4 04             	add    esp,0x4
10044b6f:	8b 01                	mov    eax,DWORD PTR [ecx]
10044b71:	52                   	push   edx
10044b72:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
10044b78:	51                   	push   ecx
10044b79:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
10044b7f:	8d 45 b0             	lea    eax,[ebp-0x50]
10044b82:	c7 04 24 d4 d0 31 3e 	mov    DWORD PTR [esp],0x3e31d0d4
10044b89:	50                   	push   eax
10044b8a:	e8 11 b3 09 00       	call   0x100dfea0
10044b8f:	f3 0f 10 87 98 01 00 	movss  xmm0,DWORD PTR [edi+0x198]
10044b96:	00 
10044b97:	f3 0f 58 87 9c 01 00 	addss  xmm0,DWORD PTR [edi+0x19c]
10044b9e:	00 
10044b9f:	f3 0f 11 87 9c 01 00 	movss  DWORD PTR [edi+0x19c],xmm0
10044ba6:	00 
10044ba7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10044bac:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10044bb0:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10044bb6:	0f 5a c0             	cvtps2pd xmm0,xmm0
10044bb9:	f2 0f 58 05 10 05 1b 	addsd  xmm0,QWORD PTR ds:0x101b0510
10044bc0:	10 
10044bc1:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10044bc5:	f3 0f 11 87 a0 01 00 	movss  DWORD PTR [edi+0x1a0],xmm0
10044bcc:	00 
10044bcd:	ff b0 88 22 00 00    	push   DWORD PTR [eax+0x2288]
10044bd3:	ff 70 04             	push   DWORD PTR [eax+0x4]
10044bd6:	f3 0f 2c 05 6c 68 22 	cvttss2si eax,DWORD PTR ds:0x1022686c
10044bdd:	10 
10044bde:	50                   	push   eax
10044bdf:	8b 87 8c 01 00 00    	mov    eax,DWORD PTR [edi+0x18c]
10044be5:	6a 02                	push   0x2
10044be7:	6a 03                	push   0x3
10044be9:	83 ec 10             	sub    esp,0x10
10044bec:	8b cc                	mov    ecx,esp
10044bee:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x46000000
10044bf5:	46 
10044bf6:	83 ec 0c             	sub    esp,0xc
10044bf9:	89 01                	mov    DWORD PTR [ecx],eax
10044bfb:	8b 87 90 01 00 00    	mov    eax,DWORD PTR [edi+0x190]
10044c01:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
10044c04:	8b 87 94 01 00 00    	mov    eax,DWORD PTR [edi+0x194]
10044c0a:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
10044c0d:	8b c4                	mov    eax,esp
10044c0f:	f3 0f 10 45 b0       	movss  xmm0,DWORD PTR [ebp-0x50]
10044c14:	83 ec 0c             	sub    esp,0xc
10044c17:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10044c1b:	f3 0f 10 45 b4       	movss  xmm0,DWORD PTR [ebp-0x4c]
10044c20:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10044c25:	f3 0f 10 45 b8       	movss  xmm0,DWORD PTR [ebp-0x48]
10044c2a:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10044c2f:	8b c4                	mov    eax,esp
10044c31:	f3 0f 10 45 a4       	movss  xmm0,DWORD PTR [ebp-0x5c]
10044c36:	6a 01                	push   0x1
10044c38:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10044c3c:	f3 0f 10 45 a8       	movss  xmm0,DWORD PTR [ebp-0x58]
10044c41:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10044c46:	f3 0f 10 45 ac       	movss  xmm0,DWORD PTR [ebp-0x54]
10044c4b:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10044c50:	8d 45 bc             	lea    eax,[ebp-0x44]
10044c53:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
10044c59:	50                   	push   eax
10044c5a:	e8 41 40 04 00       	call   0x10088ca0
10044c5f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10044c64:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10044c68:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10044c6f:	10 
10044c70:	51                   	push   ecx
10044c71:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
10044c77:	c7 04 24 00 00 c0 40 	mov    DWORD PTR [esp],0x40c00000
10044c7e:	f3 0f 11 87 d8 01 00 	movss  DWORD PTR [edi+0x1d8],xmm0
10044c85:	00 
10044c86:	e8 75 44 0b 00       	call   0x100f9100
10044c8b:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
10044c91:	6a 01                	push   0x1
10044c93:	51                   	push   ecx
10044c94:	83 ec 0c             	sub    esp,0xc
10044c97:	8b 01                	mov    eax,DWORD PTR [ecx]
10044c99:	54                   	push   esp
10044c9a:	ff 90 04 01 00 00    	call   DWORD PTR [eax+0x104]
10044ca0:	6a 01                	push   0x1
10044ca2:	6a 00                	push   0x0
10044ca4:	68 c0 02 1b 10       	push   0x101b02c0
10044ca9:	e8 92 1d 0d 00       	call   0x10116a40
10044cae:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10044cb4:	83 c4 20             	add    esp,0x20
10044cb7:	f2 0f 10 0d 70 1e 1a 	movsd  xmm1,QWORD PTR ds:0x101a1e70
10044cbe:	10 
10044cbf:	c7 80 98 22 00 00 01 	mov    DWORD PTR [eax+0x2298],0x1
10044cc6:	00 00 00 
10044cc9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10044cce:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10044cd2:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10044cd8:	0f 5a c0             	cvtps2pd xmm0,xmm0
10044cdb:	f2 0f 58 05 10 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e10
10044ce2:	10 
10044ce3:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10044ce7:	f3 0f 11 80 a0 22 00 	movss  DWORD PTR [eax+0x22a0],xmm0
10044cee:	00 
10044cef:	83 bf e4 01 00 00 00 	cmp    DWORD PTR [edi+0x1e4],0x0
10044cf6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10044cfb:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10044cff:	0f 5a c0             	cvtps2pd xmm0,xmm0
10044d02:	f2 0f 58 c1          	addsd  xmm0,xmm1
10044d06:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10044d0a:	f3 0f 11 87 cc 01 00 	movss  DWORD PTR [edi+0x1cc],xmm0
10044d11:	00 
10044d12:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10044d17:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10044d1b:	0f 5a c0             	cvtps2pd xmm0,xmm0
10044d1e:	f2 0f 58 c1          	addsd  xmm0,xmm1
10044d22:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10044d26:	f3 0f 11 87 d0 01 00 	movss  DWORD PTR [edi+0x1d0],xmm0
10044d2d:	00 
10044d2e:	7f 1c                	jg     0x10044d4c
10044d30:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10044d35:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10044d39:	0f 5a c0             	cvtps2pd xmm0,xmm0
10044d3c:	f2 0f 58 c1          	addsd  xmm0,xmm1
10044d40:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10044d44:	f3 0f 11 87 cc 01 00 	movss  DWORD PTR [edi+0x1cc],xmm0
10044d4b:	00 
10044d4c:	5f                   	pop    edi
10044d4d:	5e                   	pop    esi
10044d4e:	8b e5                	mov    esp,ebp
10044d50:	5d                   	pop    ebp
10044d51:	c3                   	ret
