
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007b970 <.text+0x7a970>:
1007b970:	55                   	push   ebp
1007b971:	8b ec                	mov    ebp,esp
1007b973:	81 ec 88 00 00 00    	sub    esp,0x88
1007b979:	53                   	push   ebx
1007b97a:	8b d9                	mov    ebx,ecx
1007b97c:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1007b97f:	56                   	push   esi
1007b980:	57                   	push   edi
1007b981:	8b 01                	mov    eax,DWORD PTR [ecx]
1007b983:	83 e8 01             	sub    eax,0x1
1007b986:	0f 84 47 02 00 00    	je     0x1007bbd3
1007b98c:	83 e8 01             	sub    eax,0x1
1007b98f:	74 38                	je     0x1007b9c9
1007b991:	83 e8 01             	sub    eax,0x1
1007b994:	74 11                	je     0x1007b9a7
1007b996:	51                   	push   ecx
1007b997:	8b cb                	mov    ecx,ebx
1007b999:	e8 72 39 04 00       	call   0x100bf310
1007b99e:	5f                   	pop    edi
1007b99f:	5e                   	pop    esi
1007b9a0:	5b                   	pop    ebx
1007b9a1:	8b e5                	mov    esp,ebp
1007b9a3:	5d                   	pop    ebp
1007b9a4:	c2 04 00             	ret    0x4
1007b9a7:	6a 64                	push   0x64
1007b9a9:	6a 00                	push   0x0
1007b9ab:	83 ec 08             	sub    esp,0x8
1007b9ae:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1007b9b5:	3f 
1007b9b6:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007b9bd:	68 d0 c1 1b 10       	push   0x101bc1d0
1007b9c2:	6a 04                	push   0x4
1007b9c4:	e9 f0 01 00 00       	jmp    0x1007bbb9
1007b9c9:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1007b9cc:	83 c0 50             	add    eax,0x50
1007b9cf:	50                   	push   eax
1007b9d0:	e8 6b d8 09 00       	call   0x10119240
1007b9d5:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1007b9d8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007b9dd:	f3 0f 10 69 08       	movss  xmm5,DWORD PTR [ecx+0x8]
1007b9e2:	f3 0f 11 6d f4       	movss  DWORD PTR [ebp-0xc],xmm5
1007b9e7:	f3 0f 10 71 0c       	movss  xmm6,DWORD PTR [ecx+0xc]
1007b9ec:	f3 0f 11 75 f8       	movss  DWORD PTR [ebp-0x8],xmm6
1007b9f1:	f3 0f 10 89 fc 00 00 	movss  xmm1,DWORD PTR [ecx+0xfc]
1007b9f8:	00 
1007b9f9:	f3 0f 10 41 10       	movss  xmm0,DWORD PTR [ecx+0x10]
1007b9fe:	0f 5a c9             	cvtps2pd xmm1,xmm1
1007ba01:	0f 5a c0             	cvtps2pd xmm0,xmm0
1007ba04:	f2 0f 59 0d 18 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e18
1007ba0b:	10 
1007ba0c:	f2 0f 58 c8          	addsd  xmm1,xmm0
1007ba10:	66 0f 5a e1          	cvtpd2ps xmm4,xmm1
1007ba14:	f3 0f 10 0d c0 13 1a 	movss  xmm1,DWORD PTR ds:0x101a13c0
1007ba1b:	10 
1007ba1c:	f3 0f 11 65 fc       	movss  DWORD PTR [ebp-0x4],xmm4
1007ba21:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
1007ba26:	f3 0f 10 58 30       	movss  xmm3,DWORD PTR [eax+0x30]
1007ba2b:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
1007ba30:	8d 45 b0             	lea    eax,[ebp-0x50]
1007ba33:	f3 0f 59 c1          	mulss  xmm0,xmm1
1007ba37:	50                   	push   eax
1007ba38:	f3 0f 59 d1          	mulss  xmm2,xmm1
1007ba3c:	8d 45 e8             	lea    eax,[ebp-0x18]
1007ba3f:	f3 0f 59 d9          	mulss  xmm3,xmm1
1007ba43:	f3 0f 58 c5          	addss  xmm0,xmm5
1007ba47:	f3 0f 58 d6          	addss  xmm2,xmm6
1007ba4b:	f3 0f 58 dc          	addss  xmm3,xmm4
1007ba4f:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
1007ba54:	f3 0f 11 55 ec       	movss  DWORD PTR [ebp-0x14],xmm2
1007ba59:	f3 0f 11 5d f0       	movss  DWORD PTR [ebp-0x10],xmm3
1007ba5e:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1007ba64:	6a 03                	push   0x3
1007ba66:	6a 00                	push   0x0
1007ba68:	50                   	push   eax
1007ba69:	8d 45 f4             	lea    eax,[ebp-0xc]
1007ba6c:	50                   	push   eax
1007ba6d:	e8 6e ed 09 00       	call   0x1011a7e0
1007ba72:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1007ba78:	83 c4 1c             	add    esp,0x1c
1007ba7b:	85 c9                	test   ecx,ecx
1007ba7d:	74 7c                	je     0x1007bafb
1007ba7f:	8b 01                	mov    eax,DWORD PTR [ecx]
1007ba81:	ff 50 20             	call   DWORD PTR [eax+0x20]
1007ba84:	85 c0                	test   eax,eax
1007ba86:	74 73                	je     0x1007bafb
1007ba88:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007ba8d:	bf 01 00 00 00       	mov    edi,0x1
1007ba92:	39 b8 90 00 00 00    	cmp    DWORD PTR [eax+0x90],edi
1007ba98:	7c 61                	jl     0x1007bafb
1007ba9a:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
1007baa0:	57                   	push   edi
1007baa1:	e8 da db 09 00       	call   0x10119680
1007baa6:	8b f0                	mov    esi,eax
1007baa8:	83 c4 04             	add    esp,0x4
1007baab:	85 f6                	test   esi,esi
1007baad:	74 3e                	je     0x1007baed
1007baaf:	8b 16                	mov    edx,DWORD PTR [esi]
1007bab1:	8b ce                	mov    ecx,esi
1007bab3:	ff 92 bc 00 00 00    	call   DWORD PTR [edx+0xbc]
1007bab9:	85 c0                	test   eax,eax
1007babb:	74 30                	je     0x1007baed
1007babd:	8d 85 78 ff ff ff    	lea    eax,[ebp-0x88]
1007bac3:	50                   	push   eax
1007bac4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007bac7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007bacd:	8d 45 e8             	lea    eax,[ebp-0x18]
1007bad0:	6a 03                	push   0x3
1007bad2:	50                   	push   eax
1007bad3:	8d 45 f4             	lea    eax,[ebp-0xc]
1007bad6:	50                   	push   eax
1007bad7:	e8 84 ed 09 00       	call   0x1011a860
1007badc:	8b 45 a8             	mov    eax,DWORD PTR [ebp-0x58]
1007badf:	83 c4 14             	add    esp,0x14
1007bae2:	8b 4d e0             	mov    ecx,DWORD PTR [ebp-0x20]
1007bae5:	85 c0                	test   eax,eax
1007bae7:	0f 45 c8             	cmovne ecx,eax
1007baea:	89 4d e0             	mov    DWORD PTR [ebp-0x20],ecx
1007baed:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007baf2:	47                   	inc    edi
1007baf3:	3b b8 90 00 00 00    	cmp    edi,DWORD PTR [eax+0x90]
1007baf9:	7e a5                	jle    0x1007baa0
1007bafb:	8b 75 e0             	mov    esi,DWORD PTR [ebp-0x20]
1007bafe:	85 f6                	test   esi,esi
1007bb00:	0f 84 ff 02 00 00    	je     0x1007be05
1007bb06:	8b 76 7c             	mov    esi,DWORD PTR [esi+0x7c]
1007bb09:	8b ce                	mov    ecx,esi
1007bb0b:	8b 06                	mov    eax,DWORD PTR [esi]
1007bb0d:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1007bb13:	85 c0                	test   eax,eax
1007bb15:	74 66                	je     0x1007bb7d
1007bb17:	ff 76 04             	push   DWORD PTR [esi+0x4]
1007bb1a:	e8 c1 6a f9 ff       	call   0x100125e0
1007bb1f:	8b d0                	mov    edx,eax
1007bb21:	83 c4 04             	add    esp,0x4
1007bb24:	85 d2                	test   edx,edx
1007bb26:	74 55                	je     0x1007bb7d
1007bb28:	8b 4a 04             	mov    ecx,DWORD PTR [edx+0x4]
1007bb2b:	83 8a b4 05 00 00 06 	or     DWORD PTR [edx+0x5b4],0x6
1007bb32:	c6 82 a8 03 00 00 01 	mov    BYTE PTR [edx+0x3a8],0x1
1007bb39:	6a 01                	push   0x1
1007bb3b:	c7 81 64 01 00 00 00 	mov    DWORD PTR [ecx+0x164],0x0
1007bb42:	00 00 00 
1007bb45:	8b ca                	mov    ecx,edx
1007bb47:	8b 02                	mov    eax,DWORD PTR [edx]
1007bb49:	ff 72 04             	push   DWORD PTR [edx+0x4]
1007bb4c:	ff 50 6c             	call   DWORD PTR [eax+0x6c]
1007bb4f:	6a 05                	push   0x5
1007bb51:	6a fb                	push   0xfffffffb
1007bb53:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1007bb59:	83 c4 08             	add    esp,0x8
1007bb5c:	83 c0 64             	add    eax,0x64
1007bb5f:	50                   	push   eax
1007bb60:	6a 00                	push   0x0
1007bb62:	83 ec 08             	sub    esp,0x8
1007bb65:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1007bb6c:	3f 
1007bb6d:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007bb74:	68 b8 c1 1b 10       	push   0x101bc1b8
1007bb79:	6a 01                	push   0x1
1007bb7b:	eb 3c                	jmp    0x1007bbb9
1007bb7d:	6a 05                	push   0x5
1007bb7f:	6a fb                	push   0xfffffffb
1007bb81:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1007bb87:	83 c4 08             	add    esp,0x8
1007bb8a:	83 c0 64             	add    eax,0x64
1007bb8d:	50                   	push   eax
1007bb8e:	6a 00                	push   0x0
1007bb90:	83 ec 08             	sub    esp,0x8
1007bb93:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1007bb9a:	3f 
1007bb9b:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007bba2:	6a 00                	push   0x0
1007bba4:	6a 00                	push   0x0
1007bba6:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1007bbac:	83 c4 08             	add    esp,0x8
1007bbaf:	8b 04 85 04 2f 21 10 	mov    eax,DWORD PTR [eax*4+0x10212f04]
1007bbb6:	50                   	push   eax
1007bbb7:	6a 00                	push   0x0
1007bbb9:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1007bbbc:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007bbc2:	e8 29 0e 08 00       	call   0x100fc9f0
1007bbc7:	83 c4 1c             	add    esp,0x1c
1007bbca:	5f                   	pop    edi
1007bbcb:	5e                   	pop    esi
1007bbcc:	5b                   	pop    ebx
1007bbcd:	8b e5                	mov    esp,ebp
1007bbcf:	5d                   	pop    ebp
1007bbd0:	c2 04 00             	ret    0x4
1007bbd3:	f3 0f 2c 05 c0 67 22 	cvttss2si eax,DWORD PTR ds:0x102267c0
1007bbda:	10 
1007bbdb:	6a 00                	push   0x0
1007bbdd:	6a 01                	push   0x1
1007bbdf:	68 80 00 00 00       	push   0x80
1007bbe4:	50                   	push   eax
1007bbe5:	51                   	push   ecx
1007bbe6:	8b cb                	mov    ecx,ebx
1007bbe8:	c7 04 24 00 00 b4 42 	mov    DWORD PTR [esp],0x42b40000
1007bbef:	e8 5c bd 00 00       	call   0x10087950
1007bbf4:	8b f0                	mov    esi,eax
1007bbf6:	85 f6                	test   esi,esi
1007bbf8:	0f 84 a5 01 00 00    	je     0x1007bda3
1007bbfe:	8b 16                	mov    edx,DWORD PTR [esi]
1007bc00:	8b ce                	mov    ecx,esi
1007bc02:	ff 92 d0 00 00 00    	call   DWORD PTR [edx+0xd0]
1007bc08:	85 c0                	test   eax,eax
1007bc0a:	0f 84 f7 00 00 00    	je     0x1007bd07
1007bc10:	ff 76 04             	push   DWORD PTR [esi+0x4]
1007bc13:	e8 c8 69 f9 ff       	call   0x100125e0
1007bc18:	8b f8                	mov    edi,eax
1007bc1a:	83 c4 04             	add    esp,0x4
1007bc1d:	85 ff                	test   edi,edi
1007bc1f:	0f 84 e2 00 00 00    	je     0x1007bd07
1007bc25:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1007bc28:	83 c1 50             	add    ecx,0x50
1007bc2b:	51                   	push   ecx
1007bc2c:	e8 ef d6 09 00       	call   0x10119320
1007bc31:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1007bc34:	f3 0f 10 25 2c 97 1a 	movss  xmm4,DWORD PTR ds:0x101a972c
1007bc3b:	10 
1007bc3c:	f3 0f 10 15 28 1f 1a 	movss  xmm2,DWORD PTR ds:0x101a1f28
1007bc43:	10 
1007bc44:	c7 04 24 00 00 a0 41 	mov    DWORD PTR [esp],0x41a00000
1007bc4b:	83 ec 08             	sub    esp,0x8
1007bc4e:	c7 40 68 00 00 a0 40 	mov    DWORD PTR [eax+0x68],0x40a00000
1007bc55:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1007bc58:	c7 44 24 04 00 00 a0 	mov    DWORD PTR [esp+0x4],0x41a00000
1007bc5f:	41 
1007bc60:	c7 04 24 00 00 20 c1 	mov    DWORD PTR [esp],0xc1200000
1007bc67:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1007bc6c:	f3 0f 58 05 80 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1380
1007bc73:	10 
1007bc74:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
1007bc79:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007bc7e:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1007bc81:	f3 0f 10 68 28       	movss  xmm5,DWORD PTR [eax+0x28]
1007bc86:	f3 0f 10 40 34       	movss  xmm0,DWORD PTR [eax+0x34]
1007bc8b:	f3 0f 10 58 2c       	movss  xmm3,DWORD PTR [eax+0x2c]
1007bc90:	f3 0f 10 48 30       	movss  xmm1,DWORD PTR [eax+0x30]
1007bc95:	f3 0f 59 ec          	mulss  xmm5,xmm4
1007bc99:	f3 0f 59 c2          	mulss  xmm0,xmm2
1007bc9d:	f3 0f 58 69 20       	addss  xmm5,DWORD PTR [ecx+0x20]
1007bca2:	f3 0f 59 dc          	mulss  xmm3,xmm4
1007bca6:	f3 0f 59 cc          	mulss  xmm1,xmm4
1007bcaa:	f3 0f 58 59 24       	addss  xmm3,DWORD PTR [ecx+0x24]
1007bcaf:	f3 0f 58 e8          	addss  xmm5,xmm0
1007bcb3:	f3 0f 10 40 38       	movss  xmm0,DWORD PTR [eax+0x38]
1007bcb8:	f3 0f 58 49 28       	addss  xmm1,DWORD PTR [ecx+0x28]
1007bcbd:	f3 0f 59 c2          	mulss  xmm0,xmm2
1007bcc1:	f3 0f 58 d8          	addss  xmm3,xmm0
1007bcc5:	f3 0f 10 40 3c       	movss  xmm0,DWORD PTR [eax+0x3c]
1007bcca:	f3 0f 59 c2          	mulss  xmm0,xmm2
1007bcce:	f3 0f 58 c8          	addss  xmm1,xmm0
1007bcd2:	0f 14 eb             	unpcklps xmm5,xmm3
1007bcd5:	66 0f d6 69 20       	movq   QWORD PTR [ecx+0x20],xmm5
1007bcda:	f3 0f 11 4d fc       	movss  DWORD PTR [ebp-0x4],xmm1
1007bcdf:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1007bce2:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1007bce5:	8b cf                	mov    ecx,edi
1007bce7:	c6 87 0c 05 00 00 01 	mov    BYTE PTR [edi+0x50c],0x1
1007bcee:	e8 bd d4 07 00       	call   0x100f91b0
1007bcf3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007bcf8:	8b 00                	mov    eax,DWORD PTR [eax]
1007bcfa:	89 87 f4 04 00 00    	mov    DWORD PTR [edi+0x4f4],eax
1007bd00:	c6 87 00 05 00 00 00 	mov    BYTE PTR [edi+0x500],0x0
1007bd07:	8b 06                	mov    eax,DWORD PTR [esi]
1007bd09:	8b ce                	mov    ecx,esi
1007bd0b:	ff 50 50             	call   DWORD PTR [eax+0x50]
1007bd0e:	85 c0                	test   eax,eax
1007bd10:	74 44                	je     0x1007bd56
1007bd12:	8b 06                	mov    eax,DWORD PTR [esi]
1007bd14:	8b ce                	mov    ecx,esi
1007bd16:	ff 50 50             	call   DWORD PTR [eax+0x50]
1007bd19:	83 f8 01             	cmp    eax,0x1
1007bd1c:	74 38                	je     0x1007bd56
1007bd1e:	6a 05                	push   0x5
1007bd20:	6a fb                	push   0xfffffffb
1007bd22:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1007bd28:	83 c4 08             	add    esp,0x8
1007bd2b:	83 c0 64             	add    eax,0x64
1007bd2e:	50                   	push   eax
1007bd2f:	6a 00                	push   0x0
1007bd31:	83 ec 08             	sub    esp,0x8
1007bd34:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1007bd3b:	3f 
1007bd3c:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007bd43:	6a 00                	push   0x0
1007bd45:	6a 00                	push   0x0
1007bd47:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1007bd4d:	8b 04 85 00 2f 21 10 	mov    eax,DWORD PTR [eax*4+0x10212f00]
1007bd54:	eb 36                	jmp    0x1007bd8c
1007bd56:	6a 05                	push   0x5
1007bd58:	6a fb                	push   0xfffffffb
1007bd5a:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1007bd60:	83 c4 08             	add    esp,0x8
1007bd63:	83 c0 64             	add    eax,0x64
1007bd66:	50                   	push   eax
1007bd67:	6a 00                	push   0x0
1007bd69:	83 ec 08             	sub    esp,0x8
1007bd6c:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1007bd73:	3f 
1007bd74:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007bd7b:	6a 00                	push   0x0
1007bd7d:	6a 00                	push   0x0
1007bd7f:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1007bd85:	8b 04 85 04 2f 21 10 	mov    eax,DWORD PTR [eax*4+0x10212f04]
1007bd8c:	83 c4 08             	add    esp,0x8
1007bd8f:	50                   	push   eax
1007bd90:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1007bd93:	6a 00                	push   0x0
1007bd95:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007bd9b:	e8 50 0c 08 00       	call   0x100fc9f0
1007bda0:	83 c4 1c             	add    esp,0x1c
1007bda3:	6a 05                	push   0x5
1007bda5:	6a fb                	push   0xfffffffb
1007bda7:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1007bdad:	83 c4 08             	add    esp,0x8
1007bdb0:	83 c0 64             	add    eax,0x64
1007bdb3:	50                   	push   eax
1007bdb4:	6a 00                	push   0x0
1007bdb6:	83 ec 08             	sub    esp,0x8
1007bdb9:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1007bdc0:	3f 
1007bdc1:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007bdc8:	6a 00                	push   0x0
1007bdca:	6a 00                	push   0x0
1007bdcc:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1007bdd2:	83 c4 08             	add    esp,0x8
1007bdd5:	8b 04 85 08 2f 21 10 	mov    eax,DWORD PTR [eax*4+0x10212f08]
1007bddc:	50                   	push   eax
1007bddd:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1007bde0:	6a 01                	push   0x1
1007bde2:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007bde8:	e8 03 0c 08 00       	call   0x100fc9f0
1007bded:	6a 01                	push   0x1
1007bdef:	6a 00                	push   0x0
1007bdf1:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1007bdf7:	83 c4 24             	add    esp,0x24
1007bdfa:	85 c0                	test   eax,eax
1007bdfc:	74 07                	je     0x1007be05
1007bdfe:	8b cb                	mov    ecx,ebx
1007be00:	e8 6b fa ff ff       	call   0x1007b870
1007be05:	5f                   	pop    edi
1007be06:	5e                   	pop    esi
1007be07:	5b                   	pop    ebx
1007be08:	8b e5                	mov    esp,ebp
1007be0a:	5d                   	pop    ebp
1007be0b:	c2 04 00             	ret    0x4
