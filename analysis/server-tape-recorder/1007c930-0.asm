
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007c930 <.text+0x7b930>:
1007c930:	55                   	push   ebp
1007c931:	8b ec                	mov    ebp,esp
1007c933:	81 ec 94 00 00 00    	sub    esp,0x94
1007c939:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
1007c93e:	33 c5                	xor    eax,ebp
1007c940:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1007c943:	56                   	push   esi
1007c944:	57                   	push   edi
1007c945:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1007c948:	8b f1                	mov    esi,ecx
1007c94a:	85 ff                	test   edi,edi
1007c94c:	0f 84 29 02 00 00    	je     0x1007cb7b
1007c952:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007c957:	f3 0f 10 86 04 01 00 	movss  xmm0,DWORD PTR [esi+0x104]
1007c95e:	00 
1007c95f:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
1007c962:	0f 87 13 02 00 00    	ja     0x1007cb7b
1007c968:	8b 07                	mov    eax,DWORD PTR [edi]
1007c96a:	8b cf                	mov    ecx,edi
1007c96c:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1007c972:	85 c0                	test   eax,eax
1007c974:	0f 84 01 02 00 00    	je     0x1007cb7b
1007c97a:	ff 77 04             	push   DWORD PTR [edi+0x4]
1007c97d:	e8 5e 5c f9 ff       	call   0x100125e0
1007c982:	8b f8                	mov    edi,eax
1007c984:	83 c4 04             	add    esp,0x4
1007c987:	80 bf d8 21 00 00 00 	cmp    BYTE PTR [edi+0x21d8],0x0
1007c98e:	75 5c                	jne    0x1007c9ec
1007c990:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007c993:	f6 81 a4 01 00 00 01 	test   BYTE PTR [ecx+0x1a4],0x1
1007c99a:	74 07                	je     0x1007c9a3
1007c99c:	b8 e0 c3 1b 10       	mov    eax,0x101bc3e0
1007c9a1:	eb 1e                	jmp    0x1007c9c1
1007c9a3:	8b 8e 08 01 00 00    	mov    ecx,DWORD PTR [esi+0x108]
1007c9a9:	85 c9                	test   ecx,ecx
1007c9ab:	74 0f                	je     0x1007c9bc
1007c9ad:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007c9b2:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1007c9b8:	03 c1                	add    eax,ecx
1007c9ba:	eb 05                	jmp    0x1007c9c1
1007c9bc:	b8 60 c4 1b 10       	mov    eax,0x101bc460
1007c9c1:	6a 00                	push   0x0
1007c9c3:	6a 05                	push   0x5
1007c9c5:	50                   	push   eax
1007c9c6:	57                   	push   edi
1007c9c7:	e8 44 ce 09 00       	call   0x10119810
1007c9cc:	c6 87 d8 21 00 00 01 	mov    BYTE PTR [edi+0x21d8],0x1
1007c9d3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007c9d8:	83 c4 10             	add    esp,0x10
1007c9db:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007c9df:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1007c9e6:	10 
1007c9e7:	e9 87 01 00 00       	jmp    0x1007cb73
1007c9ec:	68 18 88 1a 10       	push   0x101a8818
1007c9f1:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
1007c9f7:	d9 9d 78 ff ff ff    	fstp   DWORD PTR [ebp-0x88]
1007c9fd:	f3 0f 10 85 78 ff ff 	movss  xmm0,DWORD PTR [ebp-0x88]
1007ca04:	ff 
1007ca05:	83 c4 04             	add    esp,0x4
1007ca08:	0f 2e 05 b8 1e 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1eb8
1007ca0f:	9f                   	lahf
1007ca10:	f6 c4 44             	test   ah,0x44
1007ca13:	0f 8a 8e 00 00 00    	jp     0x1007caa7
1007ca19:	83 bf f4 1e 00 00 00 	cmp    DWORD PTR [edi+0x1ef4],0x0
1007ca20:	74 6e                	je     0x1007ca90
1007ca22:	6a 00                	push   0x0
1007ca24:	68 a8 c4 1b 10       	push   0x101bc4a8
1007ca29:	8b cf                	mov    ecx,edi
1007ca2b:	e8 10 58 06 00       	call   0x100e2240
1007ca30:	85 c0                	test   eax,eax
1007ca32:	74 5c                	je     0x1007ca90
1007ca34:	80 be 0c 01 00 00 00 	cmp    BYTE PTR [esi+0x10c],0x0
1007ca3b:	75 6a                	jne    0x1007caa7
1007ca3d:	8b 87 f4 1e 00 00    	mov    eax,DWORD PTR [edi+0x1ef4]
1007ca43:	83 f8 01             	cmp    eax,0x1
1007ca46:	75 16                	jne    0x1007ca5e
1007ca48:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1007ca4e:	68 ec c4 1b 10       	push   0x101bc4ec
1007ca53:	50                   	push   eax
1007ca54:	e8 07 27 fa ff       	call   0x1001f160
1007ca59:	83 c4 08             	add    esp,0x8
1007ca5c:	eb 15                	jmp    0x1007ca73
1007ca5e:	50                   	push   eax
1007ca5f:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1007ca65:	68 24 c5 1b 10       	push   0x101bc524
1007ca6a:	50                   	push   eax
1007ca6b:	e8 f0 26 fa ff       	call   0x1001f160
1007ca70:	83 c4 0c             	add    esp,0xc
1007ca73:	6a 00                	push   0x0
1007ca75:	6a 02                	push   0x2
1007ca77:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1007ca7d:	c6 86 0c 01 00 00 01 	mov    BYTE PTR [esi+0x10c],0x1
1007ca84:	50                   	push   eax
1007ca85:	57                   	push   edi
1007ca86:	e8 85 cd 09 00       	call   0x10119810
1007ca8b:	e9 43 ff ff ff       	jmp    0x1007c9d3
1007ca90:	6a 00                	push   0x0
1007ca92:	6a 02                	push   0x2
1007ca94:	68 c8 c4 1b 10       	push   0x101bc4c8
1007ca99:	57                   	push   edi
1007ca9a:	e8 71 cd 09 00       	call   0x10119810
1007ca9f:	83 c4 10             	add    esp,0x10
1007caa2:	e9 bb 00 00 00       	jmp    0x1007cb62
1007caa7:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1007caaa:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007caad:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1007cab3:	83 b8 d8 01 00 00 00 	cmp    DWORD PTR [eax+0x1d8],0x0
1007caba:	6a 00                	push   0x0
1007cabc:	ff 35 d4 65 22 10    	push   DWORD PTR ds:0x102265d4
1007cac2:	6a 01                	push   0x1
1007cac4:	74 25                	je     0x1007caeb
1007cac6:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1007cacc:	6a 00                	push   0x0
1007cace:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1007cad4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007cad9:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007cadc:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1007cae2:	03 81 d8 01 00 00    	add    eax,DWORD PTR [ecx+0x1d8]
1007cae8:	50                   	push   eax
1007cae9:	eb 13                	jmp    0x1007cafe
1007caeb:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1007caf1:	6a 00                	push   0x0
1007caf3:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1007caf9:	68 58 c5 1b 10       	push   0x101bc558
1007cafe:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1007cb04:	83 c4 18             	add    esp,0x18
1007cb07:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1007cb0d:	6a 05                	push   0x5
1007cb0f:	68 ff 00 00 00       	push   0xff
1007cb14:	83 ec 08             	sub    esp,0x8
1007cb17:	c7 85 6c ff ff ff 00 	mov    DWORD PTR [ebp-0x94],0x0
1007cb1e:	00 00 00 
1007cb21:	8d 85 6c ff ff ff    	lea    eax,[ebp-0x94]
1007cb27:	c7 85 70 ff ff ff 00 	mov    DWORD PTR [ebp-0x90],0x0
1007cb2e:	00 00 00 
1007cb31:	c7 85 74 ff ff ff 00 	mov    DWORD PTR [ebp-0x8c],0x0
1007cb38:	00 00 00 
1007cb3b:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x41200000
1007cb42:	41 
1007cb43:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
1007cb4a:	50                   	push   eax
1007cb4b:	57                   	push   edi
1007cb4c:	e8 af d0 09 00       	call   0x10119c00
1007cb51:	c6 86 0c 01 00 00 00 	mov    BYTE PTR [esi+0x10c],0x0
1007cb58:	83 c4 18             	add    esp,0x18
1007cb5b:	c6 87 d8 21 00 00 01 	mov    BYTE PTR [edi+0x21d8],0x1
1007cb62:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007cb67:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007cb6b:	f3 0f 58 05 80 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1380
1007cb72:	10 
1007cb73:	f3 0f 11 86 04 01 00 	movss  DWORD PTR [esi+0x104],xmm0
1007cb7a:	00 
1007cb7b:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1007cb7e:	5f                   	pop    edi
1007cb7f:	33 cd                	xor    ecx,ebp
1007cb81:	5e                   	pop    esi
1007cb82:	e8 2c 10 0c 00       	call   0x1013dbb3
1007cb87:	8b e5                	mov    esp,ebp
1007cb89:	5d                   	pop    ebp
1007cb8a:	c2 10 00             	ret    0x10
