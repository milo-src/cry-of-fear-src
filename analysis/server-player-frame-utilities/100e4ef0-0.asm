
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e4ef0 <.text+0xe3ef0>:
100e4ef0:	55                   	push   ebp
100e4ef1:	8b ec                	mov    ebp,esp
100e4ef3:	53                   	push   ebx
100e4ef4:	8b 5d 0c             	mov    ebx,DWORD PTR [ebp+0xc]
100e4ef7:	8b cb                	mov    ecx,ebx
100e4ef9:	56                   	push   esi
100e4efa:	57                   	push   edi
100e4efb:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100e4efe:	8b 03                	mov    eax,DWORD PTR [ebx]
100e4f00:	57                   	push   edi
100e4f01:	ff 50 58             	call   DWORD PTR [eax+0x58]
100e4f04:	83 f8 02             	cmp    eax,0x2
100e4f07:	75 61                	jne    0x100e4f6a
100e4f09:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100e4f0c:	51                   	push   ecx
100e4f0d:	83 c0 08             	add    eax,0x8
100e4f10:	c7 04 24 00 00 00 43 	mov    DWORD PTR [esp],0x43000000
100e4f17:	50                   	push   eax
100e4f18:	6a 00                	push   0x0
100e4f1a:	e8 91 37 03 00       	call   0x101186b0
100e4f1f:	8b f0                	mov    esi,eax
100e4f21:	83 c4 0c             	add    esp,0xc
100e4f24:	85 f6                	test   esi,esi
100e4f26:	74 38                	je     0x100e4f60
100e4f28:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
100e4f2f:	00 
100e4f30:	8b 16                	mov    edx,DWORD PTR [esi]
100e4f32:	8b ce                	mov    ecx,esi
100e4f34:	ff 92 d0 00 00 00    	call   DWORD PTR [edx+0xd0]
100e4f3a:	85 c0                	test   eax,eax
100e4f3c:	74 04                	je     0x100e4f42
100e4f3e:	3b f7                	cmp    esi,edi
100e4f40:	75 28                	jne    0x100e4f6a
100e4f42:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100e4f45:	51                   	push   ecx
100e4f46:	83 c0 08             	add    eax,0x8
100e4f49:	c7 04 24 00 00 00 43 	mov    DWORD PTR [esp],0x43000000
100e4f50:	50                   	push   eax
100e4f51:	56                   	push   esi
100e4f52:	e8 59 37 03 00       	call   0x101186b0
100e4f57:	8b f0                	mov    esi,eax
100e4f59:	83 c4 0c             	add    esp,0xc
100e4f5c:	85 f6                	test   esi,esi
100e4f5e:	75 d0                	jne    0x100e4f30
100e4f60:	5f                   	pop    edi
100e4f61:	5e                   	pop    esi
100e4f62:	b8 01 00 00 00       	mov    eax,0x1
100e4f67:	5b                   	pop    ebx
100e4f68:	5d                   	pop    ebp
100e4f69:	c3                   	ret
100e4f6a:	5f                   	pop    edi
100e4f6b:	5e                   	pop    esi
100e4f6c:	33 c0                	xor    eax,eax
100e4f6e:	5b                   	pop    ebx
100e4f6f:	5d                   	pop    ebp
100e4f70:	c3                   	ret
