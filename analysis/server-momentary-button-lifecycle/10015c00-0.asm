
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10015c00 <.text+0x14c00>:
10015c00:	55                   	push   ebp
10015c01:	8b ec                	mov    ebp,esp
10015c03:	53                   	push   ebx
10015c04:	56                   	push   esi
10015c05:	57                   	push   edi
10015c06:	8b 7d 0c             	mov    edi,DWORD PTR [ebp+0xc]
10015c09:	8b d9                	mov    ebx,ecx
10015c0b:	33 f6                	xor    esi,esi
10015c0d:	0f 1f 00             	nop    DWORD PTR [eax]
10015c10:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10015c15:	8b 53 04             	mov    edx,DWORD PTR [ebx+0x4]
10015c18:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10015c1e:	03 82 cc 01 00 00    	add    eax,DWORD PTR [edx+0x1cc]
10015c24:	50                   	push   eax
10015c25:	56                   	push   esi
10015c26:	e8 b5 28 10 00       	call   0x101184e0
10015c2b:	8b f0                	mov    esi,eax
10015c2d:	83 c4 08             	add    esp,0x8
10015c30:	85 f6                	test   esi,esi
10015c32:	74 7e                	je     0x10015cb2
10015c34:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10015c37:	8b 89 0c 02 00 00    	mov    ecx,DWORD PTR [ecx+0x20c]
10015c3d:	85 c9                	test   ecx,ecx
10015c3f:	74 71                	je     0x10015cb2
10015c41:	51                   	push   ecx
10015c42:	ff 15 60 30 22 10    	call   DWORD PTR ds:0x10223060
10015c48:	83 c4 04             	add    esp,0x4
10015c4b:	85 c0                	test   eax,eax
10015c4d:	74 63                	je     0x10015cb2
10015c4f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10015c54:	ba ac 5b 1a 10       	mov    edx,0x101a5bac
10015c59:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10015c5c:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10015c62:	03 01                	add    eax,DWORD PTR [ecx]
10015c64:	8a 08                	mov    cl,BYTE PTR [eax]
10015c66:	3a 0a                	cmp    cl,BYTE PTR [edx]
10015c68:	75 1a                	jne    0x10015c84
10015c6a:	84 c9                	test   cl,cl
10015c6c:	74 12                	je     0x10015c80
10015c6e:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
10015c71:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
10015c74:	75 0e                	jne    0x10015c84
10015c76:	83 c0 02             	add    eax,0x2
10015c79:	83 c2 02             	add    edx,0x2
10015c7c:	84 c9                	test   cl,cl
10015c7e:	75 e4                	jne    0x10015c64
10015c80:	33 c0                	xor    eax,eax
10015c82:	eb 05                	jmp    0x10015c89
10015c84:	1b c0                	sbb    eax,eax
10015c86:	83 c8 01             	or     eax,0x1
10015c89:	85 c0                	test   eax,eax
10015c8b:	75 83                	jne    0x10015c10
10015c8d:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
10015c92:	51                   	push   ecx
10015c93:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10015c98:	8b ce                	mov    ecx,esi
10015c9a:	85 ff                	test   edi,edi
10015c9c:	74 0a                	je     0x10015ca8
10015c9e:	e8 1d 00 00 00       	call   0x10015cc0
10015ca3:	e9 68 ff ff ff       	jmp    0x10015c10
10015ca8:	e8 83 01 00 00       	call   0x10015e30
10015cad:	e9 5e ff ff ff       	jmp    0x10015c10
10015cb2:	5f                   	pop    edi
10015cb3:	5e                   	pop    esi
10015cb4:	5b                   	pop    ebx
10015cb5:	5d                   	pop    ebp
10015cb6:	c2 08 00             	ret    0x8
