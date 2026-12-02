
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100fd870 <.text+0xfc870>:
100fd870:	55                   	push   ebp
100fd871:	8b ec                	mov    ebp,esp
100fd873:	83 ec 18             	sub    esp,0x18
100fd876:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100fd87b:	53                   	push   ebx
100fd87c:	56                   	push   esi
100fd87d:	57                   	push   edi
100fd87e:	8b f9                	mov    edi,ecx
100fd880:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
100fd887:	c7 45 ec 01 00 00 00 	mov    DWORD PTR [ebp-0x14],0x1
100fd88e:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100fd891:	8b b7 2c 01 00 00    	mov    esi,DWORD PTR [edi+0x12c]
100fd897:	8b 9f 1c 01 00 00    	mov    ebx,DWORD PTR [edi+0x11c]
100fd89d:	89 75 f0             	mov    DWORD PTR [ebp-0x10],esi
100fd8a0:	8b 91 d8 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d8]
100fd8a6:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
100fd8ac:	33 c0                	xor    eax,eax
100fd8ae:	89 55 f4             	mov    DWORD PTR [ebp-0xc],edx
100fd8b1:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
100fd8b4:	39 87 ec 00 00 00    	cmp    DWORD PTR [edi+0xec],eax
100fd8ba:	0f 85 be 00 00 00    	jne    0x100fd97e
100fd8c0:	39 87 f0 00 00 00    	cmp    DWORD PTR [edi+0xf0],eax
100fd8c6:	75 30                	jne    0x100fd8f8
100fd8c8:	39 87 fc 00 00 00    	cmp    DWORD PTR [edi+0xfc],eax
100fd8ce:	0f 85 87 01 00 00    	jne    0x100fda5b
100fd8d4:	39 87 00 01 00 00    	cmp    DWORD PTR [edi+0x100],eax
100fd8da:	0f 85 7b 01 00 00    	jne    0x100fda5b
100fd8e0:	39 87 04 01 00 00    	cmp    DWORD PTR [edi+0x104],eax
100fd8e6:	0f 84 f2 04 00 00    	je     0x100fddde
100fd8ec:	39 87 f0 00 00 00    	cmp    DWORD PTR [edi+0xf0],eax
100fd8f2:	0f 84 63 01 00 00    	je     0x100fda5b
100fd8f8:	8b 9f 28 01 00 00    	mov    ebx,DWORD PTR [edi+0x128]
100fd8fe:	8b c3                	mov    eax,ebx
100fd900:	c1 f8 08             	sar    eax,0x8
100fd903:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
100fd906:	8b 87 f0 00 00 00    	mov    eax,DWORD PTR [edi+0xf0]
100fd90c:	85 c0                	test   eax,eax
100fd90e:	7e 08                	jle    0x100fd918
100fd910:	2b d8                	sub    ebx,eax
100fd912:	89 9f 28 01 00 00    	mov    DWORD PTR [edi+0x128],ebx
100fd918:	8b 87 e4 00 00 00    	mov    eax,DWORD PTR [edi+0xe4]
100fd91e:	c1 fb 08             	sar    ebx,0x8
100fd921:	3b d8                	cmp    ebx,eax
100fd923:	7e 0c                	jle    0x100fd931
100fd925:	8b d8                	mov    ebx,eax
100fd927:	c7 87 ec 00 00 00 00 	mov    DWORD PTR [edi+0xec],0x0
100fd92e:	00 00 00 
100fd931:	3b 9f e8 00 00 00    	cmp    ebx,DWORD PTR [edi+0xe8]
100fd937:	0f 8d f0 00 00 00    	jge    0x100fda2d
100fd93d:	8b 87 4c 01 00 00    	mov    eax,DWORD PTR [edi+0x14c]
100fd943:	c7 87 f0 00 00 00 00 	mov    DWORD PTR [edi+0xf0],0x0
100fd94a:	00 00 00 
100fd94d:	85 c0                	test   eax,eax
100fd94f:	74 50                	je     0x100fd9a1
100fd951:	6a 64                	push   0x64
100fd953:	6a 20                	push   0x20
100fd955:	83 ec 08             	sub    esp,0x8
100fd958:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
100fd95f:	00 
100fd960:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100fd967:	52                   	push   edx
100fd968:	ff b7 50 01 00 00    	push   DWORD PTR [edi+0x150]
100fd96e:	50                   	push   eax
100fd96f:	e8 7c f0 ff ff       	call   0x100fc9f0
100fd974:	83 c4 1c             	add    esp,0x1c
100fd977:	5f                   	pop    edi
100fd978:	5e                   	pop    esi
100fd979:	5b                   	pop    ebx
100fd97a:	8b e5                	mov    esp,ebp
100fd97c:	5d                   	pop    ebp
100fd97d:	c3                   	ret
100fd97e:	8b 9f 28 01 00 00    	mov    ebx,DWORD PTR [edi+0x128]
100fd984:	8b c3                	mov    eax,ebx
100fd986:	c1 f8 08             	sar    eax,0x8
100fd989:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
100fd98c:	8b 87 ec 00 00 00    	mov    eax,DWORD PTR [edi+0xec]
100fd992:	85 c0                	test   eax,eax
100fd994:	0f 8e 6c ff ff ff    	jle    0x100fd906
100fd99a:	03 d8                	add    ebx,eax
100fd99c:	e9 71 ff ff ff       	jmp    0x100fd912
100fd9a1:	f6 81 a4 01 00 00 40 	test   BYTE PTR [ecx+0x1a4],0x40
100fd9a8:	74 53                	je     0x100fd9fd
100fd9aa:	6a 01                	push   0x1
100fd9ac:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
100fd9b2:	83 c4 04             	add    esp,0x4
100fd9b5:	85 c0                	test   eax,eax
100fd9b7:	75 0e                	jne    0x100fd9c7
100fd9b9:	50                   	push   eax
100fd9ba:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100fd9c0:	83 c4 04             	add    esp,0x4
100fd9c3:	85 c0                	test   eax,eax
100fd9c5:	74 03                	je     0x100fd9ca
100fd9c7:	8b 40 7c             	mov    eax,DWORD PTR [eax+0x7c]
100fd9ca:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100fd9cd:	6a 64                	push   0x64
100fd9cf:	6a 20                	push   0x20
100fd9d1:	83 ec 08             	sub    esp,0x8
100fd9d4:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
100fd9db:	00 
100fd9dc:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100fd9e3:	ff 75 f4             	push   DWORD PTR [ebp-0xc]
100fd9e6:	6a 06                	push   0x6
100fd9e8:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100fd9ee:	e8 fd ef ff ff       	call   0x100fc9f0
100fd9f3:	83 c4 1c             	add    esp,0x1c
100fd9f6:	5f                   	pop    edi
100fd9f7:	5e                   	pop    esi
100fd9f8:	5b                   	pop    ebx
100fd9f9:	8b e5                	mov    esp,ebp
100fd9fb:	5d                   	pop    ebp
100fd9fc:	c3                   	ret
100fd9fd:	6a 00                	push   0x0
100fd9ff:	6a 20                	push   0x20
100fda01:	83 ec 08             	sub    esp,0x8
100fda04:	8d 41 08             	lea    eax,[ecx+0x8]
100fda07:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
100fda0e:	00 
100fda0f:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100fda16:	52                   	push   edx
100fda17:	50                   	push   eax
100fda18:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100fda1e:	e8 8d a8 01 00       	call   0x101182b0
100fda23:	83 c4 1c             	add    esp,0x1c
100fda26:	5f                   	pop    edi
100fda27:	5e                   	pop    esi
100fda28:	5b                   	pop    ebx
100fda29:	8b e5                	mov    esp,ebp
100fda2b:	5d                   	pop    ebp
100fda2c:	c3                   	ret
100fda2d:	81 fb ff 00 00 00    	cmp    ebx,0xff
100fda33:	7e 07                	jle    0x100fda3c
100fda35:	bb ff 00 00 00       	mov    ebx,0xff
100fda3a:	eb 07                	jmp    0x100fda43
100fda3c:	83 fb 01             	cmp    ebx,0x1
100fda3f:	0f 4c 5d ec          	cmovl  ebx,DWORD PTR [ebp-0x14]
100fda43:	33 c0                	xor    eax,eax
100fda45:	89 9f 1c 01 00 00    	mov    DWORD PTR [edi+0x11c],ebx
100fda4b:	39 5d f8             	cmp    DWORD PTR [ebp-0x8],ebx
100fda4e:	c7 45 fc 80 00 00 00 	mov    DWORD PTR [ebp-0x4],0x80
100fda55:	0f 95 c0             	setne  al
100fda58:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
100fda5b:	83 bf fc 00 00 00 00 	cmp    DWORD PTR [edi+0xfc],0x0
100fda62:	0f 85 9a 00 00 00    	jne    0x100fdb02
100fda68:	83 bf 00 01 00 00 00 	cmp    DWORD PTR [edi+0x100],0x0
100fda6f:	0f 84 00 01 00 00    	je     0x100fdb75
100fda75:	8b b7 38 01 00 00    	mov    esi,DWORD PTR [edi+0x138]
100fda7b:	89 75 f8             	mov    DWORD PTR [ebp-0x8],esi
100fda7e:	c1 7d f8 08          	sar    DWORD PTR [ebp-0x8],0x8
100fda82:	83 bf 00 01 00 00 00 	cmp    DWORD PTR [edi+0x100],0x0
100fda89:	7e 0c                	jle    0x100fda97
100fda8b:	2b b7 00 01 00 00    	sub    esi,DWORD PTR [edi+0x100]
100fda91:	89 b7 38 01 00 00    	mov    DWORD PTR [edi+0x138],esi
100fda97:	c1 fe 08             	sar    esi,0x8
100fda9a:	3b b7 f4 00 00 00    	cmp    esi,DWORD PTR [edi+0xf4]
100fdaa0:	7e 10                	jle    0x100fdab2
100fdaa2:	8b b7 f4 00 00 00    	mov    esi,DWORD PTR [edi+0xf4]
100fdaa8:	c7 87 fc 00 00 00 00 	mov    DWORD PTR [edi+0xfc],0x0
100fdaaf:	00 00 00 
100fdab2:	3b b7 f8 00 00 00    	cmp    esi,DWORD PTR [edi+0xf8]
100fdab8:	0f 8d 8c 00 00 00    	jge    0x100fdb4a
100fdabe:	8b 87 4c 01 00 00    	mov    eax,DWORD PTR [edi+0x14c]
100fdac4:	c7 87 00 01 00 00 00 	mov    DWORD PTR [edi+0x100],0x0
100fdacb:	00 00 00 
100fdace:	85 c0                	test   eax,eax
100fdad0:	0f 85 7b fe ff ff    	jne    0x100fd951
100fdad6:	f6 81 a4 01 00 00 40 	test   BYTE PTR [ecx+0x1a4],0x40
100fdadd:	0f 84 1a ff ff ff    	je     0x100fd9fd
100fdae3:	6a 01                	push   0x1
100fdae5:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
100fdaeb:	83 c4 04             	add    esp,0x4
100fdaee:	85 c0                	test   eax,eax
100fdaf0:	75 38                	jne    0x100fdb2a
100fdaf2:	50                   	push   eax
100fdaf3:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100fdaf9:	83 c4 04             	add    esp,0x4
100fdafc:	85 c0                	test   eax,eax
100fdafe:	75 2a                	jne    0x100fdb2a
100fdb00:	eb 2b                	jmp    0x100fdb2d
100fdb02:	8b b7 38 01 00 00    	mov    esi,DWORD PTR [edi+0x138]
100fdb08:	89 75 f8             	mov    DWORD PTR [ebp-0x8],esi
100fdb0b:	c1 7d f8 08          	sar    DWORD PTR [ebp-0x8],0x8
100fdb0f:	83 bf fc 00 00 00 00 	cmp    DWORD PTR [edi+0xfc],0x0
100fdb16:	0f 8e 66 ff ff ff    	jle    0x100fda82
100fdb1c:	03 b7 fc 00 00 00    	add    esi,DWORD PTR [edi+0xfc]
100fdb22:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100fdb25:	e9 67 ff ff ff       	jmp    0x100fda91
100fdb2a:	8b 40 7c             	mov    eax,DWORD PTR [eax+0x7c]
100fdb2d:	ff 75 f4             	push   DWORD PTR [ebp-0xc]
100fdb30:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100fdb33:	6a 06                	push   0x6
100fdb35:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100fdb3b:	e8 50 0e f2 ff       	call   0x1001e990
100fdb40:	83 c4 0c             	add    esp,0xc
100fdb43:	5f                   	pop    edi
100fdb44:	5e                   	pop    esi
100fdb45:	5b                   	pop    ebx
100fdb46:	8b e5                	mov    esp,ebp
100fdb48:	5d                   	pop    ebp
100fdb49:	c3                   	ret
100fdb4a:	8b 4d ec             	mov    ecx,DWORD PTR [ebp-0x14]
100fdb4d:	83 fe 64             	cmp    esi,0x64
100fdb50:	7e 07                	jle    0x100fdb59
100fdb52:	be 64 00 00 00       	mov    esi,0x64
100fdb57:	eb 06                	jmp    0x100fdb5f
100fdb59:	83 fe 01             	cmp    esi,0x1
100fdb5c:	0f 4c f1             	cmovl  esi,ecx
100fdb5f:	39 75 f8             	cmp    DWORD PTR [ebp-0x8],esi
100fdb62:	89 75 f0             	mov    DWORD PTR [ebp-0x10],esi
100fdb65:	0f 45 c1             	cmovne eax,ecx
100fdb68:	89 b7 2c 01 00 00    	mov    DWORD PTR [edi+0x12c],esi
100fdb6e:	83 4d fc 40          	or     DWORD PTR [ebp-0x4],0x40
100fdb72:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
100fdb75:	8b 87 04 01 00 00    	mov    eax,DWORD PTR [edi+0x104]
100fdb7b:	85 c0                	test   eax,eax
100fdb7d:	0f 84 54 01 00 00    	je     0x100fdcd7
100fdb83:	8b 8f 3c 01 00 00    	mov    ecx,DWORD PTR [edi+0x13c]
100fdb89:	33 d2                	xor    edx,edx
100fdb8b:	81 f9 ff ff ff 6f    	cmp    ecx,0x6fffffff
100fdb91:	0f 4f ca             	cmovg  ecx,edx
100fdb94:	03 8f 08 01 00 00    	add    ecx,DWORD PTR [edi+0x108]
100fdb9a:	8b d1                	mov    edx,ecx
100fdb9c:	89 8f 3c 01 00 00    	mov    DWORD PTR [edi+0x13c],ecx
100fdba2:	c1 fa 08             	sar    edx,0x8
100fdba5:	85 c9                	test   ecx,ecx
100fdba7:	79 19                	jns    0x100fdbc2
100fdba9:	8b 87 08 01 00 00    	mov    eax,DWORD PTR [edi+0x108]
100fdbaf:	99                   	cdq
100fdbb0:	33 c2                	xor    eax,edx
100fdbb2:	c7 87 3c 01 00 00 00 	mov    DWORD PTR [edi+0x13c],0x0
100fdbb9:	00 00 00 
100fdbbc:	2b c2                	sub    eax,edx
100fdbbe:	33 d2                	xor    edx,edx
100fdbc0:	eb 24                	jmp    0x100fdbe6
100fdbc2:	81 fa ff 00 00 00    	cmp    edx,0xff
100fdbc8:	7e 28                	jle    0x100fdbf2
100fdbca:	8b 87 08 01 00 00    	mov    eax,DWORD PTR [edi+0x108]
100fdbd0:	99                   	cdq
100fdbd1:	33 c2                	xor    eax,edx
100fdbd3:	c7 87 3c 01 00 00 00 	mov    DWORD PTR [edi+0x13c],0xff00
100fdbda:	ff 00 00 
100fdbdd:	2b c2                	sub    eax,edx
100fdbdf:	ba ff 00 00 00       	mov    edx,0xff
100fdbe4:	f7 d8                	neg    eax
100fdbe6:	89 87 08 01 00 00    	mov    DWORD PTR [edi+0x108],eax
100fdbec:	8b 87 04 01 00 00    	mov    eax,DWORD PTR [edi+0x104]
100fdbf2:	83 e8 01             	sub    eax,0x1
100fdbf5:	74 23                	je     0x100fdc1a
100fdbf7:	83 e8 02             	sub    eax,0x2
100fdbfa:	74 08                	je     0x100fdc04
100fdbfc:	89 97 40 01 00 00    	mov    DWORD PTR [edi+0x140],edx
100fdc02:	eb 2c                	jmp    0x100fdc30
100fdc04:	81 fa ff 00 00 00    	cmp    edx,0xff
100fdc0a:	75 24                	jne    0x100fdc30
100fdc0c:	52                   	push   edx
100fdc0d:	6a 00                	push   0x0
100fdc0f:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100fdc15:	83 c4 08             	add    esp,0x8
100fdc18:	eb 10                	jmp    0x100fdc2a
100fdc1a:	33 c0                	xor    eax,eax
100fdc1c:	b9 ff 00 00 00       	mov    ecx,0xff
100fdc21:	81 fa 80 00 00 00    	cmp    edx,0x80
100fdc27:	0f 4c c1             	cmovl  eax,ecx
100fdc2a:	89 87 40 01 00 00    	mov    DWORD PTR [edi+0x140],eax
100fdc30:	8b 87 0c 01 00 00    	mov    eax,DWORD PTR [edi+0x10c]
100fdc36:	85 c0                	test   eax,eax
100fdc38:	74 4a                	je     0x100fdc84
100fdc3a:	8b 8f 40 01 00 00    	mov    ecx,DWORD PTR [edi+0x140]
100fdc40:	83 c1 80             	add    ecx,0xffffff80
100fdc43:	89 5d e8             	mov    DWORD PTR [ebp-0x18],ebx
100fdc46:	0f af c8             	imul   ecx,eax
100fdc49:	b8 1f 85 eb 51       	mov    eax,0x51eb851f
100fdc4e:	f7 e9                	imul   ecx
100fdc50:	c1 fa 05             	sar    edx,0x5
100fdc53:	8b c2                	mov    eax,edx
100fdc55:	c1 e8 1f             	shr    eax,0x1f
100fdc58:	03 c2                	add    eax,edx
100fdc5a:	03 d8                	add    ebx,eax
100fdc5c:	81 fb ff 00 00 00    	cmp    ebx,0xff
100fdc62:	7e 07                	jle    0x100fdc6b
100fdc64:	bb ff 00 00 00       	mov    ebx,0xff
100fdc69:	eb 07                	jmp    0x100fdc72
100fdc6b:	83 fb 01             	cmp    ebx,0x1
100fdc6e:	0f 4c 5d ec          	cmovl  ebx,DWORD PTR [ebp-0x14]
100fdc72:	33 c0                	xor    eax,eax
100fdc74:	39 5d e8             	cmp    DWORD PTR [ebp-0x18],ebx
100fdc77:	0f 95 c0             	setne  al
100fdc7a:	09 45 f8             	or     DWORD PTR [ebp-0x8],eax
100fdc7d:	81 4d fc 80 00 00 00 	or     DWORD PTR [ebp-0x4],0x80
100fdc84:	8b 97 10 01 00 00    	mov    edx,DWORD PTR [edi+0x110]
100fdc8a:	85 d2                	test   edx,edx
100fdc8c:	74 54                	je     0x100fdce2
100fdc8e:	8b 8f 40 01 00 00    	mov    ecx,DWORD PTR [edi+0x140]
100fdc94:	b8 1f 85 eb 51       	mov    eax,0x51eb851f
100fdc99:	83 c1 80             	add    ecx,0xffffff80
100fdc9c:	0f af ca             	imul   ecx,edx
100fdc9f:	f7 e9                	imul   ecx
100fdca1:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
100fdca4:	c1 fa 05             	sar    edx,0x5
100fdca7:	8b c2                	mov    eax,edx
100fdca9:	c1 e8 1f             	shr    eax,0x1f
100fdcac:	03 c2                	add    eax,edx
100fdcae:	03 c8                	add    ecx,eax
100fdcb0:	b8 64 00 00 00       	mov    eax,0x64
100fdcb5:	3b c8                	cmp    ecx,eax
100fdcb7:	0f 4f c8             	cmovg  ecx,eax
100fdcba:	8b c1                	mov    eax,ecx
100fdcbc:	33 c9                	xor    ecx,ecx
100fdcbe:	85 c0                	test   eax,eax
100fdcc0:	0f 49 c8             	cmovns ecx,eax
100fdcc3:	33 c0                	xor    eax,eax
100fdcc5:	3b f1                	cmp    esi,ecx
100fdcc7:	8b 75 f8             	mov    esi,DWORD PTR [ebp-0x8]
100fdcca:	0f 95 c0             	setne  al
100fdccd:	0b f0                	or     esi,eax
100fdccf:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
100fdcd2:	83 c8 40             	or     eax,0x40
100fdcd5:	eb 14                	jmp    0x100fdceb
100fdcd7:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
100fdcda:	8b 75 f8             	mov    esi,DWORD PTR [ebp-0x8]
100fdcdd:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
100fdce0:	eb 0c                	jmp    0x100fdcee
100fdce2:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
100fdce5:	8b 75 f8             	mov    esi,DWORD PTR [ebp-0x8]
100fdce8:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
100fdceb:	8b 55 f4             	mov    edx,DWORD PTR [ebp-0xc]
100fdcee:	85 c0                	test   eax,eax
100fdcf0:	0f 84 d9 00 00 00    	je     0x100fddcf
100fdcf6:	85 f6                	test   esi,esi
100fdcf8:	0f 84 d1 00 00 00    	je     0x100fddcf
100fdcfe:	83 fb 64             	cmp    ebx,0x64
100fdd01:	be 65 00 00 00       	mov    esi,0x65
100fdd06:	0f 44 de             	cmove  ebx,esi
100fdd09:	8b b7 4c 01 00 00    	mov    esi,DWORD PTR [edi+0x14c]
100fdd0f:	85 f6                	test   esi,esi
100fdd11:	74 3b                	je     0x100fdd4e
100fdd13:	f3 0f 10 87 dc 00 00 	movss  xmm0,DWORD PTR [edi+0xdc]
100fdd1a:	00 
100fdd1b:	53                   	push   ebx
100fdd1c:	50                   	push   eax
100fdd1d:	83 ec 08             	sub    esp,0x8
100fdd20:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
100fdd26:	66 0f 6e c1          	movd   xmm0,ecx
100fdd2a:	f3 0f e6 c0          	cvtdq2pd xmm0,xmm0
100fdd2e:	f2 0f 59 05 f0 46 1a 	mulsd  xmm0,QWORD PTR ds:0x101a46f0
100fdd35:	10 
100fdd36:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100fdd3a:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100fdd3f:	52                   	push   edx
100fdd40:	ff b7 50 01 00 00    	push   DWORD PTR [edi+0x150]
100fdd46:	56                   	push   esi
100fdd47:	e8 a4 ec ff ff       	call   0x100fc9f0
100fdd4c:	eb 7e                	jmp    0x100fddcc
100fdd4e:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
100fdd51:	f6 86 a4 01 00 00 40 	test   BYTE PTR [esi+0x1a4],0x40
100fdd58:	74 36                	je     0x100fdd90
100fdd5a:	6a 01                	push   0x1
100fdd5c:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
100fdd62:	83 c4 04             	add    esp,0x4
100fdd65:	85 c0                	test   eax,eax
100fdd67:	75 0e                	jne    0x100fdd77
100fdd69:	50                   	push   eax
100fdd6a:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100fdd70:	83 c4 04             	add    esp,0x4
100fdd73:	85 c0                	test   eax,eax
100fdd75:	74 03                	je     0x100fdd7a
100fdd77:	8b 40 7c             	mov    eax,DWORD PTR [eax+0x7c]
100fdd7a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100fdd7d:	ff 75 f4             	push   DWORD PTR [ebp-0xc]
100fdd80:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100fdd86:	e8 65 ed ff ff       	call   0x100fcaf0
100fdd8b:	83 c4 08             	add    esp,0x8
100fdd8e:	eb 3f                	jmp    0x100fddcf
100fdd90:	f3 0f 10 87 dc 00 00 	movss  xmm0,DWORD PTR [edi+0xdc]
100fdd97:	00 
100fdd98:	53                   	push   ebx
100fdd99:	50                   	push   eax
100fdd9a:	83 ec 08             	sub    esp,0x8
100fdd9d:	8d 46 08             	lea    eax,[esi+0x8]
100fdda0:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
100fdda6:	66 0f 6e c1          	movd   xmm0,ecx
100fddaa:	f3 0f e6 c0          	cvtdq2pd xmm0,xmm0
100fddae:	f2 0f 59 05 f0 46 1a 	mulsd  xmm0,QWORD PTR ds:0x101a46f0
100fddb5:	10 
100fddb6:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100fddba:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100fddbf:	52                   	push   edx
100fddc0:	50                   	push   eax
100fddc1:	ff b6 0c 02 00 00    	push   DWORD PTR [esi+0x20c]
100fddc7:	e8 e4 a4 01 00       	call   0x101182b0
100fddcc:	83 c4 1c             	add    esp,0x1c
100fddcf:	8b 07                	mov    eax,DWORD PTR [edi]
100fddd1:	51                   	push   ecx
100fddd2:	8b cf                	mov    ecx,edi
100fddd4:	c7 04 24 cd cc 4c 3e 	mov    DWORD PTR [esp],0x3e4ccccd
100fdddb:	ff 50 08             	call   DWORD PTR [eax+0x8]
100fddde:	5f                   	pop    edi
100fdddf:	5e                   	pop    esi
100fdde0:	5b                   	pop    ebx
100fdde1:	8b e5                	mov    esp,ebp
100fdde3:	5d                   	pop    ebp
100fdde4:	c3                   	ret
