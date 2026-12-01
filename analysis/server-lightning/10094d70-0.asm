
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10094d70 <.text+0x93d70>:
10094d70:	55                   	push   ebp
10094d71:	8b ec                	mov    ebp,esp
10094d73:	53                   	push   ebx
10094d74:	56                   	push   esi
10094d75:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10094d78:	57                   	push   edi
10094d79:	f3 0f 10 46 10       	movss  xmm0,DWORD PTR [esi+0x10]
10094d7e:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
10094d85:	9f                   	lahf
10094d86:	f6 c4 44             	test   ah,0x44
10094d89:	7b 68                	jnp    0x10094df3
10094d8b:	8b 76 30             	mov    esi,DWORD PTR [esi+0x30]
10094d8e:	85 f6                	test   esi,esi
10094d90:	74 61                	je     0x10094df3
10094d92:	8b 76 7c             	mov    esi,DWORD PTR [esi+0x7c]
10094d95:	85 f6                	test   esi,esi
10094d97:	74 5a                	je     0x10094df3
10094d99:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10094d9c:	8b 88 d4 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d4]
10094da2:	85 c9                	test   ecx,ecx
10094da4:	75 0c                	jne    0x10094db2
10094da6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10094da9:	f6 80 a8 01 00 00 28 	test   BYTE PTR [eax+0x1a8],0x28
10094db0:	eb 36                	jmp    0x10094de8
10094db2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10094db7:	8b b8 98 00 00 00    	mov    edi,DWORD PTR [eax+0x98]
10094dbd:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10094dc0:	8d 1c 0f             	lea    ebx,[edi+ecx*1]
10094dc3:	53                   	push   ebx
10094dc4:	50                   	push   eax
10094dc5:	e8 26 5d f7 ff       	call   0x1000aaf0
10094dca:	83 c4 08             	add    esp,0x8
10094dcd:	85 c0                	test   eax,eax
10094dcf:	75 19                	jne    0x10094dea
10094dd1:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10094dd4:	53                   	push   ebx
10094dd5:	8b 89 d0 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d0]
10094ddb:	03 cf                	add    ecx,edi
10094ddd:	51                   	push   ecx
10094dde:	e8 bd 5d f7 ff       	call   0x1000aba0
10094de3:	83 c4 08             	add    esp,0x8
10094de6:	85 c0                	test   eax,eax
10094de8:	74 09                	je     0x10094df3
10094dea:	5f                   	pop    edi
10094deb:	8b c6                	mov    eax,esi
10094ded:	5e                   	pop    esi
10094dee:	5b                   	pop    ebx
10094def:	5d                   	pop    ebp
10094df0:	c2 04 00             	ret    0x4
10094df3:	5f                   	pop    edi
10094df4:	5e                   	pop    esi
10094df5:	33 c0                	xor    eax,eax
10094df7:	5b                   	pop    ebx
10094df8:	5d                   	pop    ebp
10094df9:	c2 04 00             	ret    0x4
