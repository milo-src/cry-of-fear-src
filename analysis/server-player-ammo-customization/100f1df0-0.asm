
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f1df0 <.text+0xf0df0>:
100f1df0:	55                   	push   ebp
100f1df1:	8b ec                	mov    ebp,esp
100f1df3:	83 ec 0c             	sub    esp,0xc
100f1df6:	53                   	push   ebx
100f1df7:	8b c1                	mov    eax,ecx
100f1df9:	b9 06 00 00 00       	mov    ecx,0x6
100f1dfe:	56                   	push   esi
100f1dff:	57                   	push   edi
100f1e00:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
100f1e03:	33 ff                	xor    edi,edi
100f1e05:	05 14 25 00 00       	add    eax,0x2514
100f1e0a:	89 4d f8             	mov    DWORD PTR [ebp-0x8],ecx
100f1e0d:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100f1e10:	8b 30                	mov    esi,DWORD PTR [eax]
100f1e12:	85 f6                	test   esi,esi
100f1e14:	74 59                	je     0x100f1e6f
100f1e16:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100f1e1b:	8b 98 98 00 00 00    	mov    ebx,DWORD PTR [eax+0x98]
100f1e21:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100f1e24:	b9 e4 9a 1a 10       	mov    ecx,0x101a9ae4
100f1e29:	8b 00                	mov    eax,DWORD PTR [eax]
100f1e2b:	03 c3                	add    eax,ebx
100f1e2d:	0f 1f 00             	nop    DWORD PTR [eax]
100f1e30:	8a 10                	mov    dl,BYTE PTR [eax]
100f1e32:	3a 11                	cmp    dl,BYTE PTR [ecx]
100f1e34:	75 1a                	jne    0x100f1e50
100f1e36:	84 d2                	test   dl,dl
100f1e38:	74 12                	je     0x100f1e4c
100f1e3a:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100f1e3d:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100f1e40:	75 0e                	jne    0x100f1e50
100f1e42:	83 c0 02             	add    eax,0x2
100f1e45:	83 c1 02             	add    ecx,0x2
100f1e48:	84 d2                	test   dl,dl
100f1e4a:	75 e4                	jne    0x100f1e30
100f1e4c:	33 c9                	xor    ecx,ecx
100f1e4e:	eb 05                	jmp    0x100f1e55
100f1e50:	1b c9                	sbb    ecx,ecx
100f1e52:	83 c9 01             	or     ecx,0x1
100f1e55:	8b b6 64 01 00 00    	mov    esi,DWORD PTR [esi+0x164]
100f1e5b:	8d 47 01             	lea    eax,[edi+0x1]
100f1e5e:	85 c9                	test   ecx,ecx
100f1e60:	0f 44 c7             	cmove  eax,edi
100f1e63:	8b f8                	mov    edi,eax
100f1e65:	85 f6                	test   esi,esi
100f1e67:	75 b8                	jne    0x100f1e21
100f1e69:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
100f1e6c:	8b 4d f8             	mov    ecx,DWORD PTR [ebp-0x8]
100f1e6f:	83 c0 04             	add    eax,0x4
100f1e72:	83 e9 01             	sub    ecx,0x1
100f1e75:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100f1e78:	89 4d f8             	mov    DWORD PTR [ebp-0x8],ecx
100f1e7b:	75 93                	jne    0x100f1e10
100f1e7d:	85 ff                	test   edi,edi
100f1e7f:	74 2e                	je     0x100f1eaf
100f1e81:	57                   	push   edi
100f1e82:	6a 01                	push   0x1
100f1e84:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100f1e8a:	8b 75 f4             	mov    esi,DWORD PTR [ebp-0xc]
100f1e8d:	83 c4 08             	add    esp,0x8
100f1e90:	8b b4 86 14 25 00 00 	mov    esi,DWORD PTR [esi+eax*4+0x2514]
100f1e97:	85 f6                	test   esi,esi
100f1e99:	74 14                	je     0x100f1eaf
100f1e9b:	8b 06                	mov    eax,DWORD PTR [esi]
100f1e9d:	8b ce                	mov    ecx,esi
100f1e9f:	ff 90 44 01 00 00    	call   DWORD PTR [eax+0x144]
100f1ea5:	8b 06                	mov    eax,DWORD PTR [esi]
100f1ea7:	8b ce                	mov    ecx,esi
100f1ea9:	ff 90 50 01 00 00    	call   DWORD PTR [eax+0x150]
100f1eaf:	5f                   	pop    edi
100f1eb0:	5e                   	pop    esi
100f1eb1:	5b                   	pop    ebx
100f1eb2:	8b e5                	mov    esp,ebp
100f1eb4:	5d                   	pop    ebp
100f1eb5:	c3                   	ret
