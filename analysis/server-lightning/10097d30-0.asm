
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10097d30 <.text+0x96d30>:
10097d30:	55                   	push   ebp
10097d31:	8b ec                	mov    ebp,esp
10097d33:	53                   	push   ebx
10097d34:	56                   	push   esi
10097d35:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10097d38:	8b d9                	mov    ebx,ecx
10097d3a:	57                   	push   edi
10097d3b:	ba 84 0e 1c 10       	mov    edx,0x101c0e84
10097d40:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
10097d43:	8b c7                	mov    eax,edi
10097d45:	8a 08                	mov    cl,BYTE PTR [eax]
10097d47:	3a 0a                	cmp    cl,BYTE PTR [edx]
10097d49:	75 1a                	jne    0x10097d65
10097d4b:	84 c9                	test   cl,cl
10097d4d:	74 12                	je     0x10097d61
10097d4f:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
10097d52:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
10097d55:	75 0e                	jne    0x10097d65
10097d57:	83 c0 02             	add    eax,0x2
10097d5a:	83 c2 02             	add    edx,0x2
10097d5d:	84 c9                	test   cl,cl
10097d5f:	75 e4                	jne    0x10097d45
10097d61:	33 c0                	xor    eax,eax
10097d63:	eb 05                	jmp    0x10097d6a
10097d65:	1b c0                	sbb    eax,eax
10097d67:	83 c8 01             	or     eax,0x1
10097d6a:	85 c0                	test   eax,eax
10097d6c:	75 20                	jne    0x10097d8e
10097d6e:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097d71:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10097d77:	83 c4 04             	add    esp,0x4
10097d7a:	89 83 e0 00 00 00    	mov    DWORD PTR [ebx+0xe0],eax
10097d80:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097d87:	5f                   	pop    edi
10097d88:	5e                   	pop    esi
10097d89:	5b                   	pop    ebx
10097d8a:	5d                   	pop    ebp
10097d8b:	c2 04 00             	ret    0x4
10097d8e:	b9 94 0e 1c 10       	mov    ecx,0x101c0e94
10097d93:	8b c7                	mov    eax,edi
10097d95:	8a 10                	mov    dl,BYTE PTR [eax]
10097d97:	3a 11                	cmp    dl,BYTE PTR [ecx]
10097d99:	75 1a                	jne    0x10097db5
10097d9b:	84 d2                	test   dl,dl
10097d9d:	74 12                	je     0x10097db1
10097d9f:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10097da2:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10097da5:	75 0e                	jne    0x10097db5
10097da7:	83 c0 02             	add    eax,0x2
10097daa:	83 c1 02             	add    ecx,0x2
10097dad:	84 d2                	test   dl,dl
10097daf:	75 e4                	jne    0x10097d95
10097db1:	33 c0                	xor    eax,eax
10097db3:	eb 05                	jmp    0x10097dba
10097db5:	1b c0                	sbb    eax,eax
10097db7:	83 c8 01             	or     eax,0x1
10097dba:	85 c0                	test   eax,eax
10097dbc:	75 20                	jne    0x10097dde
10097dbe:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097dc1:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10097dc7:	83 c4 04             	add    esp,0x4
10097dca:	89 83 e4 00 00 00    	mov    DWORD PTR [ebx+0xe4],eax
10097dd0:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097dd7:	5f                   	pop    edi
10097dd8:	5e                   	pop    esi
10097dd9:	5b                   	pop    ebx
10097dda:	5d                   	pop    ebp
10097ddb:	c2 04 00             	ret    0x4
10097dde:	b9 a4 0e 1c 10       	mov    ecx,0x101c0ea4
10097de3:	8b c7                	mov    eax,edi
10097de5:	8a 10                	mov    dl,BYTE PTR [eax]
10097de7:	3a 11                	cmp    dl,BYTE PTR [ecx]
10097de9:	75 1a                	jne    0x10097e05
10097deb:	84 d2                	test   dl,dl
10097ded:	74 12                	je     0x10097e01
10097def:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10097df2:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10097df5:	75 0e                	jne    0x10097e05
10097df7:	83 c0 02             	add    eax,0x2
10097dfa:	83 c1 02             	add    ecx,0x2
10097dfd:	84 d2                	test   dl,dl
10097dff:	75 e4                	jne    0x10097de5
10097e01:	33 c0                	xor    eax,eax
10097e03:	eb 05                	jmp    0x10097e0a
10097e05:	1b c0                	sbb    eax,eax
10097e07:	83 c8 01             	or     eax,0x1
10097e0a:	85 c0                	test   eax,eax
10097e0c:	75 1f                	jne    0x10097e2d
10097e0e:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097e11:	e8 d6 77 0d 00       	call   0x1016f5ec
10097e16:	83 c4 04             	add    esp,0x4
10097e19:	d9 9b e8 00 00 00    	fstp   DWORD PTR [ebx+0xe8]
10097e1f:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097e26:	5f                   	pop    edi
10097e27:	5e                   	pop    esi
10097e28:	5b                   	pop    ebx
10097e29:	5d                   	pop    ebp
10097e2a:	c2 04 00             	ret    0x4
10097e2d:	68 ac 0e 1c 10       	push   0x101c0eac
10097e32:	57                   	push   edi
10097e33:	e8 68 2d f7 ff       	call   0x1000aba0
10097e38:	83 c4 08             	add    esp,0x8
10097e3b:	85 c0                	test   eax,eax
10097e3d:	74 1f                	je     0x10097e5e
10097e3f:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097e42:	e8 17 37 0d 00       	call   0x1016b55e
10097e47:	83 c4 04             	add    esp,0x4
10097e4a:	89 83 ec 00 00 00    	mov    DWORD PTR [ebx+0xec],eax
10097e50:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097e57:	5f                   	pop    edi
10097e58:	5e                   	pop    esi
10097e59:	5b                   	pop    ebx
10097e5a:	5d                   	pop    ebp
10097e5b:	c2 04 00             	ret    0x4
10097e5e:	68 b8 0e 1c 10       	push   0x101c0eb8
10097e63:	57                   	push   edi
10097e64:	e8 37 2d f7 ff       	call   0x1000aba0
10097e69:	83 c4 08             	add    esp,0x8
10097e6c:	85 c0                	test   eax,eax
10097e6e:	74 1f                	je     0x10097e8f
10097e70:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097e73:	e8 e6 36 0d 00       	call   0x1016b55e
10097e78:	83 c4 04             	add    esp,0x4
10097e7b:	89 83 f0 00 00 00    	mov    DWORD PTR [ebx+0xf0],eax
10097e81:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097e88:	5f                   	pop    edi
10097e89:	5e                   	pop    esi
10097e8a:	5b                   	pop    ebx
10097e8b:	5d                   	pop    ebp
10097e8c:	c2 04 00             	ret    0x4
10097e8f:	68 c8 0e 1c 10       	push   0x101c0ec8
10097e94:	57                   	push   edi
10097e95:	e8 06 2d f7 ff       	call   0x1000aba0
10097e9a:	83 c4 08             	add    esp,0x8
10097e9d:	85 c0                	test   eax,eax
10097e9f:	74 1f                	je     0x10097ec0
10097ea1:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097ea4:	e8 b5 36 0d 00       	call   0x1016b55e
10097ea9:	83 c4 04             	add    esp,0x4
10097eac:	89 83 f8 00 00 00    	mov    DWORD PTR [ebx+0xf8],eax
10097eb2:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097eb9:	5f                   	pop    edi
10097eba:	5e                   	pop    esi
10097ebb:	5b                   	pop    ebx
10097ebc:	5d                   	pop    ebp
10097ebd:	c2 04 00             	ret    0x4
10097ec0:	68 d8 0e 1c 10       	push   0x101c0ed8
10097ec5:	57                   	push   edi
10097ec6:	e8 d5 2c f7 ff       	call   0x1000aba0
10097ecb:	83 c4 08             	add    esp,0x8
10097ece:	85 c0                	test   eax,eax
10097ed0:	74 1f                	je     0x10097ef1
10097ed2:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097ed5:	e8 12 77 0d 00       	call   0x1016f5ec
10097eda:	83 c4 04             	add    esp,0x4
10097edd:	d9 9b fc 00 00 00    	fstp   DWORD PTR [ebx+0xfc]
10097ee3:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097eea:	5f                   	pop    edi
10097eeb:	5e                   	pop    esi
10097eec:	5b                   	pop    ebx
10097eed:	5d                   	pop    ebp
10097eee:	c2 04 00             	ret    0x4
10097ef1:	68 e4 0e 1c 10       	push   0x101c0ee4
10097ef6:	57                   	push   edi
10097ef7:	e8 a4 2c f7 ff       	call   0x1000aba0
10097efc:	83 c4 08             	add    esp,0x8
10097eff:	85 c0                	test   eax,eax
10097f01:	74 20                	je     0x10097f23
10097f03:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097f06:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10097f0c:	83 c4 04             	add    esp,0x4
10097f0f:	89 83 04 01 00 00    	mov    DWORD PTR [ebx+0x104],eax
10097f15:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097f1c:	5f                   	pop    edi
10097f1d:	5e                   	pop    esi
10097f1e:	5b                   	pop    ebx
10097f1f:	5d                   	pop    ebp
10097f20:	c2 04 00             	ret    0x4
10097f23:	68 ec 0e 1c 10       	push   0x101c0eec
10097f28:	57                   	push   edi
10097f29:	e8 72 2c f7 ff       	call   0x1000aba0
10097f2e:	83 c4 08             	add    esp,0x8
10097f31:	85 c0                	test   eax,eax
10097f33:	74 1f                	je     0x10097f54
10097f35:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097f38:	e8 21 36 0d 00       	call   0x1016b55e
10097f3d:	83 c4 04             	add    esp,0x4
10097f40:	89 83 08 01 00 00    	mov    DWORD PTR [ebx+0x108],eax
10097f46:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097f4d:	5f                   	pop    edi
10097f4e:	5e                   	pop    esi
10097f4f:	5b                   	pop    ebx
10097f50:	5d                   	pop    ebp
10097f51:	c2 04 00             	ret    0x4
10097f54:	68 f8 0e 1c 10       	push   0x101c0ef8
10097f59:	57                   	push   edi
10097f5a:	e8 41 2c f7 ff       	call   0x1000aba0
10097f5f:	83 c4 08             	add    esp,0x8
10097f62:	85 c0                	test   eax,eax
10097f64:	74 1f                	je     0x10097f85
10097f66:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097f69:	e8 7e 76 0d 00       	call   0x1016f5ec
10097f6e:	83 c4 04             	add    esp,0x4
10097f71:	d9 9b 0c 01 00 00    	fstp   DWORD PTR [ebx+0x10c]
10097f77:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097f7e:	5f                   	pop    edi
10097f7f:	5e                   	pop    esi
10097f80:	5b                   	pop    ebx
10097f81:	5d                   	pop    ebp
10097f82:	c2 04 00             	ret    0x4
10097f85:	68 00 0f 1c 10       	push   0x101c0f00
10097f8a:	57                   	push   edi
10097f8b:	e8 10 2c f7 ff       	call   0x1000aba0
10097f90:	83 c4 08             	add    esp,0x8
10097f93:	85 c0                	test   eax,eax
10097f95:	74 2c                	je     0x10097fc3
10097f97:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097f9a:	e8 4d 76 0d 00       	call   0x1016f5ec
10097f9f:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10097fa2:	83 c4 04             	add    esp,0x4
10097fa5:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
10097fa8:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
10097fad:	5f                   	pop    edi
10097fae:	f3 0f 11 80 e4 01 00 	movss  DWORD PTR [eax+0x1e4],xmm0
10097fb5:	00 
10097fb6:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097fbd:	5e                   	pop    esi
10097fbe:	5b                   	pop    ebx
10097fbf:	5d                   	pop    ebp
10097fc0:	c2 04 00             	ret    0x4
10097fc3:	56                   	push   esi
10097fc4:	8b cb                	mov    ecx,ebx
10097fc6:	e8 d5 5b f7 ff       	call   0x1000dba0
10097fcb:	5f                   	pop    edi
10097fcc:	5e                   	pop    esi
10097fcd:	5b                   	pop    ebx
10097fce:	5d                   	pop    ebp
10097fcf:	c2 04 00             	ret    0x4
