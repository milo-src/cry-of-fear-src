
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a3d10 <.text+0xa2d10>:
100a3d10:	55                   	push   ebp
100a3d11:	8b ec                	mov    ebp,esp
100a3d13:	83 ec 0c             	sub    esp,0xc
100a3d16:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100a3d19:	57                   	push   edi
100a3d1a:	8b f9                	mov    edi,ecx
100a3d1c:	89 7d f8             	mov    DWORD PTR [ebp-0x8],edi
100a3d1f:	85 c0                	test   eax,eax
100a3d21:	0f 84 df 02 00 00    	je     0x100a4006
100a3d27:	ff 70 04             	push   DWORD PTR [eax+0x4]
100a3d2a:	e8 b1 e8 f6 ff       	call   0x100125e0
100a3d2f:	83 c4 04             	add    esp,0x4
100a3d32:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100a3d35:	85 c0                	test   eax,eax
100a3d37:	0f 84 c9 02 00 00    	je     0x100a4006
100a3d3d:	53                   	push   ebx
100a3d3e:	56                   	push   esi
100a3d3f:	8d b0 dc 1c 00 00    	lea    esi,[eax+0x1cdc]
100a3d45:	8d 98 80 1a 00 00    	lea    ebx,[eax+0x1a80]
100a3d4b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a3d4e:	83 b8 88 01 00 00 00 	cmp    DWORD PTR [eax+0x188],0x0
100a3d55:	0f 84 2d 01 00 00    	je     0x100a3e88
100a3d5b:	c7 45 fc 32 00 00 00 	mov    DWORD PTR [ebp-0x4],0x32
100a3d62:	83 be d0 fc ff ff 00 	cmp    DWORD PTR [esi-0x330],0x0
100a3d69:	0f 84 d2 00 00 00    	je     0x100a3e41
100a3d6f:	8b 3d 88 31 22 10    	mov    edi,DWORD PTR ds:0x10223188
100a3d75:	b9 cc e8 1a 10       	mov    ecx,0x101ae8cc
100a3d7a:	8b 87 98 00 00 00    	mov    eax,DWORD PTR [edi+0x98]
100a3d80:	03 06                	add    eax,DWORD PTR [esi]
100a3d82:	8a 10                	mov    dl,BYTE PTR [eax]
100a3d84:	3a 11                	cmp    dl,BYTE PTR [ecx]
100a3d86:	75 1a                	jne    0x100a3da2
100a3d88:	84 d2                	test   dl,dl
100a3d8a:	74 12                	je     0x100a3d9e
100a3d8c:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100a3d8f:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100a3d92:	75 0e                	jne    0x100a3da2
100a3d94:	83 c0 02             	add    eax,0x2
100a3d97:	83 c1 02             	add    ecx,0x2
100a3d9a:	84 d2                	test   dl,dl
100a3d9c:	75 e4                	jne    0x100a3d82
100a3d9e:	33 c0                	xor    eax,eax
100a3da0:	eb 05                	jmp    0x100a3da7
100a3da2:	1b c0                	sbb    eax,eax
100a3da4:	83 c8 01             	or     eax,0x1
100a3da7:	85 c0                	test   eax,eax
100a3da9:	75 2c                	jne    0x100a3dd7
100a3dab:	50                   	push   eax
100a3dac:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100a3daf:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100a3db2:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a3db8:	68 34 2f 22 10       	push   0x10222f34
100a3dbd:	53                   	push   ebx
100a3dbe:	ff b6 d0 fc ff ff    	push   DWORD PTR [esi-0x330]
100a3dc4:	68 cc e8 1a 10       	push   0x101ae8cc
100a3dc9:	e8 22 3c f7 ff       	call   0x100179f0
100a3dce:	8b 3d 88 31 22 10    	mov    edi,DWORD PTR ds:0x10223188
100a3dd4:	83 c4 18             	add    esp,0x18
100a3dd7:	8b 87 98 00 00 00    	mov    eax,DWORD PTR [edi+0x98]
100a3ddd:	8b 0e                	mov    ecx,DWORD PTR [esi]
100a3ddf:	03 c1                	add    eax,ecx
100a3de1:	68 90 87 1a 10       	push   0x101a8790
100a3de6:	50                   	push   eax
100a3de7:	e8 04 b8 09 00       	call   0x1013f5f0
100a3dec:	83 c4 08             	add    esp,0x8
100a3def:	85 c0                	test   eax,eax
100a3df1:	74 4e                	je     0x100a3e41
100a3df3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100a3df6:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100a3df9:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a3dff:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a3e04:	68 34 2f 22 10       	push   0x10222f34
100a3e09:	53                   	push   ebx
100a3e0a:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100a3e10:	03 06                	add    eax,DWORD PTR [esi]
100a3e12:	50                   	push   eax
100a3e13:	e8 38 3b f7 ff       	call   0x10017950
100a3e18:	83 c4 10             	add    esp,0x10
100a3e1b:	85 c0                	test   eax,eax
100a3e1d:	74 22                	je     0x100a3e41
100a3e1f:	8b 50 04             	mov    edx,DWORD PTR [eax+0x4]
100a3e22:	8b 8e d0 fc ff ff    	mov    ecx,DWORD PTR [esi-0x330]
100a3e28:	89 8a d8 01 00 00    	mov    DWORD PTR [edx+0x1d8],ecx
100a3e2e:	8b 8e cc 00 00 00    	mov    ecx,DWORD PTR [esi+0xcc]
100a3e34:	8b 10                	mov    edx,DWORD PTR [eax]
100a3e36:	89 88 e4 01 00 00    	mov    DWORD PTR [eax+0x1e4],ecx
100a3e3c:	8b c8                	mov    ecx,eax
100a3e3e:	ff 52 2c             	call   DWORD PTR [edx+0x2c]
100a3e41:	c7 86 d0 fc ff ff 00 	mov    DWORD PTR [esi-0x330],0x0
100a3e48:	00 00 00 
100a3e4b:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
100a3e52:	10 
100a3e53:	66 0f d6 03          	movq   QWORD PTR [ebx],xmm0
100a3e57:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
100a3e5c:	89 43 08             	mov    DWORD PTR [ebx+0x8],eax
100a3e5f:	83 c3 0c             	add    ebx,0xc
100a3e62:	c7 06 00 00 00 00    	mov    DWORD PTR [esi],0x0
100a3e68:	c7 86 cc 00 00 00 00 	mov    DWORD PTR [esi+0xcc],0x0
100a3e6f:	00 00 00 
100a3e72:	83 c6 04             	add    esi,0x4
100a3e75:	83 6d fc 01          	sub    DWORD PTR [ebp-0x4],0x1
100a3e79:	0f 85 e3 fe ff ff    	jne    0x100a3d62
100a3e7f:	5e                   	pop    esi
100a3e80:	5b                   	pop    ebx
100a3e81:	5f                   	pop    edi
100a3e82:	8b e5                	mov    esp,ebp
100a3e84:	5d                   	pop    ebp
100a3e85:	c2 10 00             	ret    0x10
100a3e88:	8b ce                	mov    ecx,esi
100a3e8a:	8b d3                	mov    edx,ebx
100a3e8c:	bf 32 00 00 00       	mov    edi,0x32
100a3e91:	c7 81 d0 fc ff ff 00 	mov    DWORD PTR [ecx-0x330],0x0
100a3e98:	00 00 00 
100a3e9b:	8d 49 04             	lea    ecx,[ecx+0x4]
100a3e9e:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
100a3ea5:	10 
100a3ea6:	8d 52 0c             	lea    edx,[edx+0xc]
100a3ea9:	66 0f d6 42 f4       	movq   QWORD PTR [edx-0xc],xmm0
100a3eae:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
100a3eb3:	89 42 fc             	mov    DWORD PTR [edx-0x4],eax
100a3eb6:	c7 41 fc 00 00 00 00 	mov    DWORD PTR [ecx-0x4],0x0
100a3ebd:	c7 81 c8 00 00 00 00 	mov    DWORD PTR [ecx+0xc8],0x0
100a3ec4:	00 00 00 
100a3ec7:	83 ef 01             	sub    edi,0x1
100a3eca:	75 c5                	jne    0x100a3e91
100a3ecc:	6a 01                	push   0x1
100a3ece:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
100a3ed4:	8b f8                	mov    edi,eax
100a3ed6:	b9 01 00 00 00       	mov    ecx,0x1
100a3edb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a3ee0:	83 c4 04             	add    esp,0x4
100a3ee3:	8b d1                	mov    edx,ecx
100a3ee5:	89 4d 08             	mov    DWORD PTR [ebp+0x8],ecx
100a3ee8:	89 55 fc             	mov    DWORD PTR [ebp-0x4],edx
100a3eeb:	39 88 94 00 00 00    	cmp    DWORD PTR [eax+0x94],ecx
100a3ef1:	0f 8e 0d 01 00 00    	jle    0x100a4004
100a3ef7:	f3 0f 10 0d 34 97 1a 	movss  xmm1,DWORD PTR ds:0x101a9734
100a3efe:	10 
100a3eff:	90                   	nop
100a3f00:	85 ff                	test   edi,edi
100a3f02:	0f 84 e6 00 00 00    	je     0x100a3fee
100a3f08:	83 3f 00             	cmp    DWORD PTR [edi],0x0
100a3f0b:	0f 85 dd 00 00 00    	jne    0x100a3fee
100a3f11:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
100a3f14:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100a3f17:	3b b8 0c 02 00 00    	cmp    edi,DWORD PTR [eax+0x20c]
100a3f1d:	0f 84 c6 00 00 00    	je     0x100a3fe9
100a3f23:	f3 0f 10 87 40 02 00 	movss  xmm0,DWORD PTR [edi+0x240]
100a3f2a:	00 
100a3f2b:	0f 2e c1             	ucomiss xmm0,xmm1
100a3f2e:	9f                   	lahf
100a3f2f:	f6 c4 44             	test   ah,0x44
100a3f32:	0f 8a b1 00 00 00    	jp     0x100a3fe9
100a3f38:	83 f9 32             	cmp    ecx,0x32
100a3f3b:	0f 8f a8 00 00 00    	jg     0x100a3fe9
100a3f41:	8b 4f 7c             	mov    ecx,DWORD PTR [edi+0x7c]
100a3f44:	89 4d f4             	mov    DWORD PTR [ebp-0xc],ecx
100a3f47:	85 c9                	test   ecx,ecx
100a3f49:	0f 84 97 00 00 00    	je     0x100a3fe6
100a3f4f:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100a3f52:	68 90 87 1a 10       	push   0x101a8790
100a3f57:	8b 80 d8 01 00 00    	mov    eax,DWORD PTR [eax+0x1d8]
100a3f5d:	89 86 d0 fc ff ff    	mov    DWORD PTR [esi-0x330],eax
100a3f63:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100a3f66:	f3 0f 7e 40 08       	movq   xmm0,QWORD PTR [eax+0x8]
100a3f6b:	66 0f d6 03          	movq   QWORD PTR [ebx],xmm0
100a3f6f:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
100a3f72:	89 43 08             	mov    DWORD PTR [ebx+0x8],eax
100a3f75:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100a3f78:	8b 00                	mov    eax,DWORD PTR [eax]
100a3f7a:	89 06                	mov    DWORD PTR [esi],eax
100a3f7c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a3f81:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
100a3f84:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100a3f8a:	03 01                	add    eax,DWORD PTR [ecx]
100a3f8c:	50                   	push   eax
100a3f8d:	e8 5e b6 09 00       	call   0x1013f5f0
100a3f92:	83 c4 08             	add    esp,0x8
100a3f95:	85 c0                	test   eax,eax
100a3f97:	74 29                	je     0x100a3fc2
100a3f99:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
100a3f9c:	8b 88 e4 01 00 00    	mov    ecx,DWORD PTR [eax+0x1e4]
100a3fa2:	85 c9                	test   ecx,ecx
100a3fa4:	75 14                	jne    0x100a3fba
100a3fa6:	6b 80 68 01 00 00 2c 	imul   eax,DWORD PTR [eax+0x168],0x2c
100a3fad:	39 88 a4 18 23 10    	cmp    DWORD PTR [eax+0x102318a4],ecx
100a3fb3:	74 05                	je     0x100a3fba
100a3fb5:	b9 66 fd ff ff       	mov    ecx,0xfffffd66
100a3fba:	89 8e cc 00 00 00    	mov    DWORD PTR [esi+0xcc],ecx
100a3fc0:	eb 0a                	jmp    0x100a3fcc
100a3fc2:	c7 86 cc 00 00 00 00 	mov    DWORD PTR [esi+0xcc],0x0
100a3fc9:	00 00 00 
100a3fcc:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
100a3fcf:	83 c6 04             	add    esi,0x4
100a3fd2:	f3 0f 10 0d 34 97 1a 	movss  xmm1,DWORD PTR ds:0x101a9734
100a3fd9:	10 
100a3fda:	41                   	inc    ecx
100a3fdb:	8b 55 fc             	mov    edx,DWORD PTR [ebp-0x4]
100a3fde:	83 c3 0c             	add    ebx,0xc
100a3fe1:	89 4d 08             	mov    DWORD PTR [ebp+0x8],ecx
100a3fe4:	eb 03                	jmp    0x100a3fe9
100a3fe6:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
100a3fe9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a3fee:	42                   	inc    edx
100a3fef:	81 c7 2c 03 00 00    	add    edi,0x32c
100a3ff5:	89 55 fc             	mov    DWORD PTR [ebp-0x4],edx
100a3ff8:	3b 90 94 00 00 00    	cmp    edx,DWORD PTR [eax+0x94]
100a3ffe:	0f 8c fc fe ff ff    	jl     0x100a3f00
100a4004:	5e                   	pop    esi
100a4005:	5b                   	pop    ebx
100a4006:	5f                   	pop    edi
100a4007:	8b e5                	mov    esp,ebp
100a4009:	5d                   	pop    ebp
100a400a:	c2 10 00             	ret    0x10
