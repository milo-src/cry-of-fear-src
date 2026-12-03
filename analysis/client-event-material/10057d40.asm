
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10057d40 <.text+0x56d40>:
10057d40:	55                   	push   ebp
10057d41:	8b ec                	mov    ebp,esp
10057d43:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
10057d46:	83 7a 30 00          	cmp    DWORD PTR [edx+0x30],0x0
10057d4a:	75 51                	jne    0x10057d9d
10057d4c:	83 3a 00             	cmp    DWORD PTR [edx],0x0
10057d4f:	75 4c                	jne    0x10057d9d
10057d51:	f3 0f 10 42 10       	movss  xmm0,DWORD PTR [edx+0x10]
10057d56:	0f 2e 05 f0 cc 13 10 	ucomiss xmm0,DWORD PTR ds:0x1013ccf0
10057d5d:	9f                   	lahf
10057d5e:	f6 c4 44             	test   ah,0x44
10057d61:	7b 3a                	jnp    0x10057d9d
10057d63:	ff 75 10             	push   DWORD PTR [ebp+0x10]
10057d66:	8b 42 20             	mov    eax,DWORD PTR [edx+0x20]
10057d69:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10057d6c:	83 ec 0c             	sub    esp,0xc
10057d6f:	8b cc                	mov    ecx,esp
10057d71:	83 ec 0c             	sub    esp,0xc
10057d74:	89 01                	mov    DWORD PTR [ecx],eax
10057d76:	8b 42 24             	mov    eax,DWORD PTR [edx+0x24]
10057d79:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
10057d7c:	8b 42 28             	mov    eax,DWORD PTR [edx+0x28]
10057d7f:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
10057d82:	8b cc                	mov    ecx,esp
10057d84:	8b 42 14             	mov    eax,DWORD PTR [edx+0x14]
10057d87:	89 01                	mov    DWORD PTR [ecx],eax
10057d89:	8b 42 18             	mov    eax,DWORD PTR [edx+0x18]
10057d8c:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
10057d8f:	8b 42 1c             	mov    eax,DWORD PTR [edx+0x1c]
10057d92:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
10057d95:	e8 06 00 00 00       	call   0x10057da0
10057d9a:	83 c4 20             	add    esp,0x20
10057d9d:	5d                   	pop    ebp
10057d9e:	c3                   	ret
