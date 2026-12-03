
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100587d0 <.text+0x577d0>:
100587d0:	55                   	push   ebp
100587d1:	8b ec                	mov    ebp,esp
100587d3:	81 ec 38 06 00 00    	sub    esp,0x638
100587d9:	a1 00 06 19 10       	mov    eax,ds:0x10190600
100587de:	33 c5                	xor    eax,ebp
100587e0:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100587e3:	53                   	push   ebx
100587e4:	56                   	push   esi
100587e5:	57                   	push   edi
100587e6:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100587e9:	8b 07                	mov    eax,DWORD PTR [edi]
100587eb:	8b 00                	mov    eax,DWORD PTR [eax]
100587ed:	3b 05 44 dd 4c 10    	cmp    eax,DWORD PTR ds:0x104cdd44
100587f3:	0f 85 a9 04 00 00    	jne    0x10058ca2
100587f9:	8d 85 d8 f9 ff ff    	lea    eax,[ebp-0x628]
100587ff:	50                   	push   eax
10058800:	8d 85 e4 f9 ff ff    	lea    eax,[ebp-0x61c]
10058806:	50                   	push   eax
10058807:	8b 47 10             	mov    eax,DWORD PTR [edi+0x10]
1005880a:	83 ec 0c             	sub    esp,0xc
1005880d:	8b cc                	mov    ecx,esp
1005880f:	89 01                	mov    DWORD PTR [ecx],eax
10058811:	8b 47 14             	mov    eax,DWORD PTR [edi+0x14]
10058814:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
10058817:	8b 47 18             	mov    eax,DWORD PTR [edi+0x18]
1005881a:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1005881d:	e8 1e 06 00 00       	call   0x10058e40
10058822:	f3 0f 10 57 08       	movss  xmm2,DWORD PTR [edi+0x8]
10058827:	33 f6                	xor    esi,esi
10058829:	f3 0f 10 5f 04       	movss  xmm3,DWORD PTR [edi+0x4]
1005882e:	0f 28 c2             	movaps xmm0,xmm2
10058831:	f3 0f 59 85 dc f9 ff 	mulss  xmm0,DWORD PTR [ebp-0x624]
10058838:	ff 
10058839:	0f 28 e3             	movaps xmm4,xmm3
1005883c:	83 c4 14             	add    esp,0x14
1005883f:	8b 47 1c             	mov    eax,DWORD PTR [edi+0x1c]
10058842:	f3 0f 59 a5 d8 f9 ff 	mulss  xmm4,DWORD PTR [ebp-0x628]
10058849:	ff 
1005884a:	f3 0f 59 9d e4 f9 ff 	mulss  xmm3,DWORD PTR [ebp-0x61c]
10058851:	ff 
10058852:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
10058855:	f3 0f 59 95 e8 f9 ff 	mulss  xmm2,DWORD PTR [ebp-0x618]
1005885c:	ff 
1005885d:	f3 0f 58 e0          	addss  xmm4,xmm0
10058861:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
10058864:	f3 0f 10 4f 0c       	movss  xmm1,DWORD PTR [edi+0xc]
10058869:	0f 28 c1             	movaps xmm0,xmm1
1005886c:	89 85 d4 f9 ff ff    	mov    DWORD PTR [ebp-0x62c],eax
10058872:	f3 0f 59 85 e0 f9 ff 	mulss  xmm0,DWORD PTR [ebp-0x620]
10058879:	ff 
1005887a:	f3 0f 58 da          	addss  xmm3,xmm2
1005887e:	8b 07                	mov    eax,DWORD PTR [edi]
10058880:	f3 0f 59 8d ec f9 ff 	mulss  xmm1,DWORD PTR [ebp-0x614]
10058887:	ff 
10058888:	89 8d d0 f9 ff ff    	mov    DWORD PTR [ebp-0x630],ecx
1005888e:	f3 0f 58 e0          	addss  xmm4,xmm0
10058892:	8b 58 24             	mov    ebx,DWORD PTR [eax+0x24]
10058895:	f3 0f 58 d9          	addss  xmm3,xmm1
10058899:	8d 53 10             	lea    edx,[ebx+0x10]
1005889c:	f3 0f 11 a5 c8 f9 ff 	movss  DWORD PTR [ebp-0x638],xmm4
100588a3:	ff 
100588a4:	f3 0f 11 9d cc f9 ff 	movss  DWORD PTR [ebp-0x634],xmm3
100588ab:	ff 
100588ac:	39 73 08             	cmp    DWORD PTR [ebx+0x8],esi
100588af:	7e 29                	jle    0x100588da
100588b1:	8d 8d 00 fd ff ff    	lea    ecx,[ebp-0x300]
100588b7:	8b 02                	mov    eax,DWORD PTR [edx]
100588b9:	8d 49 0c             	lea    ecx,[ecx+0xc]
100588bc:	89 41 f0             	mov    DWORD PTR [ecx-0x10],eax
100588bf:	8d 52 1c             	lea    edx,[edx+0x1c]
100588c2:	8b 42 e8             	mov    eax,DWORD PTR [edx-0x18]
100588c5:	46                   	inc    esi
100588c6:	89 41 f4             	mov    DWORD PTR [ecx-0xc],eax
100588c9:	8b 42 ec             	mov    eax,DWORD PTR [edx-0x14]
100588cc:	89 41 f8             	mov    DWORD PTR [ecx-0x8],eax
100588cf:	3b 73 08             	cmp    esi,DWORD PTR [ebx+0x8]
100588d2:	7c e3                	jl     0x100588b7
100588d4:	8b 8d d0 f9 ff ff    	mov    ecx,DWORD PTR [ebp-0x630]
100588da:	8d 85 f0 f9 ff ff    	lea    eax,[ebp-0x610]
100588e0:	50                   	push   eax
100588e1:	8d 85 d8 f9 ff ff    	lea    eax,[ebp-0x628]
100588e7:	50                   	push   eax
100588e8:	8b c1                	mov    eax,ecx
100588ea:	f7 d8                	neg    eax
100588ec:	51                   	push   ecx
100588ed:	66 0f 6e c0          	movd   xmm0,eax
100588f1:	8d 47 04             	lea    eax,[edi+0x4]
100588f4:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100588f7:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100588fc:	50                   	push   eax
100588fd:	e8 6e be 03 00       	call   0x10094770
10058902:	f3 0f 10 85 f0 f9 ff 	movss  xmm0,DWORD PTR [ebp-0x610]
10058909:	ff 
1005890a:	8d 85 fc f9 ff ff    	lea    eax,[ebp-0x604]
10058910:	83 c4 10             	add    esp,0x10
10058913:	50                   	push   eax
10058914:	83 ec 0c             	sub    esp,0xc
10058917:	8b c4                	mov    eax,esp
10058919:	83 ec 0c             	sub    esp,0xc
1005891c:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10058920:	f3 0f 10 85 f4 f9 ff 	movss  xmm0,DWORD PTR [ebp-0x60c]
10058927:	ff 
10058928:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1005892d:	f3 0f 10 85 f8 f9 ff 	movss  xmm0,DWORD PTR [ebp-0x608]
10058934:	ff 
10058935:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1005893a:	8b c4                	mov    eax,esp
1005893c:	f3 0f 10 85 d8 f9 ff 	movss  xmm0,DWORD PTR [ebp-0x628]
10058943:	ff 
10058944:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10058948:	f3 0f 10 85 dc f9 ff 	movss  xmm0,DWORD PTR [ebp-0x624]
1005894f:	ff 
10058950:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10058955:	f3 0f 10 85 e0 f9 ff 	movss  xmm0,DWORD PTR [ebp-0x620]
1005895c:	ff 
1005895d:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10058962:	8d 85 fc fc ff ff    	lea    eax,[ebp-0x304]
10058968:	ff 73 08             	push   DWORD PTR [ebx+0x8]
1005896b:	50                   	push   eax
1005896c:	e8 4f f0 ff ff       	call   0x100579c0
10058971:	66 0f 6e 85 d0 f9 ff 	movd   xmm0,DWORD PTR [ebp-0x630]
10058978:	ff 
10058979:	8d 5f 04             	lea    ebx,[edi+0x4]
1005897c:	83 c4 24             	add    esp,0x24
1005897f:	8b f0                	mov    esi,eax
10058981:	8d 85 f0 f9 ff ff    	lea    eax,[ebp-0x610]
10058987:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1005898a:	50                   	push   eax
1005898b:	8d 85 d8 f9 ff ff    	lea    eax,[ebp-0x628]
10058991:	50                   	push   eax
10058992:	51                   	push   ecx
10058993:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10058998:	53                   	push   ebx
10058999:	e8 d2 bd 03 00       	call   0x10094770
1005899e:	f3 0f 10 85 f0 f9 ff 	movss  xmm0,DWORD PTR [ebp-0x610]
100589a5:	ff 
100589a6:	8d 85 fc fc ff ff    	lea    eax,[ebp-0x304]
100589ac:	f3 0f 10 1d 28 e4 13 	movss  xmm3,DWORD PTR ds:0x1013e428
100589b3:	10 
100589b4:	83 c4 10             	add    esp,0x10
100589b7:	50                   	push   eax
100589b8:	83 ec 0c             	sub    esp,0xc
100589bb:	8b c4                	mov    eax,esp
100589bd:	83 ec 0c             	sub    esp,0xc
100589c0:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100589c4:	f3 0f 10 85 f4 f9 ff 	movss  xmm0,DWORD PTR [ebp-0x60c]
100589cb:	ff 
100589cc:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100589d1:	f3 0f 10 85 f8 f9 ff 	movss  xmm0,DWORD PTR [ebp-0x608]
100589d8:	ff 
100589d9:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100589de:	8b c4                	mov    eax,esp
100589e0:	f3 0f 10 95 d8 f9 ff 	movss  xmm2,DWORD PTR [ebp-0x628]
100589e7:	ff 
100589e8:	f3 0f 10 8d dc f9 ff 	movss  xmm1,DWORD PTR [ebp-0x624]
100589ef:	ff 
100589f0:	f3 0f 10 85 e0 f9 ff 	movss  xmm0,DWORD PTR [ebp-0x620]
100589f7:	ff 
100589f8:	f3 0f 59 d3          	mulss  xmm2,xmm3
100589fc:	56                   	push   esi
100589fd:	f3 0f 59 cb          	mulss  xmm1,xmm3
10058a01:	f3 0f 59 c3          	mulss  xmm0,xmm3
10058a05:	f3 0f 11 10          	movss  DWORD PTR [eax],xmm2
10058a09:	f3 0f 11 48 04       	movss  DWORD PTR [eax+0x4],xmm1
10058a0e:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10058a13:	8d 85 fc f9 ff ff    	lea    eax,[ebp-0x604]
10058a19:	50                   	push   eax
10058a1a:	e8 a1 ef ff ff       	call   0x100579c0
10058a1f:	83 c4 24             	add    esp,0x24
10058a22:	8b f0                	mov    esi,eax
10058a24:	8d 85 f0 f9 ff ff    	lea    eax,[ebp-0x610]
10058a2a:	50                   	push   eax
10058a2b:	8d 85 e4 f9 ff ff    	lea    eax,[ebp-0x61c]
10058a31:	8b 8d d4 f9 ff ff    	mov    ecx,DWORD PTR [ebp-0x62c]
10058a37:	f7 d9                	neg    ecx
10058a39:	50                   	push   eax
10058a3a:	51                   	push   ecx
10058a3b:	66 0f 6e c1          	movd   xmm0,ecx
10058a3f:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10058a42:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10058a47:	53                   	push   ebx
10058a48:	e8 23 bd 03 00       	call   0x10094770
10058a4d:	f3 0f 10 85 f0 f9 ff 	movss  xmm0,DWORD PTR [ebp-0x610]
10058a54:	ff 
10058a55:	8d 85 fc f9 ff ff    	lea    eax,[ebp-0x604]
10058a5b:	83 c4 10             	add    esp,0x10
10058a5e:	50                   	push   eax
10058a5f:	83 ec 0c             	sub    esp,0xc
10058a62:	8b c4                	mov    eax,esp
10058a64:	83 ec 0c             	sub    esp,0xc
10058a67:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10058a6b:	f3 0f 10 85 f4 f9 ff 	movss  xmm0,DWORD PTR [ebp-0x60c]
10058a72:	ff 
10058a73:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10058a78:	f3 0f 10 85 f8 f9 ff 	movss  xmm0,DWORD PTR [ebp-0x608]
10058a7f:	ff 
10058a80:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10058a85:	8b c4                	mov    eax,esp
10058a87:	f3 0f 10 85 e4 f9 ff 	movss  xmm0,DWORD PTR [ebp-0x61c]
10058a8e:	ff 
10058a8f:	56                   	push   esi
10058a90:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10058a94:	f3 0f 10 85 e8 f9 ff 	movss  xmm0,DWORD PTR [ebp-0x618]
10058a9b:	ff 
10058a9c:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10058aa1:	f3 0f 10 85 ec f9 ff 	movss  xmm0,DWORD PTR [ebp-0x614]
10058aa8:	ff 
10058aa9:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10058aae:	8d 85 fc fc ff ff    	lea    eax,[ebp-0x304]
10058ab4:	50                   	push   eax
10058ab5:	e8 06 ef ff ff       	call   0x100579c0
10058aba:	66 0f 6e 85 d4 f9 ff 	movd   xmm0,DWORD PTR [ebp-0x62c]
10058ac1:	ff 
10058ac2:	83 c4 24             	add    esp,0x24
10058ac5:	8b f0                	mov    esi,eax
10058ac7:	8d 85 f0 f9 ff ff    	lea    eax,[ebp-0x610]
10058acd:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10058ad0:	50                   	push   eax
10058ad1:	8d 85 e4 f9 ff ff    	lea    eax,[ebp-0x61c]
10058ad7:	50                   	push   eax
10058ad8:	51                   	push   ecx
10058ad9:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10058ade:	53                   	push   ebx
10058adf:	e8 8c bc 03 00       	call   0x10094770
10058ae4:	f3 0f 10 85 f0 f9 ff 	movss  xmm0,DWORD PTR [ebp-0x610]
10058aeb:	ff 
10058aec:	8d 85 fc fc ff ff    	lea    eax,[ebp-0x304]
10058af2:	f3 0f 10 1d 28 e4 13 	movss  xmm3,DWORD PTR ds:0x1013e428
10058af9:	10 
10058afa:	83 c4 10             	add    esp,0x10
10058afd:	50                   	push   eax
10058afe:	83 ec 0c             	sub    esp,0xc
10058b01:	8b c4                	mov    eax,esp
10058b03:	83 ec 0c             	sub    esp,0xc
10058b06:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10058b0a:	f3 0f 10 85 f4 f9 ff 	movss  xmm0,DWORD PTR [ebp-0x60c]
10058b11:	ff 
10058b12:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10058b17:	f3 0f 10 85 f8 f9 ff 	movss  xmm0,DWORD PTR [ebp-0x608]
10058b1e:	ff 
10058b1f:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10058b24:	8b c4                	mov    eax,esp
10058b26:	f3 0f 10 95 e8 f9 ff 	movss  xmm2,DWORD PTR [ebp-0x618]
10058b2d:	ff 
10058b2e:	f3 0f 10 8d ec f9 ff 	movss  xmm1,DWORD PTR [ebp-0x614]
10058b35:	ff 
10058b36:	f3 0f 10 85 e4 f9 ff 	movss  xmm0,DWORD PTR [ebp-0x61c]
10058b3d:	ff 
10058b3e:	f3 0f 59 d3          	mulss  xmm2,xmm3
10058b42:	56                   	push   esi
10058b43:	f3 0f 59 cb          	mulss  xmm1,xmm3
10058b47:	f3 0f 59 c3          	mulss  xmm0,xmm3
10058b4b:	f3 0f 11 50 04       	movss  DWORD PTR [eax+0x4],xmm2
10058b50:	f3 0f 11 48 08       	movss  DWORD PTR [eax+0x8],xmm1
10058b55:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10058b59:	8d 85 fc f9 ff ff    	lea    eax,[ebp-0x604]
10058b5f:	50                   	push   eax
10058b60:	e8 5b ee ff ff       	call   0x100579c0
10058b65:	8b d8                	mov    ebx,eax
10058b67:	83 c4 24             	add    esp,0x24
10058b6a:	85 db                	test   ebx,ebx
10058b6c:	0f 84 30 01 00 00    	je     0x10058ca2
10058b72:	8b 4f 1c             	mov    ecx,DWORD PTR [edi+0x1c]
10058b75:	ff 31                	push   DWORD PTR [ecx]
10058b77:	68 c0 84 00 00       	push   0x84c0
10058b7c:	e8 8f 82 00 00       	call   0x10060e10
10058b81:	83 c4 08             	add    esp,0x8
10058b84:	6a 09                	push   0x9
10058b86:	ff 15 48 e6 1b 10    	call   DWORD PTR ds:0x101be648
10058b8c:	85 db                	test   ebx,ebx
10058b8e:	0f 8e f2 00 00 00    	jle    0x10058c86
10058b94:	f3 0f 10 2d f0 cc 13 	movss  xmm5,DWORD PTR ds:0x1013ccf0
10058b9b:	10 
10058b9c:	8d b5 fc fc ff ff    	lea    esi,[ebp-0x304]
10058ba2:	f3 0f 10 35 28 ee 13 	movss  xmm6,DWORD PTR ds:0x1013ee28
10058ba9:	10 
10058baa:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
10058bb0:	f3 0f 10 8d e8 f9 ff 	movss  xmm1,DWORD PTR [ebp-0x618]
10058bb7:	ff 
10058bb8:	83 ec 08             	sub    esp,0x8
10058bbb:	f3 0f 59 4e 04       	mulss  xmm1,DWORD PTR [esi+0x4]
10058bc0:	f3 0f 10 85 e4 f9 ff 	movss  xmm0,DWORD PTR [ebp-0x61c]
10058bc7:	ff 
10058bc8:	f3 0f 59 06          	mulss  xmm0,DWORD PTR [esi]
10058bcc:	f3 0f 58 c8          	addss  xmm1,xmm0
10058bd0:	f3 0f 10 85 ec f9 ff 	movss  xmm0,DWORD PTR [ebp-0x614]
10058bd7:	ff 
10058bd8:	f3 0f 59 46 08       	mulss  xmm0,DWORD PTR [esi+0x8]
10058bdd:	f3 0f 58 c8          	addss  xmm1,xmm0
10058be1:	66 0f 6e 85 d4 f9 ff 	movd   xmm0,DWORD PTR [ebp-0x62c]
10058be8:	ff 
10058be9:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10058bec:	f3 0f 5c 8d cc f9 ff 	subss  xmm1,DWORD PTR [ebp-0x634]
10058bf3:	ff 
10058bf4:	f3 0f 5e c8          	divss  xmm1,xmm0
10058bf8:	f3 0f 10 85 d8 f9 ff 	movss  xmm0,DWORD PTR [ebp-0x628]
10058bff:	ff 
10058c00:	f3 0f 59 06          	mulss  xmm0,DWORD PTR [esi]
10058c04:	f3 0f 58 cd          	addss  xmm1,xmm5
10058c08:	f3 0f 59 ce          	mulss  xmm1,xmm6
10058c0c:	f3 0f 11 4c 24 04    	movss  DWORD PTR [esp+0x4],xmm1
10058c12:	f3 0f 10 8d dc f9 ff 	movss  xmm1,DWORD PTR [ebp-0x624]
10058c19:	ff 
10058c1a:	f3 0f 59 4e 04       	mulss  xmm1,DWORD PTR [esi+0x4]
10058c1f:	f3 0f 58 c8          	addss  xmm1,xmm0
10058c23:	f3 0f 10 85 e0 f9 ff 	movss  xmm0,DWORD PTR [ebp-0x620]
10058c2a:	ff 
10058c2b:	f3 0f 59 46 08       	mulss  xmm0,DWORD PTR [esi+0x8]
10058c30:	f3 0f 58 c8          	addss  xmm1,xmm0
10058c34:	66 0f 6e 85 d0 f9 ff 	movd   xmm0,DWORD PTR [ebp-0x630]
10058c3b:	ff 
10058c3c:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10058c3f:	f3 0f 5c 8d c8 f9 ff 	subss  xmm1,DWORD PTR [ebp-0x638]
10058c46:	ff 
10058c47:	f3 0f 5e c8          	divss  xmm1,xmm0
10058c4b:	f3 0f 58 cd          	addss  xmm1,xmm5
10058c4f:	f3 0f 59 ce          	mulss  xmm1,xmm6
10058c53:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
10058c58:	68 c0 84 00 00       	push   0x84c0
10058c5d:	ff 15 70 e7 1b 10    	call   DWORD PTR ds:0x101be770
10058c63:	56                   	push   esi
10058c64:	ff 15 4c e7 1b 10    	call   DWORD PTR ds:0x101be74c
10058c6a:	f3 0f 10 2d f0 cc 13 	movss  xmm5,DWORD PTR ds:0x1013ccf0
10058c71:	10 
10058c72:	83 c6 0c             	add    esi,0xc
10058c75:	f3 0f 10 35 28 ee 13 	movss  xmm6,DWORD PTR ds:0x1013ee28
10058c7c:	10 
10058c7d:	83 eb 01             	sub    ebx,0x1
10058c80:	0f 85 2a ff ff ff    	jne    0x10058bb0
10058c86:	ff 15 a0 e6 1b 10    	call   DWORD PTR ds:0x101be6a0
10058c8c:	b8 01 00 00 00       	mov    eax,0x1
10058c91:	5f                   	pop    edi
10058c92:	5e                   	pop    esi
10058c93:	5b                   	pop    ebx
10058c94:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
10058c97:	33 cd                	xor    ecx,ebp
10058c99:	e8 22 b6 05 00       	call   0x100b42c0
10058c9e:	8b e5                	mov    esp,ebp
10058ca0:	5d                   	pop    ebp
10058ca1:	c3                   	ret
10058ca2:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
10058ca5:	33 c0                	xor    eax,eax
10058ca7:	5f                   	pop    edi
10058ca8:	5e                   	pop    esi
10058ca9:	33 cd                	xor    ecx,ebp
10058cab:	5b                   	pop    ebx
10058cac:	e8 0f b6 05 00       	call   0x100b42c0
10058cb1:	8b e5                	mov    esp,ebp
10058cb3:	5d                   	pop    ebp
10058cb4:	c3                   	ret
