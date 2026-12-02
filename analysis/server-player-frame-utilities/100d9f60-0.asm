
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100d9f60 <.text+0xd8f60>:
100d9f60:	55                   	push   ebp
100d9f61:	8b ec                	mov    ebp,esp
100d9f63:	56                   	push   esi
100d9f64:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100d9f67:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100d9f6a:	85 f6                	test   esi,esi
100d9f6c:	75 13                	jne    0x100d9f81
100d9f6e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100d9f74:	85 c0                	test   eax,eax
100d9f76:	74 06                	je     0x100d9f7e
100d9f78:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100d9f7e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100d9f81:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100d9f87:	85 c9                	test   ecx,ecx
100d9f89:	74 07                	je     0x100d9f92
100d9f8b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100d9f8e:	85 c0                	test   eax,eax
100d9f90:	75 27                	jne    0x100d9fb9
100d9f92:	68 6c 03 00 00       	push   0x36c
100d9f97:	51                   	push   ecx
100d9f98:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100d9f9e:	83 c4 08             	add    esp,0x8
100d9fa1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100d9fa4:	85 c0                	test   eax,eax
100d9fa6:	74 0c                	je     0x100d9fb4
100d9fa8:	c7 00 68 bd 1d 10    	mov    DWORD PTR [eax],0x101dbd68
100d9fae:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100d9fb1:	5e                   	pop    esi
100d9fb2:	5d                   	pop    ebp
100d9fb3:	c3                   	ret
100d9fb4:	33 c0                	xor    eax,eax
100d9fb6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100d9fb9:	5e                   	pop    esi
100d9fba:	5d                   	pop    ebp
100d9fbb:	c3                   	ret
