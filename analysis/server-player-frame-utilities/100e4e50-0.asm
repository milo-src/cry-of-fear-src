
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e4e50 <.text+0xe3e50>:
100e4e50:	55                   	push   ebp
100e4e51:	8b ec                	mov    ebp,esp
100e4e53:	83 ec 08             	sub    esp,0x8
100e4e56:	53                   	push   ebx
100e4e57:	56                   	push   esi
100e4e58:	57                   	push   edi
100e4e59:	8b 3d ac 11 1a 10    	mov    edi,DWORD PTR ds:0x101a11ac
100e4e5f:	ff d7                	call   edi
100e4e61:	85 c0                	test   eax,eax
100e4e63:	74 4f                	je     0x100e4eb4
100e4e65:	ff d7                	call   edi
100e4e67:	8b c8                	mov    ecx,eax
100e4e69:	8b 10                	mov    edx,DWORD PTR [eax]
100e4e6b:	ff 52 2c             	call   DWORD PTR [edx+0x2c]
100e4e6e:	85 c0                	test   eax,eax
100e4e70:	7e 42                	jle    0x100e4eb4
100e4e72:	33 f6                	xor    esi,esi
100e4e74:	ff d7                	call   edi
100e4e76:	8b c8                	mov    ecx,eax
100e4e78:	8b 10                	mov    edx,DWORD PTR [eax]
100e4e7a:	ff 52 2c             	call   DWORD PTR [edx+0x2c]
100e4e7d:	85 c0                	test   eax,eax
100e4e7f:	7e 33                	jle    0x100e4eb4
100e4e81:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
100e4e84:	ff d7                	call   edi
100e4e86:	56                   	push   esi
100e4e87:	8d 4d f8             	lea    ecx,[ebp-0x8]
100e4e8a:	51                   	push   ecx
100e4e8b:	8b 10                	mov    edx,DWORD PTR [eax]
100e4e8d:	8b c8                	mov    ecx,eax
100e4e8f:	ff 52 30             	call   DWORD PTR [edx+0x30]
100e4e92:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
100e4e95:	25 00 00 f0 00       	and    eax,0xf00000
100e4e9a:	3d 00 00 70 00       	cmp    eax,0x700000
100e4e9f:	75 05                	jne    0x100e4ea6
100e4ea1:	39 5d f8             	cmp    DWORD PTR [ebp-0x8],ebx
100e4ea4:	74 19                	je     0x100e4ebf
100e4ea6:	46                   	inc    esi
100e4ea7:	ff d7                	call   edi
100e4ea9:	8b c8                	mov    ecx,eax
100e4eab:	8b 10                	mov    edx,DWORD PTR [eax]
100e4ead:	ff 52 2c             	call   DWORD PTR [edx+0x2c]
100e4eb0:	3b f0                	cmp    esi,eax
100e4eb2:	7c d0                	jl     0x100e4e84
100e4eb4:	5f                   	pop    edi
100e4eb5:	5e                   	pop    esi
100e4eb6:	32 c0                	xor    al,al
100e4eb8:	5b                   	pop    ebx
100e4eb9:	8b e5                	mov    esp,ebp
100e4ebb:	5d                   	pop    ebp
100e4ebc:	c2 04 00             	ret    0x4
100e4ebf:	5f                   	pop    edi
100e4ec0:	5e                   	pop    esi
100e4ec1:	b0 01                	mov    al,0x1
100e4ec3:	5b                   	pop    ebx
100e4ec4:	8b e5                	mov    esp,ebp
100e4ec6:	5d                   	pop    ebp
100e4ec7:	c2 04 00             	ret    0x4
