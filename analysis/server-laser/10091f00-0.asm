
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10091f00 <.text+0x90f00>:
10091f00:	55                   	push   ebp
10091f01:	8b ec                	mov    ebp,esp
10091f03:	56                   	push   esi
10091f04:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10091f07:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10091f0a:	85 f6                	test   esi,esi
10091f0c:	75 13                	jne    0x10091f21
10091f0e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10091f14:	85 c0                	test   eax,eax
10091f16:	74 06                	je     0x10091f1e
10091f18:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10091f1e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10091f21:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10091f27:	85 c9                	test   ecx,ecx
10091f29:	74 07                	je     0x10091f32
10091f2b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10091f2e:	85 c0                	test   eax,eax
10091f30:	75 27                	jne    0x10091f59
10091f32:	68 08 01 00 00       	push   0x108
10091f37:	51                   	push   ecx
10091f38:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10091f3e:	83 c4 08             	add    esp,0x8
10091f41:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10091f44:	85 c0                	test   eax,eax
10091f46:	74 0c                	je     0x10091f54
10091f48:	c7 00 44 06 1c 10    	mov    DWORD PTR [eax],0x101c0644
10091f4e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10091f51:	5e                   	pop    esi
10091f52:	5d                   	pop    ebp
10091f53:	c3                   	ret
10091f54:	33 c0                	xor    eax,eax
10091f56:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10091f59:	5e                   	pop    esi
10091f5a:	5d                   	pop    ebp
10091f5b:	c3                   	ret
