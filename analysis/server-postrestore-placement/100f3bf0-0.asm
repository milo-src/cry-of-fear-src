
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f3bf0 <.text+0xf2bf0>:
100f3bf0:	55                   	push   ebp
100f3bf1:	8b ec                	mov    ebp,esp
100f3bf3:	56                   	push   esi
100f3bf4:	51                   	push   ecx
100f3bf5:	8d 45 08             	lea    eax,[ebp+0x8]
100f3bf8:	c7 04 24 00 00 80 44 	mov    DWORD PTR [esp],0x44800000
100f3bff:	50                   	push   eax
100f3c00:	6a 00                	push   0x0
100f3c02:	e8 a9 4a 02 00       	call   0x101186b0
100f3c07:	8b f0                	mov    esi,eax
100f3c09:	83 c4 0c             	add    esp,0xc
100f3c0c:	85 f6                	test   esi,esi
100f3c0e:	0f 84 5a 01 00 00    	je     0x100f3d6e
100f3c14:	53                   	push   ebx
100f3c15:	57                   	push   edi
100f3c16:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100f3c19:	8b 39                	mov    edi,DWORD PTR [ecx]
100f3c1b:	85 ff                	test   edi,edi
100f3c1d:	0f 84 2a 01 00 00    	je     0x100f3d4d
100f3c23:	8b 89 0c 02 00 00    	mov    ecx,DWORD PTR [ecx+0x20c]
100f3c29:	ba f0 0d 1b 10       	mov    edx,0x101b0df0
100f3c2e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100f3c33:	8b 98 98 00 00 00    	mov    ebx,DWORD PTR [eax+0x98]
100f3c39:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100f3c3f:	f7 d9                	neg    ecx
100f3c41:	1b c9                	sbb    ecx,ecx
100f3c43:	23 c8                	and    ecx,eax
100f3c45:	8b 01                	mov    eax,DWORD PTR [ecx]
100f3c47:	03 c3                	add    eax,ebx
100f3c49:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
100f3c50:	8a 08                	mov    cl,BYTE PTR [eax]
100f3c52:	3a 0a                	cmp    cl,BYTE PTR [edx]
100f3c54:	75 1a                	jne    0x100f3c70
100f3c56:	84 c9                	test   cl,cl
100f3c58:	74 12                	je     0x100f3c6c
100f3c5a:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
100f3c5d:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
100f3c60:	75 0e                	jne    0x100f3c70
100f3c62:	83 c0 02             	add    eax,0x2
100f3c65:	83 c2 02             	add    edx,0x2
100f3c68:	84 c9                	test   cl,cl
100f3c6a:	75 e4                	jne    0x100f3c50
100f3c6c:	33 c0                	xor    eax,eax
100f3c6e:	eb 05                	jmp    0x100f3c75
100f3c70:	1b c0                	sbb    eax,eax
100f3c72:	83 c8 01             	or     eax,0x1
100f3c75:	85 c0                	test   eax,eax
100f3c77:	0f 84 d0 00 00 00    	je     0x100f3d4d
100f3c7d:	8d 04 1f             	lea    eax,[edi+ebx*1]
100f3c80:	68 d8 60 1a 10       	push   0x101a60d8
100f3c85:	50                   	push   eax
100f3c86:	e8 65 b9 04 00       	call   0x1013f5f0
100f3c8b:	83 c4 08             	add    esp,0x8
100f3c8e:	85 c0                	test   eax,eax
100f3c90:	0f 84 b7 00 00 00    	je     0x100f3d4d
100f3c96:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100f3c99:	ba e4 60 1a 10       	mov    edx,0x101a60e4
100f3c9e:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
100f3ca4:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100f3caa:	f7 d9                	neg    ecx
100f3cac:	1b c9                	sbb    ecx,ecx
100f3cae:	23 c8                	and    ecx,eax
100f3cb0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100f3cb5:	8b 09                	mov    ecx,DWORD PTR [ecx]
100f3cb7:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100f3cbd:	0f 1f 00             	nop    DWORD PTR [eax]
100f3cc0:	8a 01                	mov    al,BYTE PTR [ecx]
100f3cc2:	3a 02                	cmp    al,BYTE PTR [edx]
100f3cc4:	75 1a                	jne    0x100f3ce0
100f3cc6:	84 c0                	test   al,al
100f3cc8:	74 12                	je     0x100f3cdc
100f3cca:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100f3ccd:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100f3cd0:	75 0e                	jne    0x100f3ce0
100f3cd2:	83 c1 02             	add    ecx,0x2
100f3cd5:	83 c2 02             	add    edx,0x2
100f3cd8:	84 c0                	test   al,al
100f3cda:	75 e4                	jne    0x100f3cc0
100f3cdc:	33 c0                	xor    eax,eax
100f3cde:	eb 05                	jmp    0x100f3ce5
100f3ce0:	1b c0                	sbb    eax,eax
100f3ce2:	83 c8 01             	or     eax,0x1
100f3ce5:	85 c0                	test   eax,eax
100f3ce7:	74 64                	je     0x100f3d4d
100f3ce9:	8b 06                	mov    eax,DWORD PTR [esi]
100f3ceb:	8b ce                	mov    ecx,esi
100f3ced:	ff 90 bc 00 00 00    	call   DWORD PTR [eax+0xbc]
100f3cf3:	85 c0                	test   eax,eax
100f3cf5:	74 56                	je     0x100f3d4d
100f3cf7:	8b 06                	mov    eax,DWORD PTR [esi]
100f3cf9:	8b ce                	mov    ecx,esi
100f3cfb:	ff 50 78             	call   DWORD PTR [eax+0x78]
100f3cfe:	8b d0                	mov    edx,eax
100f3d00:	85 d2                	test   edx,edx
100f3d02:	74 49                	je     0x100f3d4d
100f3d04:	f3 0f 10 82 e4 01 00 	movss  xmm0,DWORD PTR [edx+0x1e4]
100f3d0b:	00 
100f3d0c:	8d 8a e4 01 00 00    	lea    ecx,[edx+0x1e4]
100f3d12:	0f 2e 05 34 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f34
100f3d19:	9f                   	lahf
100f3d1a:	f6 c4 44             	test   ah,0x44
100f3d1d:	7a 24                	jp     0x100f3d43
100f3d1f:	f3 0f 10 41 04       	movss  xmm0,DWORD PTR [ecx+0x4]
100f3d24:	0f 2e 05 38 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f38
100f3d2b:	9f                   	lahf
100f3d2c:	f6 c4 44             	test   ah,0x44
100f3d2f:	7a 12                	jp     0x100f3d43
100f3d31:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
100f3d36:	0f 2e 05 3c 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f3c
100f3d3d:	9f                   	lahf
100f3d3e:	f6 c4 44             	test   ah,0x44
100f3d41:	7b 0a                	jnp    0x100f3d4d
100f3d43:	51                   	push   ecx
100f3d44:	52                   	push   edx
100f3d45:	e8 96 62 02 00       	call   0x10119fe0
100f3d4a:	83 c4 08             	add    esp,0x8
100f3d4d:	51                   	push   ecx
100f3d4e:	8d 45 08             	lea    eax,[ebp+0x8]
100f3d51:	c7 04 24 00 00 80 44 	mov    DWORD PTR [esp],0x44800000
100f3d58:	50                   	push   eax
100f3d59:	56                   	push   esi
100f3d5a:	e8 51 49 02 00       	call   0x101186b0
100f3d5f:	8b f0                	mov    esi,eax
100f3d61:	83 c4 0c             	add    esp,0xc
100f3d64:	85 f6                	test   esi,esi
100f3d66:	0f 85 aa fe ff ff    	jne    0x100f3c16
100f3d6c:	5f                   	pop    edi
100f3d6d:	5b                   	pop    ebx
100f3d6e:	5e                   	pop    esi
100f3d6f:	5d                   	pop    ebp
100f3d70:	c3                   	ret
