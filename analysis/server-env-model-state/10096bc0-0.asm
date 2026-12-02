
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10096bc0 <.text+0x95bc0>:
10096bc0:	55                   	push   ebp
10096bc1:	8b ec                	mov    ebp,esp
10096bc3:	53                   	push   ebx
10096bc4:	56                   	push   esi
10096bc5:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10096bc8:	ba 54 f9 1b 10       	mov    edx,0x101bf954
10096bcd:	57                   	push   edi
10096bce:	8b f9                	mov    edi,ecx
10096bd0:	8b 5e 04             	mov    ebx,DWORD PTR [esi+0x4]
10096bd3:	8b c3                	mov    eax,ebx
10096bd5:	8a 08                	mov    cl,BYTE PTR [eax]
10096bd7:	3a 0a                	cmp    cl,BYTE PTR [edx]
10096bd9:	75 1a                	jne    0x10096bf5
10096bdb:	84 c9                	test   cl,cl
10096bdd:	74 12                	je     0x10096bf1
10096bdf:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
10096be2:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
10096be5:	75 0e                	jne    0x10096bf5
10096be7:	83 c0 02             	add    eax,0x2
10096bea:	83 c2 02             	add    edx,0x2
10096bed:	84 c9                	test   cl,cl
10096bef:	75 e4                	jne    0x10096bd5
10096bf1:	33 c0                	xor    eax,eax
10096bf3:	eb 05                	jmp    0x10096bfa
10096bf5:	1b c0                	sbb    eax,eax
10096bf7:	83 c8 01             	or     eax,0x1
10096bfa:	85 c0                	test   eax,eax
10096bfc:	75 20                	jne    0x10096c1e
10096bfe:	ff 76 08             	push   DWORD PTR [esi+0x8]
10096c01:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10096c07:	83 c4 04             	add    esp,0x4
10096c0a:	89 87 10 01 00 00    	mov    DWORD PTR [edi+0x110],eax
10096c10:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10096c17:	5f                   	pop    edi
10096c18:	5e                   	pop    esi
10096c19:	5b                   	pop    ebx
10096c1a:	5d                   	pop    ebp
10096c1b:	c2 04 00             	ret    0x4
10096c1e:	b9 68 f9 1b 10       	mov    ecx,0x101bf968
10096c23:	8b c3                	mov    eax,ebx
10096c25:	8a 10                	mov    dl,BYTE PTR [eax]
10096c27:	3a 11                	cmp    dl,BYTE PTR [ecx]
10096c29:	75 1a                	jne    0x10096c45
10096c2b:	84 d2                	test   dl,dl
10096c2d:	74 12                	je     0x10096c41
10096c2f:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10096c32:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10096c35:	75 0e                	jne    0x10096c45
10096c37:	83 c0 02             	add    eax,0x2
10096c3a:	83 c1 02             	add    ecx,0x2
10096c3d:	84 d2                	test   dl,dl
10096c3f:	75 e4                	jne    0x10096c25
10096c41:	33 c0                	xor    eax,eax
10096c43:	eb 05                	jmp    0x10096c4a
10096c45:	1b c0                	sbb    eax,eax
10096c47:	83 c8 01             	or     eax,0x1
10096c4a:	85 c0                	test   eax,eax
10096c4c:	75 20                	jne    0x10096c6e
10096c4e:	ff 76 08             	push   DWORD PTR [esi+0x8]
10096c51:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10096c57:	83 c4 04             	add    esp,0x4
10096c5a:	89 87 14 01 00 00    	mov    DWORD PTR [edi+0x114],eax
10096c60:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10096c67:	5f                   	pop    edi
10096c68:	5e                   	pop    esi
10096c69:	5b                   	pop    ebx
10096c6a:	5d                   	pop    ebp
10096c6b:	c2 04 00             	ret    0x4
10096c6e:	b9 7c f9 1b 10       	mov    ecx,0x101bf97c
10096c73:	8b c3                	mov    eax,ebx
10096c75:	8a 10                	mov    dl,BYTE PTR [eax]
10096c77:	3a 11                	cmp    dl,BYTE PTR [ecx]
10096c79:	75 1a                	jne    0x10096c95
10096c7b:	84 d2                	test   dl,dl
10096c7d:	74 12                	je     0x10096c91
10096c7f:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10096c82:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10096c85:	75 0e                	jne    0x10096c95
10096c87:	83 c0 02             	add    eax,0x2
10096c8a:	83 c1 02             	add    ecx,0x2
10096c8d:	84 d2                	test   dl,dl
10096c8f:	75 e4                	jne    0x10096c75
10096c91:	33 c0                	xor    eax,eax
10096c93:	eb 05                	jmp    0x10096c9a
10096c95:	1b c0                	sbb    eax,eax
10096c97:	83 c8 01             	or     eax,0x1
10096c9a:	85 c0                	test   eax,eax
10096c9c:	75 1f                	jne    0x10096cbd
10096c9e:	ff 76 08             	push   DWORD PTR [esi+0x8]
10096ca1:	e8 b8 48 0d 00       	call   0x1016b55e
10096ca6:	83 c4 04             	add    esp,0x4
10096ca9:	89 87 18 01 00 00    	mov    DWORD PTR [edi+0x118],eax
10096caf:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10096cb6:	5f                   	pop    edi
10096cb7:	5e                   	pop    esi
10096cb8:	5b                   	pop    ebx
10096cb9:	5d                   	pop    ebp
10096cba:	c2 04 00             	ret    0x4
10096cbd:	68 8c f9 1b 10       	push   0x101bf98c
10096cc2:	53                   	push   ebx
10096cc3:	e8 d8 3e f7 ff       	call   0x1000aba0
10096cc8:	83 c4 08             	add    esp,0x8
10096ccb:	85 c0                	test   eax,eax
10096ccd:	74 1f                	je     0x10096cee
10096ccf:	ff 76 08             	push   DWORD PTR [esi+0x8]
10096cd2:	e8 87 48 0d 00       	call   0x1016b55e
10096cd7:	83 c4 04             	add    esp,0x4
10096cda:	89 87 1c 01 00 00    	mov    DWORD PTR [edi+0x11c],eax
10096ce0:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10096ce7:	5f                   	pop    edi
10096ce8:	5e                   	pop    esi
10096ce9:	5b                   	pop    ebx
10096cea:	5d                   	pop    ebp
10096ceb:	c2 04 00             	ret    0x4
10096cee:	68 54 11 1c 10       	push   0x101c1154
10096cf3:	53                   	push   ebx
10096cf4:	e8 a7 3e f7 ff       	call   0x1000aba0
10096cf9:	83 c4 08             	add    esp,0x8
10096cfc:	85 c0                	test   eax,eax
10096cfe:	74 1f                	je     0x10096d1f
10096d00:	ff 76 08             	push   DWORD PTR [esi+0x8]
10096d03:	e8 56 48 0d 00       	call   0x1016b55e
10096d08:	83 c4 04             	add    esp,0x4
10096d0b:	89 87 04 01 00 00    	mov    DWORD PTR [edi+0x104],eax
10096d11:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10096d18:	5f                   	pop    edi
10096d19:	5e                   	pop    esi
10096d1a:	5b                   	pop    ebx
10096d1b:	5d                   	pop    ebp
10096d1c:	c2 04 00             	ret    0x4
10096d1f:	56                   	push   esi
10096d20:	8b cf                	mov    ecx,edi
10096d22:	e8 99 b6 06 00       	call   0x101023c0
10096d27:	5f                   	pop    edi
10096d28:	5e                   	pop    esi
10096d29:	5b                   	pop    ebx
10096d2a:	5d                   	pop    ebp
10096d2b:	c2 04 00             	ret    0x4
