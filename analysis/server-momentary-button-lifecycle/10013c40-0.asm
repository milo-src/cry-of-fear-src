
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10013c40 <.text+0x12c40>:
10013c40:	55                   	push   ebp
10013c41:	8b ec                	mov    ebp,esp
10013c43:	53                   	push   ebx
10013c44:	56                   	push   esi
10013c45:	57                   	push   edi
10013c46:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10013c49:	8b d9                	mov    ebx,ecx
10013c4b:	ba a0 5b 1a 10       	mov    edx,0x101a5ba0
10013c50:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
10013c53:	8b c6                	mov    eax,esi
10013c55:	8a 08                	mov    cl,BYTE PTR [eax]
10013c57:	3a 0a                	cmp    cl,BYTE PTR [edx]
10013c59:	75 1a                	jne    0x10013c75
10013c5b:	84 c9                	test   cl,cl
10013c5d:	74 12                	je     0x10013c71
10013c5f:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
10013c62:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
10013c65:	75 0e                	jne    0x10013c75
10013c67:	83 c0 02             	add    eax,0x2
10013c6a:	83 c2 02             	add    edx,0x2
10013c6d:	84 c9                	test   cl,cl
10013c6f:	75 e4                	jne    0x10013c55
10013c71:	33 c0                	xor    eax,eax
10013c73:	eb 05                	jmp    0x10013c7a
10013c75:	1b c0                	sbb    eax,eax
10013c77:	83 c8 01             	or     eax,0x1
10013c7a:	85 c0                	test   eax,eax
10013c7c:	75 1f                	jne    0x10013c9d
10013c7e:	ff 77 08             	push   DWORD PTR [edi+0x8]
10013c81:	e8 66 b9 15 00       	call   0x1016f5ec
10013c86:	83 c4 04             	add    esp,0x4
10013c89:	d9 9b 88 01 00 00    	fstp   DWORD PTR [ebx+0x188]
10013c8f:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10013c96:	5f                   	pop    edi
10013c97:	5e                   	pop    esi
10013c98:	5b                   	pop    ebx
10013c99:	5d                   	pop    ebp
10013c9a:	c2 04 00             	ret    0x4
10013c9d:	b9 08 40 1a 10       	mov    ecx,0x101a4008
10013ca2:	8b c6                	mov    eax,esi
10013ca4:	8a 10                	mov    dl,BYTE PTR [eax]
10013ca6:	3a 11                	cmp    dl,BYTE PTR [ecx]
10013ca8:	75 1a                	jne    0x10013cc4
10013caa:	84 d2                	test   dl,dl
10013cac:	74 12                	je     0x10013cc0
10013cae:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10013cb1:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10013cb4:	75 0e                	jne    0x10013cc4
10013cb6:	83 c0 02             	add    eax,0x2
10013cb9:	83 c1 02             	add    ecx,0x2
10013cbc:	84 d2                	test   dl,dl
10013cbe:	75 e4                	jne    0x10013ca4
10013cc0:	33 c0                	xor    eax,eax
10013cc2:	eb 05                	jmp    0x10013cc9
10013cc4:	1b c0                	sbb    eax,eax
10013cc6:	83 c8 01             	or     eax,0x1
10013cc9:	85 c0                	test   eax,eax
10013ccb:	75 1f                	jne    0x10013cec
10013ccd:	ff 77 08             	push   DWORD PTR [edi+0x8]
10013cd0:	e8 89 78 15 00       	call   0x1016b55e
10013cd5:	83 c4 04             	add    esp,0x4
10013cd8:	89 83 a4 01 00 00    	mov    DWORD PTR [ebx+0x1a4],eax
10013cde:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10013ce5:	5f                   	pop    edi
10013ce6:	5e                   	pop    esi
10013ce7:	5b                   	pop    ebx
10013ce8:	5d                   	pop    ebp
10013ce9:	c2 04 00             	ret    0x4
10013cec:	b8 10 40 1a 10       	mov    eax,0x101a4010
10013cf1:	8a 0e                	mov    cl,BYTE PTR [esi]
10013cf3:	3a 08                	cmp    cl,BYTE PTR [eax]
10013cf5:	75 1a                	jne    0x10013d11
10013cf7:	84 c9                	test   cl,cl
10013cf9:	74 12                	je     0x10013d0d
10013cfb:	8a 4e 01             	mov    cl,BYTE PTR [esi+0x1]
10013cfe:	3a 48 01             	cmp    cl,BYTE PTR [eax+0x1]
10013d01:	75 0e                	jne    0x10013d11
10013d03:	83 c6 02             	add    esi,0x2
10013d06:	83 c0 02             	add    eax,0x2
10013d09:	84 c9                	test   cl,cl
10013d0b:	75 e4                	jne    0x10013cf1
10013d0d:	33 c0                	xor    eax,eax
10013d0f:	eb 05                	jmp    0x10013d16
10013d11:	1b c0                	sbb    eax,eax
10013d13:	83 c8 01             	or     eax,0x1
10013d16:	85 c0                	test   eax,eax
10013d18:	75 20                	jne    0x10013d3a
10013d1a:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10013d1d:	ff 77 08             	push   DWORD PTR [edi+0x8]
10013d20:	83 c0 44             	add    eax,0x44
10013d23:	50                   	push   eax
10013d24:	e8 97 69 10 00       	call   0x1011a6c0
10013d29:	83 c4 08             	add    esp,0x8
10013d2c:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10013d33:	5f                   	pop    edi
10013d34:	5e                   	pop    esi
10013d35:	5b                   	pop    ebx
10013d36:	5d                   	pop    ebp
10013d37:	c2 04 00             	ret    0x4
10013d3a:	57                   	push   edi
10013d3b:	8b cb                	mov    ecx,ebx
10013d3d:	e8 3e e7 0e 00       	call   0x10102480
10013d42:	5f                   	pop    edi
10013d43:	5e                   	pop    esi
10013d44:	5b                   	pop    ebx
10013d45:	5d                   	pop    ebp
10013d46:	c2 04 00             	ret    0x4
