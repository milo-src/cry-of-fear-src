
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e77c0 <.text+0xe67c0>:
100e77c0:	55                   	push   ebp
100e77c1:	8b ec                	mov    ebp,esp
100e77c3:	83 ec 68             	sub    esp,0x68
100e77c6:	56                   	push   esi
100e77c7:	57                   	push   edi
100e77c8:	8b f1                	mov    esi,ecx
100e77ca:	e8 e1 e5 00 00       	call   0x100f5db0
100e77cf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e77d2:	83 c0 74             	add    eax,0x74
100e77d5:	50                   	push   eax
100e77d6:	e8 45 1b 03 00       	call   0x10119320
100e77db:	8b 06                	mov    eax,DWORD PTR [esi]
100e77dd:	8d 4d f4             	lea    ecx,[ebp-0xc]
100e77e0:	83 c4 04             	add    esp,0x4
100e77e3:	51                   	push   ecx
100e77e4:	8b ce                	mov    ecx,esi
100e77e6:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
100e77ec:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e77f1:	f3 0f 10 05 28 97 1a 	movss  xmm0,DWORD PTR ds:0x101a9728
100e77f8:	10 
100e77f9:	f3 0f 10 65 f4       	movss  xmm4,DWORD PTR [ebp-0xc]
100e77fe:	f3 0f 10 48 28       	movss  xmm1,DWORD PTR [eax+0x28]
100e7803:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
100e7808:	f3 0f 10 58 30       	movss  xmm3,DWORD PTR [eax+0x30]
100e780d:	8d 45 98             	lea    eax,[ebp-0x68]
100e7810:	f3 0f 59 c8          	mulss  xmm1,xmm0
100e7814:	50                   	push   eax
100e7815:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e7818:	f3 0f 59 d0          	mulss  xmm2,xmm0
100e781c:	f3 0f 59 d8          	mulss  xmm3,xmm0
100e7820:	f3 0f 58 e1          	addss  xmm4,xmm1
100e7824:	f3 0f 10 4d f8       	movss  xmm1,DWORD PTR [ebp-0x8]
100e7829:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100e782e:	f3 0f 58 ca          	addss  xmm1,xmm2
100e7832:	f3 0f 58 c3          	addss  xmm0,xmm3
100e7836:	f3 0f 11 65 e8       	movss  DWORD PTR [ebp-0x18],xmm4
100e783b:	f3 0f 11 4d ec       	movss  DWORD PTR [ebp-0x14],xmm1
100e7840:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
100e7845:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e784b:	8d 45 e8             	lea    eax,[ebp-0x18]
100e784e:	6a 00                	push   0x0
100e7850:	50                   	push   eax
100e7851:	8d 45 f4             	lea    eax,[ebp-0xc]
100e7854:	50                   	push   eax
100e7855:	e8 a6 2f 03 00       	call   0x1011a800
100e785a:	83 c4 08             	add    esp,0x8
100e785d:	8b ce                	mov    ecx,esi
100e785f:	c7 44 24 08 00 00 00 	mov    DWORD PTR [esp+0x8],0x41000000
100e7866:	41 
100e7867:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
100e786e:	3f 
100e786f:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e7876:	e8 35 19 01 00       	call   0x100f91b0
100e787b:	f3 0f 10 45 a8       	movss  xmm0,DWORD PTR [ebp-0x58]
100e7880:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
100e7887:	10 
100e7888:	0f 2f c1             	comiss xmm0,xmm1
100e788b:	0f 82 c3 00 00 00    	jb     0x100e7954
100e7891:	8d 45 98             	lea    eax,[ebp-0x68]
100e7894:	50                   	push   eax
100e7895:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e7898:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e789e:	8d 45 e8             	lea    eax,[ebp-0x18]
100e78a1:	6a 03                	push   0x3
100e78a3:	6a 00                	push   0x0
100e78a5:	50                   	push   eax
100e78a6:	8d 45 f4             	lea    eax,[ebp-0xc]
100e78a9:	50                   	push   eax
100e78aa:	e8 31 2f 03 00       	call   0x1011a7e0
100e78af:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100e78b6:	10 
100e78b7:	83 c4 18             	add    esp,0x18
100e78ba:	0f 2f 45 a8          	comiss xmm0,DWORD PTR [ebp-0x58]
100e78be:	0f 86 18 02 00 00    	jbe    0x100e7adc
100e78c4:	8b 45 c8             	mov    eax,DWORD PTR [ebp-0x38]
100e78c7:	85 c0                	test   eax,eax
100e78c9:	75 0e                	jne    0x100e78d9
100e78cb:	50                   	push   eax
100e78cc:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100e78d2:	83 c4 04             	add    esp,0x4
100e78d5:	85 c0                	test   eax,eax
100e78d7:	74 13                	je     0x100e78ec
100e78d9:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
100e78dc:	85 c9                	test   ecx,ecx
100e78de:	74 0c                	je     0x100e78ec
100e78e0:	8b 01                	mov    eax,DWORD PTR [ecx]
100e78e2:	ff 90 c0 00 00 00    	call   DWORD PTR [eax+0xc0]
100e78e8:	85 c0                	test   eax,eax
100e78ea:	74 4b                	je     0x100e7937
100e78ec:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e78ef:	8b ce                	mov    ecx,esi
100e78f1:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100e78f7:	50                   	push   eax
100e78f8:	8d 45 dc             	lea    eax,[ebp-0x24]
100e78fb:	c7 45 dc 00 00 80 41 	mov    DWORD PTR [ebp-0x24],0x41800000
100e7902:	50                   	push   eax
100e7903:	8d 45 d0             	lea    eax,[ebp-0x30]
100e7906:	c7 45 e0 00 00 80 41 	mov    DWORD PTR [ebp-0x20],0x41800000
100e790d:	50                   	push   eax
100e790e:	8d 45 98             	lea    eax,[ebp-0x68]
100e7911:	c7 45 e4 00 00 90 41 	mov    DWORD PTR [ebp-0x1c],0x41900000
100e7918:	50                   	push   eax
100e7919:	8d 45 f4             	lea    eax,[ebp-0xc]
100e791c:	c7 45 d0 00 00 80 c1 	mov    DWORD PTR [ebp-0x30],0xc1800000
100e7923:	50                   	push   eax
100e7924:	c7 45 d4 00 00 80 c1 	mov    DWORD PTR [ebp-0x2c],0xc1800000
100e792b:	c7 45 d8 00 00 90 c1 	mov    DWORD PTR [ebp-0x28],0xc1900000
100e7932:	e8 e9 7e ff ff       	call   0x100df820
100e7937:	f3 0f 7e 45 ac       	movq   xmm0,QWORD PTR [ebp-0x54]
100e793c:	8b 45 b4             	mov    eax,DWORD PTR [ebp-0x4c]
100e793f:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
100e7946:	10 
100e7947:	66 0f d6 45 e8       	movq   QWORD PTR [ebp-0x18],xmm0
100e794c:	f3 0f 10 45 a8       	movss  xmm0,DWORD PTR [ebp-0x58]
100e7951:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
100e7954:	0f 2f c8             	comiss xmm1,xmm0
100e7957:	0f 86 7f 01 00 00    	jbe    0x100e7adc
100e795d:	8b 45 c8             	mov    eax,DWORD PTR [ebp-0x38]
100e7960:	85 c0                	test   eax,eax
100e7962:	75 12                	jne    0x100e7976
100e7964:	50                   	push   eax
100e7965:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100e796b:	83 c4 04             	add    esp,0x4
100e796e:	85 c0                	test   eax,eax
100e7970:	0f 84 f1 00 00 00    	je     0x100e7a67
100e7976:	8b 78 7c             	mov    edi,DWORD PTR [eax+0x7c]
100e7979:	85 ff                	test   edi,edi
100e797b:	0f 84 e6 00 00 00    	je     0x100e7a67
100e7981:	e8 ea 46 03 00       	call   0x1011c070
100e7986:	8b 15 88 31 22 10    	mov    edx,DWORD PTR ds:0x10223188
100e798c:	8d 45 98             	lea    eax,[ebp-0x68]
100e798f:	68 00 10 00 04       	push   0x4001000
100e7994:	50                   	push   eax
100e7995:	83 ec 0c             	sub    esp,0xc
100e7998:	8b 42 28             	mov    eax,DWORD PTR [edx+0x28]
100e799b:	8b cc                	mov    ecx,esp
100e799d:	51                   	push   ecx
100e799e:	89 01                	mov    DWORD PTR [ecx],eax
100e79a0:	8b 42 2c             	mov    eax,DWORD PTR [edx+0x2c]
100e79a3:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100e79a6:	8b 42 30             	mov    eax,DWORD PTR [edx+0x30]
100e79a9:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100e79ac:	8b cf                	mov    ecx,edi
100e79ae:	f3 0f 10 05 38 68 22 	movss  xmm0,DWORD PTR ds:0x10226838
100e79b5:	10 
100e79b6:	8b 07                	mov    eax,DWORD PTR [edi]
100e79b8:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100e79bd:	ff 76 04             	push   DWORD PTR [esi+0x4]
100e79c0:	ff 50 60             	call   DWORD PTR [eax+0x60]
100e79c3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e79c6:	50                   	push   eax
100e79c7:	50                   	push   eax
100e79c8:	e8 23 3f 03 00       	call   0x1011b8f0
100e79cd:	8b 07                	mov    eax,DWORD PTR [edi]
100e79cf:	83 c4 08             	add    esp,0x8
100e79d2:	8b cf                	mov    ecx,edi
100e79d4:	ff 50 50             	call   DWORD PTR [eax+0x50]
100e79d7:	85 c0                	test   eax,eax
100e79d9:	0f 84 88 00 00 00    	je     0x100e7a67
100e79df:	8b 07                	mov    eax,DWORD PTR [edi]
100e79e1:	8b cf                	mov    ecx,edi
100e79e3:	ff 50 50             	call   DWORD PTR [eax+0x50]
100e79e6:	83 f8 01             	cmp    eax,0x1
100e79e9:	74 7c                	je     0x100e7a67
100e79eb:	6a 01                	push   0x1
100e79ed:	6a 00                	push   0x0
100e79ef:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e79f5:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100e79f8:	83 c4 08             	add    esp,0x8
100e79fb:	83 f8 01             	cmp    eax,0x1
100e79fe:	b9 18 4e 1b 10       	mov    ecx,0x101b4e18
100e7a03:	bf 44 4e 1b 10       	mov    edi,0x101b4e44
100e7a08:	0f 45 cf             	cmovne ecx,edi
100e7a0b:	6a 64                	push   0x64
100e7a0d:	6a 00                	push   0x0
100e7a0f:	83 ec 08             	sub    esp,0x8
100e7a12:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e7a19:	3f 
100e7a1a:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e7a21:	8b 82 0c 02 00 00    	mov    eax,DWORD PTR [edx+0x20c]
100e7a27:	51                   	push   ecx
100e7a28:	6a 01                	push   0x1
100e7a2a:	50                   	push   eax
100e7a2b:	e8 c0 4f 01 00       	call   0x100fc9f0
100e7a30:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e7a33:	83 c4 0c             	add    esp,0xc
100e7a36:	83 c0 08             	add    eax,0x8
100e7a39:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
100e7a40:	40 
100e7a41:	c7 44 24 08 cd cc cc 	mov    DWORD PTR [esp+0x8],0x3dcccccd
100e7a48:	3d 
100e7a49:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3e800000
100e7a50:	3e 
100e7a51:	c7 04 24 00 00 a0 40 	mov    DWORD PTR [esp],0x40a00000
100e7a58:	50                   	push   eax
100e7a59:	e8 82 23 03 00       	call   0x10119de0
100e7a5e:	83 c4 14             	add    esp,0x14
100e7a61:	5f                   	pop    edi
100e7a62:	5e                   	pop    esi
100e7a63:	8b e5                	mov    esp,ebp
100e7a65:	5d                   	pop    ebp
100e7a66:	c3                   	ret
100e7a67:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e7a6a:	83 ec 10             	sub    esp,0x10
100e7a6d:	83 c0 08             	add    eax,0x8
100e7a70:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
100e7a77:	40 
100e7a78:	c7 44 24 08 9a 99 19 	mov    DWORD PTR [esp+0x8],0x3e19999a
100e7a7f:	3e 
100e7a80:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3e800000
100e7a87:	3e 
100e7a88:	c7 04 24 00 00 a0 40 	mov    DWORD PTR [esp],0x40a00000
100e7a8f:	50                   	push   eax
100e7a90:	e8 4b 23 03 00       	call   0x10119de0
100e7a95:	6a 01                	push   0x1
100e7a97:	6a 00                	push   0x0
100e7a99:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e7a9f:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100e7aa2:	83 c4 1c             	add    esp,0x1c
100e7aa5:	6a 64                	push   0x64
100e7aa7:	6a 00                	push   0x0
100e7aa9:	83 ec 08             	sub    esp,0x8
100e7aac:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e7ab3:	3f 
100e7ab4:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e7abb:	83 f8 01             	cmp    eax,0x1
100e7abe:	75 07                	jne    0x100e7ac7
100e7ac0:	68 c0 4d 1b 10       	push   0x101b4dc0
100e7ac5:	eb 05                	jmp    0x100e7acc
100e7ac7:	68 ec 4d 1b 10       	push   0x101b4dec
100e7acc:	6a 01                	push   0x1
100e7ace:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100e7ad4:	e8 17 4f 01 00       	call   0x100fc9f0
100e7ad9:	83 c4 1c             	add    esp,0x1c
100e7adc:	5f                   	pop    edi
100e7add:	5e                   	pop    esi
100e7ade:	8b e5                	mov    esp,ebp
100e7ae0:	5d                   	pop    ebp
100e7ae1:	c3                   	ret
