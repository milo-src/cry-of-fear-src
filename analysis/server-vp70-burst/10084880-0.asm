
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10084880 <.text+0x83880>:
10084880:	55                   	push   ebp
10084881:	8b ec                	mov    ebp,esp
10084883:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10084888:	83 ec 18             	sub    esp,0x18
1008488b:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1008488f:	57                   	push   edi
10084890:	8b f9                	mov    edi,ecx
10084892:	f3 0f 10 87 cc 01 00 	movss  xmm0,DWORD PTR [edi+0x1cc]
10084899:	00 
1008489a:	0f 2f c1             	comiss xmm0,xmm1
1008489d:	0f 87 20 02 00 00    	ja     0x10084ac3
100848a3:	f3 0f 10 87 d0 01 00 	movss  xmm0,DWORD PTR [edi+0x1d0]
100848aa:	00 
100848ab:	0f 2f c1             	comiss xmm0,xmm1
100848ae:	0f 87 0f 02 00 00    	ja     0x10084ac3
100848b4:	83 bf 28 01 00 00 00 	cmp    DWORD PTR [edi+0x128],0x0
100848bb:	0f 85 02 02 00 00    	jne    0x10084ac3
100848c1:	83 bf 40 01 00 00 00 	cmp    DWORD PTR [edi+0x140],0x0
100848c8:	0f 85 f5 01 00 00    	jne    0x10084ac3
100848ce:	83 bf f8 01 00 00 03 	cmp    DWORD PTR [edi+0x1f8],0x3
100848d5:	7c 0a                	jl     0x100848e1
100848d7:	c7 87 f8 01 00 00 00 	mov    DWORD PTR [edi+0x1f8],0x0
100848de:	00 00 00 
100848e1:	83 bf e4 01 00 00 00 	cmp    DWORD PTR [edi+0x1e4],0x0
100848e8:	0f 8f 86 00 00 00    	jg     0x10084974
100848ee:	83 bf b8 01 00 00 00 	cmp    DWORD PTR [edi+0x1b8],0x0
100848f5:	8b 07                	mov    eax,DWORD PTR [edi]
100848f7:	75 0b                	jne    0x10084904
100848f9:	ff 90 c0 01 00 00    	call   DWORD PTR [eax+0x1c0]
100848ff:	5f                   	pop    edi
10084900:	8b e5                	mov    esp,ebp
10084902:	5d                   	pop    ebp
10084903:	c3                   	ret
10084904:	80 bf 78 01 00 00 00 	cmp    BYTE PTR [edi+0x178],0x0
1008490b:	6a 00                	push   0x0
1008490d:	6a 01                	push   0x1
1008490f:	74 04                	je     0x10084915
10084911:	6a 0b                	push   0xb
10084913:	eb 02                	jmp    0x10084917
10084915:	6a 05                	push   0x5
10084917:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1008491d:	8b 07                	mov    eax,DWORD PTR [edi]
1008491f:	8b cf                	mov    ecx,edi
10084921:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
10084927:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1008492c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10084930:	0f 5a c0             	cvtps2pd xmm0,xmm0
10084933:	f2 0f 58 05 68 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e68
1008493a:	10 
1008493b:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1008493f:	f3 0f 11 87 d0 01 00 	movss  DWORD PTR [edi+0x1d0],xmm0
10084946:	00 
10084947:	f3 0f 11 87 cc 01 00 	movss  DWORD PTR [edi+0x1cc],xmm0
1008494e:	00 
1008494f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10084954:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10084958:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008495b:	f2 0f 58 05 68 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e68
10084962:	10 
10084963:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10084967:	f3 0f 11 87 d8 01 00 	movss  DWORD PTR [edi+0x1d8],xmm0
1008496e:	00 
1008496f:	5f                   	pop    edi
10084970:	8b e5                	mov    esp,ebp
10084972:	5d                   	pop    ebp
10084973:	c3                   	ret
10084974:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1008497a:	56                   	push   esi
1008497b:	8b b0 14 28 00 00    	mov    esi,DWORD PTR [eax+0x2814]
10084981:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10084984:	83 c0 74             	add    eax,0x74
10084987:	50                   	push   eax
10084988:	e8 93 49 09 00       	call   0x10119320
1008498d:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
10084993:	8d 55 f4             	lea    edx,[ebp-0xc]
10084996:	83 c4 04             	add    esp,0x4
10084999:	8b 01                	mov    eax,DWORD PTR [ecx]
1008499b:	52                   	push   edx
1008499c:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
100849a2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100849a7:	f3 0f 10 0d 28 97 1a 	movss  xmm1,DWORD PTR ds:0x101a9728
100849ae:	10 
100849af:	6a 00                	push   0x0
100849b1:	6a 00                	push   0x0
100849b3:	f3 0f 10 50 44       	movss  xmm2,DWORD PTR [eax+0x44]
100849b8:	f3 0f 10 58 48       	movss  xmm3,DWORD PTR [eax+0x48]
100849bd:	f3 0f 10 40 40       	movss  xmm0,DWORD PTR [eax+0x40]
100849c2:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
100849c8:	6a 00                	push   0x0
100849ca:	ff b7 68 01 00 00    	push   DWORD PTR [edi+0x168]
100849d0:	f3 0f 59 c1          	mulss  xmm0,xmm1
100849d4:	83 ec 08             	sub    esp,0x8
100849d7:	f3 0f 59 d1          	mulss  xmm2,xmm1
100849db:	f3 0f 58 45 f4       	addss  xmm0,DWORD PTR [ebp-0xc]
100849e0:	f3 0f 59 d9          	mulss  xmm3,xmm1
100849e4:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
100849eb:	00 
100849ec:	f3 0f 58 55 f8       	addss  xmm2,DWORD PTR [ebp-0x8]
100849f1:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100849f8:	f3 0f 58 5d fc       	addss  xmm3,DWORD PTR [ebp-0x4]
100849fd:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
10084a02:	f3 0f 11 55 ec       	movss  DWORD PTR [ebp-0x14],xmm2
10084a07:	f3 0f 11 5d f0       	movss  DWORD PTR [ebp-0x10],xmm3
10084a0c:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
10084a0f:	8d 45 e8             	lea    eax,[ebp-0x18]
10084a12:	50                   	push   eax
10084a13:	8d 41 08             	lea    eax,[ecx+0x8]
10084a16:	50                   	push   eax
10084a17:	0f b7 05 50 1f 23 10 	movzx  eax,WORD PTR ds:0x10231f50
10084a1e:	51                   	push   ecx
10084a1f:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10084a26:	50                   	push   eax
10084a27:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
10084a2d:	33 c0                	xor    eax,eax
10084a2f:	83 fe 01             	cmp    esi,0x1
10084a32:	0f 95 c0             	setne  al
10084a35:	50                   	push   eax
10084a36:	ff 15 34 31 22 10    	call   DWORD PTR ds:0x10223134
10084a3c:	83 c4 30             	add    esp,0x30
10084a3f:	8b cf                	mov    ecx,edi
10084a41:	e8 9a 02 00 00       	call   0x10084ce0
10084a46:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10084a4b:	f2 0f 10 0d 10 0a 1b 	movsd  xmm1,QWORD PTR ds:0x101b0a10
10084a52:	10 
10084a53:	5e                   	pop    esi
10084a54:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10084a58:	0f 5a c0             	cvtps2pd xmm0,xmm0
10084a5b:	f2 0f 58 c1          	addsd  xmm0,xmm1
10084a5f:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10084a63:	f3 0f 11 87 cc 01 00 	movss  DWORD PTR [edi+0x1cc],xmm0
10084a6a:	00 
10084a6b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10084a70:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10084a74:	0f 5a c0             	cvtps2pd xmm0,xmm0
10084a77:	f2 0f 58 c1          	addsd  xmm0,xmm1
10084a7b:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10084a7f:	f3 0f 11 87 d0 01 00 	movss  DWORD PTR [edi+0x1d0],xmm0
10084a86:	00 
10084a87:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10084a8c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10084a90:	0f 5a c0             	cvtps2pd xmm0,xmm0
10084a93:	f2 0f 58 c1          	addsd  xmm0,xmm1
10084a97:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10084a9b:	f3 0f 11 87 d4 01 00 	movss  DWORD PTR [edi+0x1d4],xmm0
10084aa2:	00 
10084aa3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10084aa8:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10084aac:	0f 5a c0             	cvtps2pd xmm0,xmm0
10084aaf:	f2 0f 58 05 00 94 1b 	addsd  xmm0,QWORD PTR ds:0x101b9400
10084ab6:	10 
10084ab7:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10084abb:	f3 0f 11 87 d8 01 00 	movss  DWORD PTR [edi+0x1d8],xmm0
10084ac2:	00 
10084ac3:	5f                   	pop    edi
10084ac4:	8b e5                	mov    esp,ebp
10084ac6:	5d                   	pop    ebp
10084ac7:	c3                   	ret
