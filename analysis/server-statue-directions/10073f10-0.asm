
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10073f10 <.text+0x72f10>:
10073f10:	55                   	push   ebp
10073f11:	8b ec                	mov    ebp,esp
10073f13:	56                   	push   esi
10073f14:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10073f17:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10073f1a:	85 f6                	test   esi,esi
10073f1c:	75 13                	jne    0x10073f31
10073f1e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10073f24:	85 c0                	test   eax,eax
10073f26:	74 06                	je     0x10073f2e
10073f28:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10073f2e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10073f31:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10073f37:	85 c9                	test   ecx,ecx
10073f39:	74 07                	je     0x10073f42
10073f3b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10073f3e:	85 c0                	test   eax,eax
10073f40:	75 27                	jne    0x10073f69
10073f42:	68 04 01 00 00       	push   0x104
10073f47:	51                   	push   ecx
10073f48:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10073f4e:	83 c4 08             	add    esp,0x8
10073f51:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10073f54:	85 c0                	test   eax,eax
10073f56:	74 0c                	je     0x10073f64
10073f58:	c7 00 fc a4 1b 10    	mov    DWORD PTR [eax],0x101ba4fc
10073f5e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10073f61:	5e                   	pop    esi
10073f62:	5d                   	pop    ebp
10073f63:	c3                   	ret
10073f64:	33 c0                	xor    eax,eax
10073f66:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10073f69:	5e                   	pop    esi
10073f6a:	5d                   	pop    ebp
10073f6b:	c3                   	ret
