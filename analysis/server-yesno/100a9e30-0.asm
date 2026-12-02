
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a9e30 <.text+0xa8e30>:
100a9e30:	55                   	push   ebp
100a9e31:	8b ec                	mov    ebp,esp
100a9e33:	56                   	push   esi
100a9e34:	57                   	push   edi
100a9e35:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100a9e38:	8b f1                	mov    esi,ecx
100a9e3a:	85 ff                	test   edi,edi
100a9e3c:	0f 84 2f 01 00 00    	je     0x100a9f71
100a9e42:	8b 07                	mov    eax,DWORD PTR [edi]
100a9e44:	8b cf                	mov    ecx,edi
100a9e46:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100a9e4c:	85 c0                	test   eax,eax
100a9e4e:	74 61                	je     0x100a9eb1
100a9e50:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a9e53:	ba a0 61 1c 10       	mov    edx,0x101c61a0
100a9e58:	8b 88 d0 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d0]
100a9e5e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a9e63:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100a9e69:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
100a9e70:	8a 01                	mov    al,BYTE PTR [ecx]
100a9e72:	3a 02                	cmp    al,BYTE PTR [edx]
100a9e74:	75 1a                	jne    0x100a9e90
100a9e76:	84 c0                	test   al,al
100a9e78:	74 12                	je     0x100a9e8c
100a9e7a:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100a9e7d:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100a9e80:	75 0e                	jne    0x100a9e90
100a9e82:	83 c1 02             	add    ecx,0x2
100a9e85:	83 c2 02             	add    edx,0x2
100a9e88:	84 c0                	test   al,al
100a9e8a:	75 e4                	jne    0x100a9e70
100a9e8c:	33 c0                	xor    eax,eax
100a9e8e:	eb 05                	jmp    0x100a9e95
100a9e90:	1b c0                	sbb    eax,eax
100a9e92:	83 c8 01             	or     eax,0x1
100a9e95:	85 c0                	test   eax,eax
100a9e97:	75 18                	jne    0x100a9eb1
100a9e99:	ff 77 04             	push   DWORD PTR [edi+0x4]
100a9e9c:	e8 3f 87 f6 ff       	call   0x100125e0
100a9ea1:	83 c4 04             	add    esp,0x4
100a9ea4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100a9ea7:	c7 80 60 02 00 00 00 	mov    DWORD PTR [eax+0x260],0x0
100a9eae:	00 00 00 
100a9eb1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a9eb4:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
100a9ebb:	74 53                	je     0x100a9f10
100a9ebd:	53                   	push   ebx
100a9ebe:	ff 77 04             	push   DWORD PTR [edi+0x4]
100a9ec1:	e8 1a 87 f6 ff       	call   0x100125e0
100a9ec6:	8b d8                	mov    ebx,eax
100a9ec8:	83 c4 04             	add    esp,0x4
100a9ecb:	85 db                	test   ebx,ebx
100a9ecd:	74 40                	je     0x100a9f0f
100a9ecf:	8b 8e dc 00 00 00    	mov    ecx,DWORD PTR [esi+0xdc]
100a9ed5:	85 c9                	test   ecx,ecx
100a9ed7:	74 15                	je     0x100a9eee
100a9ed9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a9ede:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100a9ee4:	03 c1                	add    eax,ecx
100a9ee6:	8b cb                	mov    ecx,ebx
100a9ee8:	50                   	push   eax
100a9ee9:	e8 92 84 03 00       	call   0x100e2380
100a9eee:	8b 8e e0 00 00 00    	mov    ecx,DWORD PTR [esi+0xe0]
100a9ef4:	85 c9                	test   ecx,ecx
100a9ef6:	74 17                	je     0x100a9f0f
100a9ef8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a9efd:	6a 01                	push   0x1
100a9eff:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100a9f05:	03 c1                	add    eax,ecx
100a9f07:	8b cb                	mov    ecx,ebx
100a9f09:	50                   	push   eax
100a9f0a:	e8 31 83 03 00       	call   0x100e2240
100a9f0f:	5b                   	pop    ebx
100a9f10:	8b 8e ec 00 00 00    	mov    ecx,DWORD PTR [esi+0xec]
100a9f16:	85 c9                	test   ecx,ecx
100a9f18:	74 28                	je     0x100a9f42
100a9f1a:	66 0f 6e 86 f4 00 00 	movd   xmm0,DWORD PTR [esi+0xf4]
100a9f21:	00 
100a9f22:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a9f27:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100a9f2a:	51                   	push   ecx
100a9f2b:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100a9f31:	03 c1                	add    eax,ecx
100a9f33:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100a9f38:	50                   	push   eax
100a9f39:	ff 15 34 30 22 10    	call   DWORD PTR ds:0x10223034
100a9f3f:	83 c4 08             	add    esp,0x8
100a9f42:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a9f45:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
100a9f4b:	85 c9                	test   ecx,ecx
100a9f4d:	74 22                	je     0x100a9f71
100a9f4f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a9f54:	51                   	push   ecx
100a9f55:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a9f5c:	6a 03                	push   0x3
100a9f5e:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100a9f64:	57                   	push   edi
100a9f65:	03 c1                	add    eax,ecx
100a9f67:	57                   	push   edi
100a9f68:	50                   	push   eax
100a9f69:	e8 82 80 05 00       	call   0x10101ff0
100a9f6e:	83 c4 14             	add    esp,0x14
100a9f71:	5f                   	pop    edi
100a9f72:	5e                   	pop    esi
100a9f73:	5d                   	pop    ebp
100a9f74:	c2 04 00             	ret    0x4
