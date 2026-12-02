
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010b9c0 <.text+0x10a9c0>:
1010b9c0:	55                   	push   ebp
1010b9c1:	8b ec                	mov    ebp,esp
1010b9c3:	53                   	push   ebx
1010b9c4:	56                   	push   esi
1010b9c5:	57                   	push   edi
1010b9c6:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1010b9c9:	8b cf                	mov    ecx,edi
1010b9cb:	8b 07                	mov    eax,DWORD PTR [edi]
1010b9cd:	ff 50 40             	call   DWORD PTR [eax+0x40]
1010b9d0:	84 c0                	test   al,al
1010b9d2:	0f 88 9e 00 00 00    	js     0x1010ba76
1010b9d8:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010b9db:	83 b8 08 01 00 00 0c 	cmp    DWORD PTR [eax+0x108],0xc
1010b9e2:	75 0d                	jne    0x1010b9f1
1010b9e4:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
1010b9ea:	85 c0                	test   eax,eax
1010b9ec:	74 03                	je     0x1010b9f1
1010b9ee:	8b 78 7c             	mov    edi,DWORD PTR [eax+0x7c]
1010b9f1:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1010b9f4:	bb 01 00 00 00       	mov    ebx,0x1
1010b9f9:	6a 00                	push   0x0
1010b9fb:	e8 90 cb 00 00       	call   0x10118590
1010ba00:	8b f0                	mov    esi,eax
1010ba02:	83 c4 08             	add    esp,0x8
1010ba05:	85 f6                	test   esi,esi
1010ba07:	74 66                	je     0x1010ba6f
1010ba09:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
1010ba10:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010ba13:	ba cc 28 1e 10       	mov    edx,0x101e28cc
1010ba18:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
1010ba1e:	8b 00                	mov    eax,DWORD PTR [eax]
1010ba20:	03 81 98 00 00 00    	add    eax,DWORD PTR [ecx+0x98]
1010ba26:	8a 08                	mov    cl,BYTE PTR [eax]
1010ba28:	3a 0a                	cmp    cl,BYTE PTR [edx]
1010ba2a:	75 1a                	jne    0x1010ba46
1010ba2c:	84 c9                	test   cl,cl
1010ba2e:	74 12                	je     0x1010ba42
1010ba30:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1010ba33:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
1010ba36:	75 0e                	jne    0x1010ba46
1010ba38:	83 c0 02             	add    eax,0x2
1010ba3b:	83 c2 02             	add    edx,0x2
1010ba3e:	84 c9                	test   cl,cl
1010ba40:	75 e4                	jne    0x1010ba26
1010ba42:	33 c0                	xor    eax,eax
1010ba44:	eb 05                	jmp    0x1010ba4b
1010ba46:	1b c0                	sbb    eax,eax
1010ba48:	83 c8 01             	or     eax,0x1
1010ba4b:	85 c0                	test   eax,eax
1010ba4d:	75 0e                	jne    0x1010ba5d
1010ba4f:	57                   	push   edi
1010ba50:	8b ce                	mov    ecx,esi
1010ba52:	e8 29 c3 f0 ff       	call   0x10017d80
1010ba57:	85 c0                	test   eax,eax
1010ba59:	75 1b                	jne    0x1010ba76
1010ba5b:	33 db                	xor    ebx,ebx
1010ba5d:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1010ba60:	56                   	push   esi
1010ba61:	e8 2a cb 00 00       	call   0x10118590
1010ba66:	8b f0                	mov    esi,eax
1010ba68:	83 c4 08             	add    esp,0x8
1010ba6b:	85 f6                	test   esi,esi
1010ba6d:	75 a1                	jne    0x1010ba10
1010ba6f:	5f                   	pop    edi
1010ba70:	5e                   	pop    esi
1010ba71:	8b c3                	mov    eax,ebx
1010ba73:	5b                   	pop    ebx
1010ba74:	5d                   	pop    ebp
1010ba75:	c3                   	ret
1010ba76:	5f                   	pop    edi
1010ba77:	5e                   	pop    esi
1010ba78:	b8 01 00 00 00       	mov    eax,0x1
1010ba7d:	5b                   	pop    ebx
1010ba7e:	5d                   	pop    ebp
1010ba7f:	c3                   	ret
