
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10087950 <.text+0x86950>:
10087950:	55                   	push   ebp
10087951:	8b ec                	mov    ebp,esp
10087953:	81 ec 88 00 00 00    	sub    esp,0x88
10087959:	53                   	push   ebx
1008795a:	8b d9                	mov    ebx,ecx
1008795c:	56                   	push   esi
1008795d:	8b 03                	mov    eax,DWORD PTR [ebx]
1008795f:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
10087965:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
10087968:	85 c0                	test   eax,eax
1008796a:	8d 41 50             	lea    eax,[ecx+0x50]
1008796d:	50                   	push   eax
1008796e:	74 07                	je     0x10087977
10087970:	e8 ab 19 09 00       	call   0x10119320
10087975:	eb 05                	jmp    0x1008797c
10087977:	e8 c4 18 09 00       	call   0x10119240
1008797c:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1008797f:	83 c4 04             	add    esp,0x4
10087982:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10087987:	f3 0f 10 69 08       	movss  xmm5,DWORD PTR [ecx+0x8]
1008798c:	f3 0f 11 6d e8       	movss  DWORD PTR [ebp-0x18],xmm5
10087991:	f3 0f 10 71 0c       	movss  xmm6,DWORD PTR [ecx+0xc]
10087996:	f3 0f 11 75 ec       	movss  DWORD PTR [ebp-0x14],xmm6
1008799b:	f3 0f 10 89 fc 00 00 	movss  xmm1,DWORD PTR [ecx+0xfc]
100879a2:	00 
100879a3:	f3 0f 10 41 10       	movss  xmm0,DWORD PTR [ecx+0x10]
100879a8:	0f 5a c9             	cvtps2pd xmm1,xmm1
100879ab:	0f 5a c0             	cvtps2pd xmm0,xmm0
100879ae:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
100879b5:	10 
100879b6:	f2 0f 58 c8          	addsd  xmm1,xmm0
100879ba:	66 0f 5a e1          	cvtpd2ps xmm4,xmm1
100879be:	f3 0f 10 4d 08       	movss  xmm1,DWORD PTR [ebp+0x8]
100879c3:	f3 0f 11 65 f0       	movss  DWORD PTR [ebp-0x10],xmm4
100879c8:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
100879cd:	f3 0f 10 58 30       	movss  xmm3,DWORD PTR [eax+0x30]
100879d2:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
100879d7:	8d 45 b0             	lea    eax,[ebp-0x50]
100879da:	f3 0f 59 c1          	mulss  xmm0,xmm1
100879de:	50                   	push   eax
100879df:	f3 0f 59 d1          	mulss  xmm2,xmm1
100879e3:	8d 45 f4             	lea    eax,[ebp-0xc]
100879e6:	f3 0f 59 d9          	mulss  xmm3,xmm1
100879ea:	f3 0f 58 c5          	addss  xmm0,xmm5
100879ee:	f3 0f 58 d6          	addss  xmm2,xmm6
100879f2:	f3 0f 58 dc          	addss  xmm3,xmm4
100879f6:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
100879fb:	f3 0f 11 55 f8       	movss  DWORD PTR [ebp-0x8],xmm2
10087a00:	f3 0f 11 5d fc       	movss  DWORD PTR [ebp-0x4],xmm3
10087a05:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
10087a0b:	6a 03                	push   0x3
10087a0d:	6a 00                	push   0x0
10087a0f:	50                   	push   eax
10087a10:	8d 45 e8             	lea    eax,[ebp-0x18]
10087a13:	50                   	push   eax
10087a14:	e8 c7 2d 09 00       	call   0x1011a7e0
10087a19:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
10087a1f:	83 c4 18             	add    esp,0x18
10087a22:	85 c9                	test   ecx,ecx
10087a24:	74 78                	je     0x10087a9e
10087a26:	8b 01                	mov    eax,DWORD PTR [ecx]
10087a28:	ff 50 20             	call   DWORD PTR [eax+0x20]
10087a2b:	85 c0                	test   eax,eax
10087a2d:	74 6f                	je     0x10087a9e
10087a2f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10087a34:	57                   	push   edi
10087a35:	bf 01 00 00 00       	mov    edi,0x1
10087a3a:	39 b8 90 00 00 00    	cmp    DWORD PTR [eax+0x90],edi
10087a40:	7c 5b                	jl     0x10087a9d
10087a42:	57                   	push   edi
10087a43:	e8 38 1c 09 00       	call   0x10119680
10087a48:	8b f0                	mov    esi,eax
10087a4a:	83 c4 04             	add    esp,0x4
10087a4d:	85 f6                	test   esi,esi
10087a4f:	74 3e                	je     0x10087a8f
10087a51:	8b 16                	mov    edx,DWORD PTR [esi]
10087a53:	8b ce                	mov    ecx,esi
10087a55:	ff 92 bc 00 00 00    	call   DWORD PTR [edx+0xbc]
10087a5b:	85 c0                	test   eax,eax
10087a5d:	74 30                	je     0x10087a8f
10087a5f:	8d 85 78 ff ff ff    	lea    eax,[ebp-0x88]
10087a65:	50                   	push   eax
10087a66:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10087a69:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10087a6f:	8d 45 f4             	lea    eax,[ebp-0xc]
10087a72:	6a 03                	push   0x3
10087a74:	50                   	push   eax
10087a75:	8d 45 e8             	lea    eax,[ebp-0x18]
10087a78:	50                   	push   eax
10087a79:	e8 e2 2d 09 00       	call   0x1011a860
10087a7e:	8b 45 a8             	mov    eax,DWORD PTR [ebp-0x58]
10087a81:	83 c4 14             	add    esp,0x14
10087a84:	8b 4d e0             	mov    ecx,DWORD PTR [ebp-0x20]
10087a87:	85 c0                	test   eax,eax
10087a89:	0f 45 c8             	cmovne ecx,eax
10087a8c:	89 4d e0             	mov    DWORD PTR [ebp-0x20],ecx
10087a8f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10087a94:	47                   	inc    edi
10087a95:	3b b8 90 00 00 00    	cmp    edi,DWORD PTR [eax+0x90]
10087a9b:	7e a5                	jle    0x10087a42
10087a9d:	5f                   	pop    edi
10087a9e:	8b 75 e0             	mov    esi,DWORD PTR [ebp-0x20]
10087aa1:	85 f6                	test   esi,esi
10087aa3:	74 44                	je     0x10087ae9
10087aa5:	80 7d 14 00          	cmp    BYTE PTR [ebp+0x14],0x0
10087aa9:	8b 76 7c             	mov    esi,DWORD PTR [esi+0x7c]
10087aac:	74 0e                	je     0x10087abc
10087aae:	8b 06                	mov    eax,DWORD PTR [esi]
10087ab0:	8b ce                	mov    ecx,esi
10087ab2:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
10087ab8:	85 c0                	test   eax,eax
10087aba:	74 2d                	je     0x10087ae9
10087abc:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
10087abf:	85 c0                	test   eax,eax
10087ac1:	7e 1c                	jle    0x10087adf
10087ac3:	ff 75 10             	push   DWORD PTR [ebp+0x10]
10087ac6:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
10087ac9:	8b 16                	mov    edx,DWORD PTR [esi]
10087acb:	66 0f 6e c0          	movd   xmm0,eax
10087acf:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10087ad2:	51                   	push   ecx
10087ad3:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10087ad8:	51                   	push   ecx
10087ad9:	51                   	push   ecx
10087ada:	8b ce                	mov    ecx,esi
10087adc:	ff 52 64             	call   DWORD PTR [edx+0x64]
10087adf:	8b c6                	mov    eax,esi
10087ae1:	5e                   	pop    esi
10087ae2:	5b                   	pop    ebx
10087ae3:	8b e5                	mov    esp,ebp
10087ae5:	5d                   	pop    ebp
10087ae6:	c2 14 00             	ret    0x14
10087ae9:	5e                   	pop    esi
10087aea:	33 c0                	xor    eax,eax
10087aec:	5b                   	pop    ebx
10087aed:	8b e5                	mov    esp,ebp
10087aef:	5d                   	pop    ebp
10087af0:	c2 14 00             	ret    0x14
