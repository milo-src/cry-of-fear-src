
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1004ea60 <.text+0x4da60>:
1004ea60:	55                   	push   ebp
1004ea61:	8b ec                	mov    ebp,esp
1004ea63:	6a ff                	push   0xffffffff
1004ea65:	68 fe 47 13 10       	push   0x101347fe
1004ea6a:	64 a1 00 00 00 00    	mov    eax,fs:0x0
1004ea70:	50                   	push   eax
1004ea71:	81 ec 98 00 00 00    	sub    esp,0x98
1004ea77:	a1 00 06 19 10       	mov    eax,ds:0x10190600
1004ea7c:	33 c5                	xor    eax,ebp
1004ea7e:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
1004ea81:	53                   	push   ebx
1004ea82:	56                   	push   esi
1004ea83:	57                   	push   edi
1004ea84:	50                   	push   eax
1004ea85:	8d 45 f4             	lea    eax,[ebp-0xc]
1004ea88:	64 a3 00 00 00 00    	mov    fs:0x0,eax
1004ea8e:	f3 0f 10 05 34 ef 13 	movss  xmm0,DWORD PTR ds:0x1013ef34
1004ea95:	10 
1004ea96:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
1004ea99:	8b 7d 0c             	mov    edi,DWORD PTR [ebp+0xc]
1004ea9c:	89 85 5c ff ff ff    	mov    DWORD PTR [ebp-0xa4],eax
1004eaa2:	8b 45 14             	mov    eax,DWORD PTR [ebp+0x14]
1004eaa5:	f3 0f 11 85 6c ff ff 	movss  DWORD PTR [ebp-0x94],xmm0
1004eaac:	ff 
1004eaad:	f3 0f 10 05 44 ef 13 	movss  xmm0,DWORD PTR ds:0x1013ef44
1004eab4:	10 
1004eab5:	89 85 68 ff ff ff    	mov    DWORD PTR [ebp-0x98],eax
1004eabb:	8b 45 18             	mov    eax,DWORD PTR [ebp+0x18]
1004eabe:	f3 0f 11 85 60 ff ff 	movss  DWORD PTR [ebp-0xa0],xmm0
1004eac5:	ff 
1004eac6:	f3 0f 10 05 28 ef 13 	movss  xmm0,DWORD PTR ds:0x1013ef28
1004eacd:	10 
1004eace:	f3 0f 11 85 64 ff ff 	movss  DWORD PTR [ebp-0x9c],xmm0
1004ead5:	ff 
1004ead6:	83 e8 0d             	sub    eax,0xd
1004ead9:	74 2f                	je     0x1004eb0a
1004eadb:	83 e8 01             	sub    eax,0x1
1004eade:	75 5a                	jne    0x1004eb3a
1004eae0:	f3 0f 10 05 3c ef 13 	movss  xmm0,DWORD PTR ds:0x1013ef3c
1004eae7:	10 
1004eae8:	f3 0f 11 85 6c ff ff 	movss  DWORD PTR [ebp-0x94],xmm0
1004eaef:	ff 
1004eaf0:	f3 0f 10 05 48 ef 13 	movss  xmm0,DWORD PTR ds:0x1013ef48
1004eaf7:	10 
1004eaf8:	f3 0f 11 85 60 ff ff 	movss  DWORD PTR [ebp-0xa0],xmm0
1004eaff:	ff 
1004eb00:	f3 0f 10 05 f0 68 14 	movss  xmm0,DWORD PTR ds:0x101468f0
1004eb07:	10 
1004eb08:	eb 28                	jmp    0x1004eb32
1004eb0a:	f3 0f 10 05 0c a3 14 	movss  xmm0,DWORD PTR ds:0x1014a30c
1004eb11:	10 
1004eb12:	f3 0f 11 85 6c ff ff 	movss  DWORD PTR [ebp-0x94],xmm0
1004eb19:	ff 
1004eb1a:	f3 0f 10 05 50 ef 13 	movss  xmm0,DWORD PTR ds:0x1013ef50
1004eb21:	10 
1004eb22:	f3 0f 11 85 60 ff ff 	movss  DWORD PTR [ebp-0xa0],xmm0
1004eb29:	ff 
1004eb2a:	f3 0f 10 05 08 a3 14 	movss  xmm0,DWORD PTR ds:0x1014a308
1004eb31:	10 
1004eb32:	f3 0f 11 85 64 ff ff 	movss  DWORD PTR [ebp-0x9c],xmm0
1004eb39:	ff 
1004eb3a:	a1 58 27 1b 10       	mov    eax,ds:0x101b2758
1004eb3f:	57                   	push   edi
1004eb40:	8b 40 20             	mov    eax,DWORD PTR [eax+0x20]
1004eb43:	ff d0                	call   eax
1004eb45:	8b f0                	mov    esi,eax
1004eb47:	83 c4 04             	add    esp,0x4
1004eb4a:	32 db                	xor    bl,bl
1004eb4c:	83 fe 01             	cmp    esi,0x1
1004eb4f:	7c 15                	jl     0x1004eb66
1004eb51:	ff 15 98 26 1b 10    	call   DWORD PTR ds:0x101b2698
1004eb57:	3b f0                	cmp    esi,eax
1004eb59:	0f 8f 95 00 00 00    	jg     0x1004ebf4
1004eb5f:	b3 46                	mov    bl,0x46
1004eb61:	e9 8e 00 00 00       	jmp    0x1004ebf4
1004eb66:	85 f6                	test   esi,esi
1004eb68:	0f 85 86 00 00 00    	jne    0x1004ebf4
1004eb6e:	ff b5 68 ff ff ff    	push   DWORD PTR [ebp-0x98]
1004eb74:	a1 58 27 1b 10       	mov    eax,ds:0x101b2758
1004eb79:	ff b5 5c ff ff ff    	push   DWORD PTR [ebp-0xa4]
1004eb7f:	ff 77 30             	push   DWORD PTR [edi+0x30]
1004eb82:	8b 40 4c             	mov    eax,DWORD PTR [eax+0x4c]
1004eb85:	ff d0                	call   eax
1004eb87:	8b c8                	mov    ecx,eax
1004eb89:	83 c4 0c             	add    esp,0xc
1004eb8c:	85 c9                	test   ecx,ecx
1004eb8e:	74 64                	je     0x1004ebf4
1004eb90:	8d 55 b0             	lea    edx,[ebp-0x50]
1004eb93:	2b d1                	sub    edx,ecx
1004eb95:	8a 01                	mov    al,BYTE PTR [ecx]
1004eb97:	8d 49 01             	lea    ecx,[ecx+0x1]
1004eb9a:	88 44 0a ff          	mov    BYTE PTR [edx+ecx*1-0x1],al
1004eb9e:	84 c0                	test   al,al
1004eba0:	75 f3                	jne    0x1004eb95
1004eba2:	8a 45 b0             	mov    al,BYTE PTR [ebp-0x50]
1004eba5:	8d 4d b0             	lea    ecx,[ebp-0x50]
1004eba8:	3c 2d                	cmp    al,0x2d
1004ebaa:	74 04                	je     0x1004ebb0
1004ebac:	3c 2b                	cmp    al,0x2b
1004ebae:	75 06                	jne    0x1004ebb6
1004ebb0:	8a 45 b2             	mov    al,BYTE PTR [ebp-0x4e]
1004ebb3:	8d 4d b2             	lea    ecx,[ebp-0x4e]
1004ebb6:	3c 7b                	cmp    al,0x7b
1004ebb8:	74 0c                	je     0x1004ebc6
1004ebba:	3c 21                	cmp    al,0x21
1004ebbc:	74 08                	je     0x1004ebc6
1004ebbe:	3c 7e                	cmp    al,0x7e
1004ebc0:	74 04                	je     0x1004ebc6
1004ebc2:	3c 20                	cmp    al,0x20
1004ebc4:	75 01                	jne    0x1004ebc7
1004ebc6:	41                   	inc    ecx
1004ebc7:	8d 95 70 ff ff ff    	lea    edx,[ebp-0x90]
1004ebcd:	2b d1                	sub    edx,ecx
1004ebcf:	90                   	nop
1004ebd0:	8a 01                	mov    al,BYTE PTR [ecx]
1004ebd2:	8d 49 01             	lea    ecx,[ecx+0x1]
1004ebd5:	88 44 0a ff          	mov    BYTE PTR [edx+ecx*1-0x1],al
1004ebd9:	84 c0                	test   al,al
1004ebdb:	75 f3                	jne    0x1004ebd0
1004ebdd:	8d 85 70 ff ff ff    	lea    eax,[ebp-0x90]
1004ebe3:	88 9d 7c ff ff ff    	mov    BYTE PTR [ebp-0x84],bl
1004ebe9:	50                   	push   eax
1004ebea:	e8 51 37 fc ff       	call   0x10012340
1004ebef:	83 c4 04             	add    esp,0x4
1004ebf2:	8a d8                	mov    bl,al
1004ebf4:	8b 0d 58 27 1b 10    	mov    ecx,DWORD PTR ds:0x101b2758
1004ebfa:	ff 77 30             	push   DWORD PTR [edi+0x30]
1004ebfd:	8b 49 24             	mov    ecx,DWORD PTR [ecx+0x24]
1004ec00:	ff d1                	call   ecx
1004ec02:	0f be cb             	movsx  ecx,bl
1004ec05:	83 c4 04             	add    esp,0x4
1004ec08:	83 c1 bc             	add    ecx,0xffffffbc
1004ec0b:	83 f9 13             	cmp    ecx,0x13
1004ec0e:	0f 87 b7 02 00 00    	ja     0x1004eecb
1004ec14:	0f b6 89 30 f0 04 10 	movzx  ecx,BYTE PTR [ecx+0x1004f030]
1004ec1b:	ff 24 8d 08 f0 04 10 	jmp    DWORD PTR [ecx*4+0x1004f008]
1004ec22:	c7 85 68 ff ff ff 9a 	mov    DWORD PTR [ebp-0x98],0x3e99999a
1004ec29:	99 99 3e 
1004ec2c:	85 c0                	test   eax,eax
1004ec2e:	0f 84 b2 03 00 00    	je     0x1004efe6
1004ec34:	83 78 60 04          	cmp    DWORD PTR [eax+0x60],0x4
1004ec38:	0f 85 a8 03 00 00    	jne    0x1004efe6
1004ec3e:	68 ac 00 00 00       	push   0xac
1004ec43:	e8 83 58 06 00       	call   0x100b44cb
1004ec48:	8b d0                	mov    edx,eax
1004ec4a:	83 c4 04             	add    esp,0x4
1004ec4d:	89 95 5c ff ff ff    	mov    DWORD PTR [ebp-0xa4],edx
1004ec53:	c7 45 fc 01 00 00 00 	mov    DWORD PTR [ebp-0x4],0x1
1004ec5a:	85 d2                	test   edx,edx
1004ec5c:	0f 84 70 03 00 00    	je     0x1004efd2
1004ec62:	f3 0f 10 85 64 ff ff 	movss  xmm0,DWORD PTR [ebp-0x9c]
1004ec69:	ff 
1004ec6a:	83 ec 34             	sub    esp,0x34
1004ec6d:	8b 47 20             	mov    eax,DWORD PTR [edi+0x20]
1004ec70:	8b cc                	mov    ecx,esp
1004ec72:	c7 44 24 30 00 00 80 	mov    DWORD PTR [esp+0x30],0x3f800000
1004ec79:	3f 
1004ec7a:	c7 44 24 2c 00 00 80 	mov    DWORD PTR [esp+0x2c],0x3f800000
1004ec81:	3f 
1004ec82:	c7 44 24 28 00 00 80 	mov    DWORD PTR [esp+0x28],0x3f800000
1004ec89:	3f 
1004ec8a:	f3 0f 11 44 24 24    	movss  DWORD PTR [esp+0x24],xmm0
1004ec90:	f3 0f 10 85 60 ff ff 	movss  xmm0,DWORD PTR [ebp-0xa0]
1004ec97:	ff 
1004ec98:	89 01                	mov    DWORD PTR [ecx],eax
1004ec9a:	8b 47 24             	mov    eax,DWORD PTR [edi+0x24]
1004ec9d:	c7 44 24 20 00 00 a0 	mov    DWORD PTR [esp+0x20],0x41a00000
1004eca4:	41 
1004eca5:	c7 44 24 1c 00 00 20 	mov    DWORD PTR [esp+0x1c],0x41200000
1004ecac:	41 
1004ecad:	f3 0f 11 44 24 18    	movss  DWORD PTR [esp+0x18],xmm0
1004ecb3:	f3 0f 10 85 6c ff ff 	movss  xmm0,DWORD PTR [ebp-0x94]
1004ecba:	ff 
1004ecbb:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
1004ecbe:	8b 47 28             	mov    eax,DWORD PTR [edi+0x28]
1004ecc1:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1004ecc4:	8b 47 14             	mov    eax,DWORD PTR [edi+0x14]
1004ecc7:	f3 0f 11 44 24 14    	movss  DWORD PTR [esp+0x14],xmm0
1004eccd:	c7 44 24 10 cd cc cc 	mov    DWORD PTR [esp+0x10],0x3dcccccd
1004ecd4:	3d 
1004ecd5:	c7 44 24 0c cd cc 4c 	mov    DWORD PTR [esp+0xc],0x3f4ccccd
1004ecdc:	3f 
1004ecdd:	83 ec 0c             	sub    esp,0xc
1004ece0:	8b cc                	mov    ecx,esp
1004ece2:	89 01                	mov    DWORD PTR [ecx],eax
1004ece4:	8b 47 18             	mov    eax,DWORD PTR [edi+0x18]
1004ece7:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
1004ecea:	8b 47 1c             	mov    eax,DWORD PTR [edi+0x1c]
1004eced:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1004ecf0:	8b ca                	mov    ecx,edx
1004ecf2:	e8 29 51 04 00       	call   0x10093e20
1004ecf7:	e9 d8 02 00 00       	jmp    0x1004efd4
1004ecfc:	c7 85 68 ff ff ff cd 	mov    DWORD PTR [ebp-0x98],0x3dcccccd
1004ed03:	cc cc 3d 
1004ed06:	e9 db 02 00 00       	jmp    0x1004efe6
1004ed0b:	c7 85 68 ff ff ff 9a 	mov    DWORD PTR [ebp-0x98],0x3e99999a
1004ed12:	99 99 3e 
1004ed15:	85 c0                	test   eax,eax
1004ed17:	0f 84 c9 02 00 00    	je     0x1004efe6
1004ed1d:	83 78 60 04          	cmp    DWORD PTR [eax+0x60],0x4
1004ed21:	0f 85 bf 02 00 00    	jne    0x1004efe6
1004ed27:	68 ac 00 00 00       	push   0xac
1004ed2c:	e8 9a 57 06 00       	call   0x100b44cb
1004ed31:	8b d0                	mov    edx,eax
1004ed33:	83 c4 04             	add    esp,0x4
1004ed36:	89 95 5c ff ff ff    	mov    DWORD PTR [ebp-0xa4],edx
1004ed3c:	c7 45 fc 02 00 00 00 	mov    DWORD PTR [ebp-0x4],0x2
1004ed43:	e9 12 ff ff ff       	jmp    0x1004ec5a
1004ed48:	c7 85 68 ff ff ff 00 	mov    DWORD PTR [ebp-0x98],0x3f000000
1004ed4f:	00 00 3f 
1004ed52:	e9 8f 02 00 00       	jmp    0x1004efe6
1004ed57:	c7 85 68 ff ff ff cd 	mov    DWORD PTR [ebp-0x98],0x3e4ccccd
1004ed5e:	cc 4c 3e 
1004ed61:	85 c0                	test   eax,eax
1004ed63:	0f 84 7d 02 00 00    	je     0x1004efe6
1004ed69:	83 78 60 04          	cmp    DWORD PTR [eax+0x60],0x4
1004ed6d:	0f 85 73 02 00 00    	jne    0x1004efe6
1004ed73:	8b 35 54 27 1b 10    	mov    esi,DWORD PTR ds:0x101b2754
1004ed79:	8d 5f 20             	lea    ebx,[edi+0x20]
1004ed7c:	6a 32                	push   0x32
1004ed7e:	6a ce                	push   0xffffffce
1004ed80:	51                   	push   ecx
1004ed81:	c7 04 24 00 00 48 43 	mov    DWORD PTR [esp],0x43480000
1004ed88:	83 c7 14             	add    edi,0x14
1004ed8b:	6a 02                	push   0x2
1004ed8d:	6a 01                	push   0x1
1004ed8f:	ff 15 18 27 1b 10    	call   DWORD PTR ds:0x101b2718
1004ed95:	83 c4 08             	add    esp,0x8
1004ed98:	50                   	push   eax
1004ed99:	8b 86 a8 00 00 00    	mov    eax,DWORD PTR [esi+0xa8]
1004ed9f:	6a 05                	push   0x5
1004eda1:	53                   	push   ebx
1004eda2:	57                   	push   edi
1004eda3:	ff d0                	call   eax
1004eda5:	68 ac 00 00 00       	push   0xac
1004edaa:	e8 1c 57 06 00       	call   0x100b44cb
1004edaf:	8b d0                	mov    edx,eax
1004edb1:	83 c4 20             	add    esp,0x20
1004edb4:	89 95 5c ff ff ff    	mov    DWORD PTR [ebp-0xa4],edx
1004edba:	c7 45 fc 03 00 00 00 	mov    DWORD PTR [ebp-0x4],0x3
1004edc1:	e9 6f 01 00 00       	jmp    0x1004ef35
1004edc6:	c7 85 68 ff ff ff 00 	mov    DWORD PTR [ebp-0x98],0x0
1004edcd:	00 00 00 
1004edd0:	e9 11 02 00 00       	jmp    0x1004efe6
1004edd5:	c7 85 68 ff ff ff cd 	mov    DWORD PTR [ebp-0x98],0x3e4ccccd
1004eddc:	cc 4c 3e 
1004eddf:	85 c0                	test   eax,eax
1004ede1:	0f 84 ff 01 00 00    	je     0x1004efe6
1004ede7:	83 78 60 04          	cmp    DWORD PTR [eax+0x60],0x4
1004edeb:	0f 85 f5 01 00 00    	jne    0x1004efe6
1004edf1:	68 ac 00 00 00       	push   0xac
1004edf6:	e8 d0 56 06 00       	call   0x100b44cb
1004edfb:	8b d0                	mov    edx,eax
1004edfd:	83 c4 04             	add    esp,0x4
1004ee00:	89 95 5c ff ff ff    	mov    DWORD PTR [ebp-0xa4],edx
1004ee06:	c7 45 fc 04 00 00 00 	mov    DWORD PTR [ebp-0x4],0x4
1004ee0d:	85 d2                	test   edx,edx
1004ee0f:	0f 84 bd 01 00 00    	je     0x1004efd2
1004ee15:	f3 0f 10 85 64 ff ff 	movss  xmm0,DWORD PTR [ebp-0x9c]
1004ee1c:	ff 
1004ee1d:	83 ec 34             	sub    esp,0x34
1004ee20:	8b 47 20             	mov    eax,DWORD PTR [edi+0x20]
1004ee23:	8b cc                	mov    ecx,esp
1004ee25:	c7 44 24 30 29 5c 0f 	mov    DWORD PTR [esp+0x30],0x3e0f5c29
1004ee2c:	3e 
1004ee2d:	c7 44 24 2c 71 3d 8a 	mov    DWORD PTR [esp+0x2c],0x3e8a3d71
1004ee34:	3e 
1004ee35:	c7 44 24 28 cd cc cc 	mov    DWORD PTR [esp+0x28],0x3ecccccd
1004ee3c:	3e 
1004ee3d:	f3 0f 11 44 24 24    	movss  DWORD PTR [esp+0x24],xmm0
1004ee43:	f3 0f 10 85 60 ff ff 	movss  xmm0,DWORD PTR [ebp-0xa0]
1004ee4a:	ff 
1004ee4b:	c7 44 24 20 00 00 a0 	mov    DWORD PTR [esp+0x20],0x41a00000
1004ee52:	41 
1004ee53:	89 01                	mov    DWORD PTR [ecx],eax
1004ee55:	8b 47 24             	mov    eax,DWORD PTR [edi+0x24]
1004ee58:	c7 44 24 1c 00 00 20 	mov    DWORD PTR [esp+0x1c],0x41200000
1004ee5f:	41 
1004ee60:	f3 0f 11 44 24 18    	movss  DWORD PTR [esp+0x18],xmm0
1004ee66:	f3 0f 10 85 6c ff ff 	movss  xmm0,DWORD PTR [ebp-0x94]
1004ee6d:	ff 
1004ee6e:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
1004ee71:	8b 47 28             	mov    eax,DWORD PTR [edi+0x28]
1004ee74:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1004ee77:	8b 47 14             	mov    eax,DWORD PTR [edi+0x14]
1004ee7a:	f3 0f 11 44 24 14    	movss  DWORD PTR [esp+0x14],xmm0
1004ee80:	c7 44 24 10 cd cc 4c 	mov    DWORD PTR [esp+0x10],0x3e4ccccd
1004ee87:	3e 
1004ee88:	c7 44 24 0c cd cc 4c 	mov    DWORD PTR [esp+0xc],0x3f4ccccd
1004ee8f:	3f 
1004ee90:	83 ec 0c             	sub    esp,0xc
1004ee93:	8b cc                	mov    ecx,esp
1004ee95:	89 01                	mov    DWORD PTR [ecx],eax
1004ee97:	8b 47 18             	mov    eax,DWORD PTR [edi+0x18]
1004ee9a:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
1004ee9d:	8b 47 1c             	mov    eax,DWORD PTR [edi+0x1c]
1004eea0:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1004eea3:	8b ca                	mov    ecx,edx
1004eea5:	e8 76 4f 04 00       	call   0x10093e20
1004eeaa:	e9 25 01 00 00       	jmp    0x1004efd4
1004eeaf:	83 7d 18 05          	cmp    DWORD PTR [ebp+0x18],0x5
1004eeb3:	75 07                	jne    0x1004eebc
1004eeb5:	d9 ee                	fldz
1004eeb7:	e9 30 01 00 00       	jmp    0x1004efec
1004eebc:	c7 85 68 ff ff ff cd 	mov    DWORD PTR [ebp-0x98],0x3e4ccccd
1004eec3:	cc 4c 3e 
1004eec6:	e9 1b 01 00 00       	jmp    0x1004efe6
1004eecb:	c7 85 68 ff ff ff 9a 	mov    DWORD PTR [ebp-0x98],0x3f19999a
1004eed2:	99 19 3f 
1004eed5:	85 c0                	test   eax,eax
1004eed7:	0f 84 09 01 00 00    	je     0x1004efe6
1004eedd:	83 78 60 04          	cmp    DWORD PTR [eax+0x60],0x4
1004eee1:	0f 85 ff 00 00 00    	jne    0x1004efe6
1004eee7:	8b 35 54 27 1b 10    	mov    esi,DWORD PTR ds:0x101b2754
1004eeed:	8d 5f 20             	lea    ebx,[edi+0x20]
1004eef0:	6a 32                	push   0x32
1004eef2:	6a ce                	push   0xffffffce
1004eef4:	51                   	push   ecx
1004eef5:	c7 04 24 00 00 48 43 	mov    DWORD PTR [esp],0x43480000
1004eefc:	83 c7 14             	add    edi,0x14
1004eeff:	6a 02                	push   0x2
1004ef01:	6a 01                	push   0x1
1004ef03:	ff 15 18 27 1b 10    	call   DWORD PTR ds:0x101b2718
1004ef09:	83 c4 08             	add    esp,0x8
1004ef0c:	50                   	push   eax
1004ef0d:	8b 86 a8 00 00 00    	mov    eax,DWORD PTR [esi+0xa8]
1004ef13:	6a 05                	push   0x5
1004ef15:	53                   	push   ebx
1004ef16:	57                   	push   edi
1004ef17:	ff d0                	call   eax
1004ef19:	68 ac 00 00 00       	push   0xac
1004ef1e:	e8 a8 55 06 00       	call   0x100b44cb
1004ef23:	8b d0                	mov    edx,eax
1004ef25:	83 c4 20             	add    esp,0x20
1004ef28:	89 95 5c ff ff ff    	mov    DWORD PTR [ebp-0xa4],edx
1004ef2e:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
1004ef35:	85 d2                	test   edx,edx
1004ef37:	0f 84 95 00 00 00    	je     0x1004efd2
1004ef3d:	f3 0f 10 85 64 ff ff 	movss  xmm0,DWORD PTR [ebp-0x9c]
1004ef44:	ff 
1004ef45:	83 ec 34             	sub    esp,0x34
1004ef48:	8b 03                	mov    eax,DWORD PTR [ebx]
1004ef4a:	8b cc                	mov    ecx,esp
1004ef4c:	c7 44 24 30 00 00 80 	mov    DWORD PTR [esp+0x30],0x3f800000
1004ef53:	3f 
1004ef54:	c7 44 24 2c 00 00 80 	mov    DWORD PTR [esp+0x2c],0x3f800000
1004ef5b:	3f 
1004ef5c:	c7 44 24 28 00 00 80 	mov    DWORD PTR [esp+0x28],0x3f800000
1004ef63:	3f 
1004ef64:	f3 0f 11 44 24 24    	movss  DWORD PTR [esp+0x24],xmm0
1004ef6a:	f3 0f 10 85 60 ff ff 	movss  xmm0,DWORD PTR [ebp-0xa0]
1004ef71:	ff 
1004ef72:	89 01                	mov    DWORD PTR [ecx],eax
1004ef74:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1004ef77:	c7 44 24 20 00 00 a0 	mov    DWORD PTR [esp+0x20],0x41a00000
1004ef7e:	41 
1004ef7f:	c7 44 24 1c 00 00 20 	mov    DWORD PTR [esp+0x1c],0x41200000
1004ef86:	41 
1004ef87:	f3 0f 11 44 24 18    	movss  DWORD PTR [esp+0x18],xmm0
1004ef8d:	f3 0f 10 85 6c ff ff 	movss  xmm0,DWORD PTR [ebp-0x94]
1004ef94:	ff 
1004ef95:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
1004ef98:	8b 43 08             	mov    eax,DWORD PTR [ebx+0x8]
1004ef9b:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1004ef9e:	8b 07                	mov    eax,DWORD PTR [edi]
1004efa0:	f3 0f 11 44 24 14    	movss  DWORD PTR [esp+0x14],xmm0
1004efa6:	c7 44 24 10 cd cc cc 	mov    DWORD PTR [esp+0x10],0x3dcccccd
1004efad:	3d 
1004efae:	c7 44 24 0c cd cc 4c 	mov    DWORD PTR [esp+0xc],0x3f4ccccd
1004efb5:	3f 
1004efb6:	83 ec 0c             	sub    esp,0xc
1004efb9:	8b cc                	mov    ecx,esp
1004efbb:	89 01                	mov    DWORD PTR [ecx],eax
1004efbd:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1004efc0:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
1004efc3:	8b 47 08             	mov    eax,DWORD PTR [edi+0x8]
1004efc6:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1004efc9:	8b ca                	mov    ecx,edx
1004efcb:	e8 50 4e 04 00       	call   0x10093e20
1004efd0:	eb 02                	jmp    0x1004efd4
1004efd2:	33 c0                	xor    eax,eax
1004efd4:	50                   	push   eax
1004efd5:	b9 90 6b 55 10       	mov    ecx,0x10556b90
1004efda:	c7 45 fc ff ff ff ff 	mov    DWORD PTR [ebp-0x4],0xffffffff
1004efe1:	e8 1a 50 04 00       	call   0x10094000
1004efe6:	d9 85 68 ff ff ff    	fld    DWORD PTR [ebp-0x98]
1004efec:	8b 4d f4             	mov    ecx,DWORD PTR [ebp-0xc]
1004efef:	64 89 0d 00 00 00 00 	mov    DWORD PTR fs:0x0,ecx
1004eff6:	59                   	pop    ecx
1004eff7:	5f                   	pop    edi
1004eff8:	5e                   	pop    esi
1004eff9:	5b                   	pop    ebx
1004effa:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
1004effd:	33 cd                	xor    ecx,ebp
1004efff:	e8 bc 52 06 00       	call   0x100b42c0
1004f004:	8b e5                	mov    esp,ebp
1004f006:	5d                   	pop    ebp
1004f007:	c3                   	ret
