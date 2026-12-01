
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10075b50 <.text+0x74b50>:
10075b50:	55                   	push   ebp
10075b51:	8b ec                	mov    ebp,esp
10075b53:	53                   	push   ebx
10075b54:	56                   	push   esi
10075b55:	57                   	push   edi
10075b56:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10075b59:	8b d9                	mov    ebx,ecx
10075b5b:	be a0 52 1a 10       	mov    esi,0x101a52a0
10075b60:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
10075b63:	8b c2                	mov    eax,edx
10075b65:	8a 08                	mov    cl,BYTE PTR [eax]
10075b67:	3a 0e                	cmp    cl,BYTE PTR [esi]
10075b69:	75 1a                	jne    0x10075b85
10075b6b:	84 c9                	test   cl,cl
10075b6d:	74 12                	je     0x10075b81
10075b6f:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
10075b72:	3a 4e 01             	cmp    cl,BYTE PTR [esi+0x1]
10075b75:	75 0e                	jne    0x10075b85
10075b77:	83 c0 02             	add    eax,0x2
10075b7a:	83 c6 02             	add    esi,0x2
10075b7d:	84 c9                	test   cl,cl
10075b7f:	75 e4                	jne    0x10075b65
10075b81:	33 c0                	xor    eax,eax
10075b83:	eb 05                	jmp    0x10075b8a
10075b85:	1b c0                	sbb    eax,eax
10075b87:	83 c8 01             	or     eax,0x1
10075b8a:	85 c0                	test   eax,eax
10075b8c:	75 20                	jne    0x10075bae
10075b8e:	ff 77 08             	push   DWORD PTR [edi+0x8]
10075b91:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10075b97:	83 c4 04             	add    esp,0x4
10075b9a:	89 83 7c 01 00 00    	mov    DWORD PTR [ebx+0x17c],eax
10075ba0:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10075ba7:	5f                   	pop    edi
10075ba8:	5e                   	pop    esi
10075ba9:	5b                   	pop    ebx
10075baa:	5d                   	pop    ebp
10075bab:	c2 04 00             	ret    0x4
10075bae:	b8 7c ab 1b 10       	mov    eax,0x101bab7c
10075bb3:	8a 0a                	mov    cl,BYTE PTR [edx]
10075bb5:	3a 08                	cmp    cl,BYTE PTR [eax]
10075bb7:	75 1a                	jne    0x10075bd3
10075bb9:	84 c9                	test   cl,cl
10075bbb:	74 12                	je     0x10075bcf
10075bbd:	8a 4a 01             	mov    cl,BYTE PTR [edx+0x1]
10075bc0:	3a 48 01             	cmp    cl,BYTE PTR [eax+0x1]
10075bc3:	75 0e                	jne    0x10075bd3
10075bc5:	83 c2 02             	add    edx,0x2
10075bc8:	83 c0 02             	add    eax,0x2
10075bcb:	84 c9                	test   cl,cl
10075bcd:	75 e4                	jne    0x10075bb3
10075bcf:	33 c0                	xor    eax,eax
10075bd1:	eb 05                	jmp    0x10075bd8
10075bd3:	1b c0                	sbb    eax,eax
10075bd5:	83 c8 01             	or     eax,0x1
10075bd8:	85 c0                	test   eax,eax
10075bda:	75 1f                	jne    0x10075bfb
10075bdc:	ff 77 08             	push   DWORD PTR [edi+0x8]
10075bdf:	e8 7a 59 0f 00       	call   0x1016b55e
10075be4:	83 c4 04             	add    esp,0x4
10075be7:	89 83 84 01 00 00    	mov    DWORD PTR [ebx+0x184],eax
10075bed:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10075bf4:	5f                   	pop    edi
10075bf5:	5e                   	pop    esi
10075bf6:	5b                   	pop    ebx
10075bf7:	5d                   	pop    ebp
10075bf8:	c2 04 00             	ret    0x4
10075bfb:	57                   	push   edi
10075bfc:	8b cb                	mov    ecx,ebx
10075bfe:	e8 7d c8 08 00       	call   0x10102480
10075c03:	5f                   	pop    edi
10075c04:	5e                   	pop    esi
10075c05:	5b                   	pop    ebx
10075c06:	5d                   	pop    ebp
10075c07:	c2 04 00             	ret    0x4
