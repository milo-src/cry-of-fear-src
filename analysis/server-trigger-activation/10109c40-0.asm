
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10109c40 <.text+0x108c40>:
10109c40:	55                   	push   ebp
10109c41:	8b ec                	mov    ebp,esp
10109c43:	53                   	push   ebx
10109c44:	56                   	push   esi
10109c45:	8b 71 04             	mov    esi,DWORD PTR [ecx+0x4]
10109c48:	57                   	push   edi
10109c49:	83 be 48 02 00 00 00 	cmp    DWORD PTR [esi+0x248],0x0
10109c50:	0f 85 b0 00 00 00    	jne    0x10109d06
10109c56:	8b 8e d4 01 00 00    	mov    ecx,DWORD PTR [esi+0x1d4]
10109c5c:	85 c9                	test   ecx,ecx
10109c5e:	75 61                	jne    0x10109cc1
10109c60:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
10109c63:	8b 81 a8 01 00 00    	mov    eax,DWORD PTR [ecx+0x1a8]
10109c69:	a8 08                	test   al,0x8
10109c6b:	74 14                	je     0x10109c81
10109c6d:	8b 86 a4 01 00 00    	mov    eax,DWORD PTR [esi+0x1a4]
10109c73:	d1 e8                	shr    eax,1
10109c75:	5f                   	pop    edi
10109c76:	f7 d0                	not    eax
10109c78:	5e                   	pop    esi
10109c79:	83 e0 01             	and    eax,0x1
10109c7c:	5b                   	pop    ebx
10109c7d:	5d                   	pop    ebp
10109c7e:	c2 04 00             	ret    0x4
10109c81:	a8 20                	test   al,0x20
10109c83:	74 10                	je     0x10109c95
10109c85:	8b 86 a4 01 00 00    	mov    eax,DWORD PTR [esi+0x1a4]
10109c8b:	5f                   	pop    edi
10109c8c:	5e                   	pop    esi
10109c8d:	83 e0 01             	and    eax,0x1
10109c90:	5b                   	pop    ebx
10109c91:	5d                   	pop    ebp
10109c92:	c2 04 00             	ret    0x4
10109c95:	68 60 17 1e 10       	push   0x101e1760
10109c9a:	51                   	push   ecx
10109c9b:	e8 50 0e f0 ff       	call   0x1000aaf0
10109ca0:	83 c4 08             	add    esp,0x8
10109ca3:	85 c0                	test   eax,eax
10109ca5:	8b 86 a4 01 00 00    	mov    eax,DWORD PTR [esi+0x1a4]
10109cab:	74 0a                	je     0x10109cb7
10109cad:	5f                   	pop    edi
10109cae:	5e                   	pop    esi
10109caf:	83 e0 04             	and    eax,0x4
10109cb2:	5b                   	pop    ebx
10109cb3:	5d                   	pop    ebp
10109cb4:	c2 04 00             	ret    0x4
10109cb7:	5f                   	pop    edi
10109cb8:	5e                   	pop    esi
10109cb9:	83 e0 08             	and    eax,0x8
10109cbc:	5b                   	pop    ebx
10109cbd:	5d                   	pop    ebp
10109cbe:	c2 04 00             	ret    0x4
10109cc1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10109cc6:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10109cc9:	8b b8 98 00 00 00    	mov    edi,DWORD PTR [eax+0x98]
10109ccf:	8d 1c 39             	lea    ebx,[ecx+edi*1]
10109cd2:	53                   	push   ebx
10109cd3:	56                   	push   esi
10109cd4:	e8 17 0e f0 ff       	call   0x1000aaf0
10109cd9:	83 c4 08             	add    esp,0x8
10109cdc:	85 c0                	test   eax,eax
10109cde:	75 1a                	jne    0x10109cfa
10109ce0:	8b 86 d0 01 00 00    	mov    eax,DWORD PTR [esi+0x1d0]
10109ce6:	85 c0                	test   eax,eax
10109ce8:	74 1c                	je     0x10109d06
10109cea:	03 c7                	add    eax,edi
10109cec:	53                   	push   ebx
10109ced:	50                   	push   eax
10109cee:	e8 ad 0e f0 ff       	call   0x1000aba0
10109cf3:	83 c4 08             	add    esp,0x8
10109cf6:	85 c0                	test   eax,eax
10109cf8:	74 0c                	je     0x10109d06
10109cfa:	5f                   	pop    edi
10109cfb:	5e                   	pop    esi
10109cfc:	b8 01 00 00 00       	mov    eax,0x1
10109d01:	5b                   	pop    ebx
10109d02:	5d                   	pop    ebp
10109d03:	c2 04 00             	ret    0x4
10109d06:	5f                   	pop    edi
10109d07:	5e                   	pop    esi
10109d08:	33 c0                	xor    eax,eax
10109d0a:	5b                   	pop    ebx
10109d0b:	5d                   	pop    ebp
10109d0c:	c2 04 00             	ret    0x4
