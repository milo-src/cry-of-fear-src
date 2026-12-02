
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10108e10 <.text+0x107e10>:
10108e10:	55                   	push   ebp
10108e11:	8b ec                	mov    ebp,esp
10108e13:	51                   	push   ecx
10108e14:	53                   	push   ebx
10108e15:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
10108e18:	56                   	push   esi
10108e19:	57                   	push   edi
10108e1a:	85 db                	test   ebx,ebx
10108e1c:	0f 84 d4 00 00 00    	je     0x10108ef6
10108e22:	8b 75 10             	mov    esi,DWORD PTR [ebp+0x10]
10108e25:	85 f6                	test   esi,esi
10108e27:	0f 84 c9 00 00 00    	je     0x10108ef6
10108e2d:	8b 7d 14             	mov    edi,DWORD PTR [ebp+0x14]
10108e30:	85 ff                	test   edi,edi
10108e32:	0f 84 be 00 00 00    	je     0x10108ef6
10108e38:	8b 4d 18             	mov    ecx,DWORD PTR [ebp+0x18]
10108e3b:	85 c9                	test   ecx,ecx
10108e3d:	0f 84 b3 00 00 00    	je     0x10108ef6
10108e43:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
10108e46:	33 c0                	xor    eax,eax
10108e48:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10108e4b:	85 d2                	test   edx,edx
10108e4d:	7e 51                	jle    0x10108ea0
10108e4f:	90                   	nop
10108e50:	39 4b 40             	cmp    DWORD PTR [ebx+0x40],ecx
10108e53:	75 3d                	jne    0x10108e92
10108e55:	8b c6                	mov    eax,esi
10108e57:	8b cb                	mov    ecx,ebx
10108e59:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
10108e60:	8a 11                	mov    dl,BYTE PTR [ecx]
10108e62:	3a 10                	cmp    dl,BYTE PTR [eax]
10108e64:	75 1a                	jne    0x10108e80
10108e66:	84 d2                	test   dl,dl
10108e68:	74 12                	je     0x10108e7c
10108e6a:	8a 51 01             	mov    dl,BYTE PTR [ecx+0x1]
10108e6d:	3a 50 01             	cmp    dl,BYTE PTR [eax+0x1]
10108e70:	75 0e                	jne    0x10108e80
10108e72:	83 c1 02             	add    ecx,0x2
10108e75:	83 c0 02             	add    eax,0x2
10108e78:	84 d2                	test   dl,dl
10108e7a:	75 e4                	jne    0x10108e60
10108e7c:	33 c0                	xor    eax,eax
10108e7e:	eb 05                	jmp    0x10108e85
10108e80:	1b c0                	sbb    eax,eax
10108e82:	83 c8 01             	or     eax,0x1
10108e85:	85 c0                	test   eax,eax
10108e87:	74 6d                	je     0x10108ef6
10108e89:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
10108e8c:	8b 4d 18             	mov    ecx,DWORD PTR [ebp+0x18]
10108e8f:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
10108e92:	40                   	inc    eax
10108e93:	83 c3 50             	add    ebx,0x50
10108e96:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10108e99:	3b c2                	cmp    eax,edx
10108e9b:	7c b3                	jl     0x10108e50
10108e9d:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
10108ea0:	8d 14 92             	lea    edx,[edx+edx*4]
10108ea3:	c1 e2 04             	shl    edx,0x4
10108ea6:	03 d3                	add    edx,ebx
10108ea8:	8b ca                	mov    ecx,edx
10108eaa:	2b ce                	sub    ecx,esi
10108eac:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
10108eb0:	8a 06                	mov    al,BYTE PTR [esi]
10108eb2:	8d 76 01             	lea    esi,[esi+0x1]
10108eb5:	88 44 31 ff          	mov    BYTE PTR [ecx+esi*1-0x1],al
10108eb9:	84 c0                	test   al,al
10108ebb:	75 f3                	jne    0x10108eb0
10108ebd:	8b ca                	mov    ecx,edx
10108ebf:	2b cf                	sub    ecx,edi
10108ec1:	8a 07                	mov    al,BYTE PTR [edi]
10108ec3:	8d 7f 01             	lea    edi,[edi+0x1]
10108ec6:	88 44 39 1f          	mov    BYTE PTR [ecx+edi*1+0x1f],al
10108eca:	84 c0                	test   al,al
10108ecc:	75 f3                	jne    0x10108ec1
10108ece:	8b 45 18             	mov    eax,DWORD PTR [ebp+0x18]
10108ed1:	89 42 40             	mov    DWORD PTR [edx+0x40],eax
10108ed4:	5f                   	pop    edi
10108ed5:	5e                   	pop    esi
10108ed6:	f3 0f 7e 80 88 00 00 	movq   xmm0,QWORD PTR [eax+0x88]
10108edd:	00 
10108ede:	66 0f d6 42 44       	movq   QWORD PTR [edx+0x44],xmm0
10108ee3:	8b 80 90 00 00 00    	mov    eax,DWORD PTR [eax+0x90]
10108ee9:	89 42 4c             	mov    DWORD PTR [edx+0x4c],eax
10108eec:	b8 01 00 00 00       	mov    eax,0x1
10108ef1:	5b                   	pop    ebx
10108ef2:	8b e5                	mov    esp,ebp
10108ef4:	5d                   	pop    ebp
10108ef5:	c3                   	ret
10108ef6:	5f                   	pop    edi
10108ef7:	5e                   	pop    esi
10108ef8:	33 c0                	xor    eax,eax
10108efa:	5b                   	pop    ebx
10108efb:	8b e5                	mov    esp,ebp
10108efd:	5d                   	pop    ebp
10108efe:	c3                   	ret
