
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10108bc0 <.text+0x107bc0>:
10108bc0:	55                   	push   ebp
10108bc1:	8b ec                	mov    ebp,esp
10108bc3:	51                   	push   ecx
10108bc4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10108bc9:	57                   	push   edi
10108bca:	8b f9                	mov    edi,ecx
10108bcc:	f3 0f 10 47 58       	movss  xmm0,DWORD PTR [edi+0x58]
10108bd1:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
10108bd4:	0f 87 9f 01 00 00    	ja     0x10108d79
10108bda:	53                   	push   ebx
10108bdb:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
10108bde:	53                   	push   ebx
10108bdf:	ff b7 7c 01 00 00    	push   DWORD PTR [edi+0x17c]
10108be5:	e8 76 04 01 00       	call   0x10119060
10108bea:	83 c4 08             	add    esp,0x8
10108bed:	85 c0                	test   eax,eax
10108bef:	0f 84 83 01 00 00    	je     0x10108d78
10108bf5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10108bfa:	b9 cc 1e 1e 10       	mov    ecx,0x101e1ecc
10108bff:	56                   	push   esi
10108c00:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
10108c03:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10108c06:	8b 90 98 00 00 00    	mov    edx,DWORD PTR [eax+0x98]
10108c0c:	89 55 08             	mov    DWORD PTR [ebp+0x8],edx
10108c0f:	8b 06                	mov    eax,DWORD PTR [esi]
10108c11:	03 c2                	add    eax,edx
10108c13:	8a 10                	mov    dl,BYTE PTR [eax]
10108c15:	3a 11                	cmp    dl,BYTE PTR [ecx]
10108c17:	75 1a                	jne    0x10108c33
10108c19:	84 d2                	test   dl,dl
10108c1b:	74 12                	je     0x10108c2f
10108c1d:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10108c20:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10108c23:	75 0e                	jne    0x10108c33
10108c25:	83 c0 02             	add    eax,0x2
10108c28:	83 c1 02             	add    ecx,0x2
10108c2b:	84 d2                	test   dl,dl
10108c2d:	75 e4                	jne    0x10108c13
10108c2f:	33 c0                	xor    eax,eax
10108c31:	eb 05                	jmp    0x10108c38
10108c33:	1b c0                	sbb    eax,eax
10108c35:	83 c8 01             	or     eax,0x1
10108c38:	85 c0                	test   eax,eax
10108c3a:	75 61                	jne    0x10108c9d
10108c3c:	8b 86 94 01 00 00    	mov    eax,DWORD PTR [esi+0x194]
10108c42:	85 c0                	test   eax,eax
10108c44:	0f 84 2d 01 00 00    	je     0x10108d77
10108c4a:	8b 80 80 00 00 00    	mov    eax,DWORD PTR [eax+0x80]
10108c50:	b9 30 21 1a 10       	mov    ecx,0x101a2130
10108c55:	03 45 08             	add    eax,DWORD PTR [ebp+0x8]
10108c58:	8a 10                	mov    dl,BYTE PTR [eax]
10108c5a:	3a 11                	cmp    dl,BYTE PTR [ecx]
10108c5c:	75 1a                	jne    0x10108c78
10108c5e:	84 d2                	test   dl,dl
10108c60:	74 12                	je     0x10108c74
10108c62:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10108c65:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10108c68:	75 0e                	jne    0x10108c78
10108c6a:	83 c0 02             	add    eax,0x2
10108c6d:	83 c1 02             	add    ecx,0x2
10108c70:	84 d2                	test   dl,dl
10108c72:	75 e4                	jne    0x10108c58
10108c74:	33 c0                	xor    eax,eax
10108c76:	eb 05                	jmp    0x10108c7d
10108c78:	1b c0                	sbb    eax,eax
10108c7a:	83 c8 01             	or     eax,0x1
10108c7d:	85 c0                	test   eax,eax
10108c7f:	0f 85 f2 00 00 00    	jne    0x10108d77
10108c85:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
10108c88:	f3 0f 10 40 24       	movss  xmm0,DWORD PTR [eax+0x24]
10108c8d:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10108c94:	10 
10108c95:	f3 0f 11 40 24       	movss  DWORD PTR [eax+0x24],xmm0
10108c9a:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
10108c9d:	8b 86 ec 01 00 00    	mov    eax,DWORD PTR [esi+0x1ec]
10108ca3:	85 c0                	test   eax,eax
10108ca5:	74 2a                	je     0x10108cd1
10108ca7:	03 45 08             	add    eax,DWORD PTR [ebp+0x8]
10108caa:	6a 64                	push   0x64
10108cac:	6a 00                	push   0x0
10108cae:	83 ec 08             	sub    esp,0x8
10108cb1:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10108cb8:	3f 
10108cb9:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10108cc0:	50                   	push   eax
10108cc1:	6a 02                	push   0x2
10108cc3:	ff b6 0c 02 00 00    	push   DWORD PTR [esi+0x20c]
10108cc9:	e8 22 3d ff ff       	call   0x100fc9f0
10108cce:	83 c4 1c             	add    esp,0x1c
10108cd1:	53                   	push   ebx
10108cd2:	8d 8f e4 00 00 00    	lea    ecx,[edi+0xe4]
10108cd8:	e8 63 ea f0 ff       	call   0x10017740
10108cdd:	51                   	push   ecx
10108cde:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10108ce5:	8d 8f e4 00 00 00    	lea    ecx,[edi+0xe4]
10108ceb:	6a 03                	push   0x3
10108ced:	e8 9e ea f0 ff       	call   0x10017790
10108cf2:	50                   	push   eax
10108cf3:	8b cf                	mov    ecx,edi
10108cf5:	e8 36 9c ff ff       	call   0x10102930
10108cfa:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10108cfd:	83 b8 d8 01 00 00 00 	cmp    DWORD PTR [eax+0x1d8],0x0
10108d04:	74 2c                	je     0x10108d32
10108d06:	8b 03                	mov    eax,DWORD PTR [ebx]
10108d08:	8b cb                	mov    ecx,ebx
10108d0a:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
10108d10:	85 c0                	test   eax,eax
10108d12:	74 1e                	je     0x10108d32
10108d14:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10108d17:	53                   	push   ebx
10108d18:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
10108d1e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10108d23:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10108d29:	51                   	push   ecx
10108d2a:	e8 51 14 01 00       	call   0x1011a180
10108d2f:	83 c4 08             	add    esp,0x8
10108d32:	f3 0f 10 87 0c 01 00 	movss  xmm0,DWORD PTR [edi+0x10c]
10108d39:	00 
10108d3a:	0f 57 c9             	xorps  xmm1,xmm1
10108d3d:	0f 2f c1             	comiss xmm0,xmm1
10108d40:	8b 07                	mov    eax,DWORD PTR [edi]
10108d42:	51                   	push   ecx
10108d43:	8b cf                	mov    ecx,edi
10108d45:	76 18                	jbe    0x10108d5f
10108d47:	c7 47 78 70 e8 10 10 	mov    DWORD PTR [edi+0x78],0x1010e870
10108d4e:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10108d53:	ff 50 08             	call   DWORD PTR [eax+0x8]
10108d56:	5e                   	pop    esi
10108d57:	5b                   	pop    ebx
10108d58:	5f                   	pop    edi
10108d59:	8b e5                	mov    esp,ebp
10108d5b:	5d                   	pop    ebp
10108d5c:	c2 04 00             	ret    0x4
10108d5f:	c7 47 7c 00 00 00 00 	mov    DWORD PTR [edi+0x7c],0x0
10108d66:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
10108d6d:	ff 50 08             	call   DWORD PTR [eax+0x8]
10108d70:	c7 47 78 e0 28 10 10 	mov    DWORD PTR [edi+0x78],0x101028e0
10108d77:	5e                   	pop    esi
10108d78:	5b                   	pop    ebx
10108d79:	5f                   	pop    edi
10108d7a:	8b e5                	mov    esp,ebp
10108d7c:	5d                   	pop    ebp
10108d7d:	c2 04 00             	ret    0x4
