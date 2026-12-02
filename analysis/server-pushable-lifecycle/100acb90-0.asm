
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100acb90 <.text+0xabb90>:
100acb90:	55                   	push   ebp
100acb91:	8b ec                	mov    ebp,esp
100acb93:	53                   	push   ebx
100acb94:	56                   	push   esi
100acb95:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100acb98:	8b d9                	mov    ebx,ecx
100acb9a:	57                   	push   edi
100acb9b:	ba 7c b1 1c 10       	mov    edx,0x101cb17c
100acba0:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
100acba3:	8b c7                	mov    eax,edi
100acba5:	8a 08                	mov    cl,BYTE PTR [eax]
100acba7:	3a 0a                	cmp    cl,BYTE PTR [edx]
100acba9:	75 1a                	jne    0x100acbc5
100acbab:	84 c9                	test   cl,cl
100acbad:	74 12                	je     0x100acbc1
100acbaf:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
100acbb2:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
100acbb5:	75 0e                	jne    0x100acbc5
100acbb7:	83 c0 02             	add    eax,0x2
100acbba:	83 c2 02             	add    edx,0x2
100acbbd:	84 c9                	test   cl,cl
100acbbf:	75 e4                	jne    0x100acba5
100acbc1:	33 c0                	xor    eax,eax
100acbc3:	eb 05                	jmp    0x100acbca
100acbc5:	1b c0                	sbb    eax,eax
100acbc7:	83 c8 01             	or     eax,0x1
100acbca:	85 c0                	test   eax,eax
100acbcc:	75 54                	jne    0x100acc22
100acbce:	68 88 b1 1c 10       	push   0x101cb188
100acbd3:	ff 76 08             	push   DWORD PTR [esi+0x8]
100acbd6:	e8 e0 f0 0c 00       	call   0x1017bcbb
100acbdb:	83 c4 08             	add    esp,0x8
100acbde:	85 c0                	test   eax,eax
100acbe0:	75 18                	jne    0x100acbfa
100acbe2:	c7 83 f0 00 00 00 01 	mov    DWORD PTR [ebx+0xf0],0x1
100acbe9:	00 00 00 
100acbec:	5f                   	pop    edi
100acbed:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100acbf4:	5e                   	pop    esi
100acbf5:	5b                   	pop    ebx
100acbf6:	5d                   	pop    ebp
100acbf7:	c2 04 00             	ret    0x4
100acbfa:	68 94 b1 1c 10       	push   0x101cb194
100acbff:	ff 76 08             	push   DWORD PTR [esi+0x8]
100acc02:	e8 b4 f0 0c 00       	call   0x1017bcbb
100acc07:	83 c4 08             	add    esp,0x8
100acc0a:	c7 83 f0 00 00 00 00 	mov    DWORD PTR [ebx+0xf0],0x0
100acc11:	00 00 00 
100acc14:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100acc1b:	5f                   	pop    edi
100acc1c:	5e                   	pop    esi
100acc1d:	5b                   	pop    ebx
100acc1e:	5d                   	pop    ebp
100acc1f:	c2 04 00             	ret    0x4
100acc22:	b9 9c b1 1c 10       	mov    ecx,0x101cb19c
100acc27:	8b c7                	mov    eax,edi
100acc29:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
100acc30:	8a 10                	mov    dl,BYTE PTR [eax]
100acc32:	3a 11                	cmp    dl,BYTE PTR [ecx]
100acc34:	75 1a                	jne    0x100acc50
100acc36:	84 d2                	test   dl,dl
100acc38:	74 12                	je     0x100acc4c
100acc3a:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100acc3d:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100acc40:	75 0e                	jne    0x100acc50
100acc42:	83 c0 02             	add    eax,0x2
100acc45:	83 c1 02             	add    ecx,0x2
100acc48:	84 d2                	test   dl,dl
100acc4a:	75 e4                	jne    0x100acc30
100acc4c:	33 c0                	xor    eax,eax
100acc4e:	eb 05                	jmp    0x100acc55
100acc50:	1b c0                	sbb    eax,eax
100acc52:	83 c8 01             	or     eax,0x1
100acc55:	85 c0                	test   eax,eax
100acc57:	75 2a                	jne    0x100acc83
100acc59:	ff 76 08             	push   DWORD PTR [esi+0x8]
100acc5c:	e8 fd e8 0b 00       	call   0x1016b55e
100acc61:	83 c4 04             	add    esp,0x4
100acc64:	b9 01 00 00 00       	mov    ecx,0x1
100acc69:	83 f8 09             	cmp    eax,0x9
100acc6c:	0f 46 c8             	cmovbe ecx,eax
100acc6f:	89 8b ec 00 00 00    	mov    DWORD PTR [ebx+0xec],ecx
100acc75:	5f                   	pop    edi
100acc76:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100acc7d:	5e                   	pop    esi
100acc7e:	5b                   	pop    ebx
100acc7f:	5d                   	pop    ebp
100acc80:	c2 04 00             	ret    0x4
100acc83:	b9 a8 b1 1c 10       	mov    ecx,0x101cb1a8
100acc88:	8b c7                	mov    eax,edi
100acc8a:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
100acc90:	8a 10                	mov    dl,BYTE PTR [eax]
100acc92:	3a 11                	cmp    dl,BYTE PTR [ecx]
100acc94:	75 1a                	jne    0x100accb0
100acc96:	84 d2                	test   dl,dl
100acc98:	74 12                	je     0x100accac
100acc9a:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100acc9d:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100acca0:	75 0e                	jne    0x100accb0
100acca2:	83 c0 02             	add    eax,0x2
100acca5:	83 c1 02             	add    ecx,0x2
100acca8:	84 d2                	test   dl,dl
100accaa:	75 e4                	jne    0x100acc90
100accac:	33 c0                	xor    eax,eax
100accae:	eb 05                	jmp    0x100accb5
100accb0:	1b c0                	sbb    eax,eax
100accb2:	83 c8 01             	or     eax,0x1
100accb5:	85 c0                	test   eax,eax
100accb7:	0f 84 2f ff ff ff    	je     0x100acbec
100accbd:	68 b4 b1 1c 10       	push   0x101cb1b4
100accc2:	57                   	push   edi
100accc3:	e8 d8 de f5 ff       	call   0x1000aba0
100accc8:	83 c4 08             	add    esp,0x8
100acccb:	85 c0                	test   eax,eax
100acccd:	0f 85 19 ff ff ff    	jne    0x100acbec
100accd3:	68 bc b1 1c 10       	push   0x101cb1bc
100accd8:	57                   	push   edi
100accd9:	e8 c2 de f5 ff       	call   0x1000aba0
100accde:	83 c4 08             	add    esp,0x8
100acce1:	85 c0                	test   eax,eax
100acce3:	74 20                	je     0x100acd05
100acce5:	ff 76 08             	push   DWORD PTR [esi+0x8]
100acce8:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
100accee:	83 c4 04             	add    esp,0x4
100accf1:	89 83 fc 00 00 00    	mov    DWORD PTR [ebx+0xfc],eax
100accf7:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100accfe:	5f                   	pop    edi
100accff:	5e                   	pop    esi
100acd00:	5b                   	pop    ebx
100acd01:	5d                   	pop    ebp
100acd02:	c2 04 00             	ret    0x4
100acd05:	68 c8 b1 1c 10       	push   0x101cb1c8
100acd0a:	57                   	push   edi
100acd0b:	e8 90 de f5 ff       	call   0x1000aba0
100acd10:	83 c4 08             	add    esp,0x8
100acd13:	85 c0                	test   eax,eax
100acd15:	74 42                	je     0x100acd59
100acd17:	ff 76 08             	push   DWORD PTR [esi+0x8]
100acd1a:	e8 3f e8 0b 00       	call   0x1016b55e
100acd1f:	83 c4 04             	add    esp,0x4
100acd22:	85 c0                	test   eax,eax
100acd24:	0f 8e c2 fe ff ff    	jle    0x100acbec
100acd2a:	83 f8 19             	cmp    eax,0x19
100acd2d:	0f 83 b9 fe ff ff    	jae    0x100acbec
100acd33:	8b 0c 85 b8 44 21 10 	mov    ecx,DWORD PTR [eax*4+0x102144b8]
100acd3a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100acd3f:	5f                   	pop    edi
100acd40:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
100acd46:	89 8b 00 01 00 00    	mov    DWORD PTR [ebx+0x100],ecx
100acd4c:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100acd53:	5e                   	pop    esi
100acd54:	5b                   	pop    ebx
100acd55:	5d                   	pop    ebp
100acd56:	c2 04 00             	ret    0x4
100acd59:	68 d4 b1 1c 10       	push   0x101cb1d4
100acd5e:	57                   	push   edi
100acd5f:	e8 3c de f5 ff       	call   0x1000aba0
100acd64:	83 c4 08             	add    esp,0x8
100acd67:	85 c0                	test   eax,eax
100acd69:	74 22                	je     0x100acd8d
100acd6b:	ff 76 08             	push   DWORD PTR [esi+0x8]
100acd6e:	e8 eb e7 0b 00       	call   0x1016b55e
100acd73:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100acd76:	83 c4 04             	add    esp,0x4
100acd79:	5f                   	pop    edi
100acd7a:	89 81 88 01 00 00    	mov    DWORD PTR [ecx+0x188],eax
100acd80:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100acd87:	5e                   	pop    esi
100acd88:	5b                   	pop    ebx
100acd89:	5d                   	pop    ebp
100acd8a:	c2 04 00             	ret    0x4
100acd8d:	68 e8 b1 1c 10       	push   0x101cb1e8
100acd92:	57                   	push   edi
100acd93:	e8 08 de f5 ff       	call   0x1000aba0
100acd98:	83 c4 08             	add    esp,0x8
100acd9b:	85 c0                	test   eax,eax
100acd9d:	0f 85 49 fe ff ff    	jne    0x100acbec
100acda3:	68 ec b1 1c 10       	push   0x101cb1ec
100acda8:	57                   	push   edi
100acda9:	e8 f2 dd f5 ff       	call   0x1000aba0
100acdae:	83 c4 08             	add    esp,0x8
100acdb1:	85 c0                	test   eax,eax
100acdb3:	74 1f                	je     0x100acdd4
100acdb5:	ff 76 08             	push   DWORD PTR [esi+0x8]
100acdb8:	e8 a1 e7 0b 00       	call   0x1016b55e
100acdbd:	83 c4 04             	add    esp,0x4
100acdc0:	89 83 04 01 00 00    	mov    DWORD PTR [ebx+0x104],eax
100acdc6:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100acdcd:	5f                   	pop    edi
100acdce:	5e                   	pop    esi
100acdcf:	5b                   	pop    ebx
100acdd0:	5d                   	pop    ebp
100acdd1:	c2 04 00             	ret    0x4
100acdd4:	68 f4 b1 1c 10       	push   0x101cb1f4
100acdd9:	57                   	push   edi
100acdda:	e8 c1 dd f5 ff       	call   0x1000aba0
100acddf:	83 c4 08             	add    esp,0x8
100acde2:	85 c0                	test   eax,eax
100acde4:	74 20                	je     0x100ace06
100acde6:	ff 76 08             	push   DWORD PTR [esi+0x8]
100acde9:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
100acdef:	83 c4 04             	add    esp,0x4
100acdf2:	89 83 18 01 00 00    	mov    DWORD PTR [ebx+0x118],eax
100acdf8:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100acdff:	5f                   	pop    edi
100ace00:	5e                   	pop    esi
100ace01:	5b                   	pop    ebx
100ace02:	5d                   	pop    ebp
100ace03:	c2 04 00             	ret    0x4
100ace06:	68 fc b1 1c 10       	push   0x101cb1fc
100ace0b:	57                   	push   edi
100ace0c:	e8 8f dd f5 ff       	call   0x1000aba0
100ace11:	83 c4 08             	add    esp,0x8
100ace14:	85 c0                	test   eax,eax
100ace16:	74 1f                	je     0x100ace37
100ace18:	ff 76 08             	push   DWORD PTR [esi+0x8]
100ace1b:	e8 3e e7 0b 00       	call   0x1016b55e
100ace20:	83 c4 04             	add    esp,0x4
100ace23:	89 83 14 01 00 00    	mov    DWORD PTR [ebx+0x114],eax
100ace29:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100ace30:	5f                   	pop    edi
100ace31:	5e                   	pop    esi
100ace32:	5b                   	pop    ebx
100ace33:	5d                   	pop    ebp
100ace34:	c2 04 00             	ret    0x4
100ace37:	56                   	push   esi
100ace38:	8b cb                	mov    ecx,ebx
100ace3a:	e8 81 55 05 00       	call   0x101023c0
100ace3f:	5f                   	pop    edi
100ace40:	5e                   	pop    esi
100ace41:	5b                   	pop    ebx
100ace42:	5d                   	pop    ebp
100ace43:	c2 04 00             	ret    0x4
