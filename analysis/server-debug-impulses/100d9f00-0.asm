
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100d9f00 <.text+0xd8f00>:
100d9f00:	55                   	push   ebp
100d9f01:	8b ec                	mov    ebp,esp
100d9f03:	56                   	push   esi
100d9f04:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100d9f07:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100d9f0a:	85 f6                	test   esi,esi
100d9f0c:	75 13                	jne    0x100d9f21
100d9f0e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100d9f14:	85 c0                	test   eax,eax
100d9f16:	74 06                	je     0x100d9f1e
100d9f18:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100d9f1e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100d9f21:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100d9f27:	85 c9                	test   ecx,ecx
100d9f29:	74 07                	je     0x100d9f32
100d9f2b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100d9f2e:	85 c0                	test   eax,eax
100d9f30:	75 27                	jne    0x100d9f59
100d9f32:	68 dc 00 00 00       	push   0xdc
100d9f37:	51                   	push   ecx
100d9f38:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100d9f3e:	83 c4 08             	add    esp,0x8
100d9f41:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100d9f44:	85 c0                	test   eax,eax
100d9f46:	74 0c                	je     0x100d9f54
100d9f48:	c7 00 34 b7 1d 10    	mov    DWORD PTR [eax],0x101db734
100d9f4e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100d9f51:	5e                   	pop    esi
100d9f52:	5d                   	pop    ebp
100d9f53:	c3                   	ret
100d9f54:	33 c0                	xor    eax,eax
100d9f56:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100d9f59:	5e                   	pop    esi
100d9f5a:	5d                   	pop    ebp
100d9f5b:	c3                   	ret
