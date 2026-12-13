
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003ca00 <.text+0x3ba00>:
1003ca00:	55                   	push   ebp
1003ca01:	8b ec                	mov    ebp,esp
1003ca03:	56                   	push   esi
1003ca04:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1003ca07:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1003ca0a:	85 f6                	test   esi,esi
1003ca0c:	75 13                	jne    0x1003ca21
1003ca0e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1003ca14:	85 c0                	test   eax,eax
1003ca16:	74 06                	je     0x1003ca1e
1003ca18:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1003ca1e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1003ca21:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1003ca27:	85 c9                	test   ecx,ecx
1003ca29:	74 07                	je     0x1003ca32
1003ca2b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1003ca2e:	85 c0                	test   eax,eax
1003ca30:	75 27                	jne    0x1003ca59
1003ca32:	68 6c 03 00 00       	push   0x36c
1003ca37:	51                   	push   ecx
1003ca38:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1003ca3e:	83 c4 08             	add    esp,0x8
1003ca41:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1003ca44:	85 c0                	test   eax,eax
1003ca46:	74 0c                	je     0x1003ca54
1003ca48:	c7 00 08 ee 1a 10    	mov    DWORD PTR [eax],0x101aee08
1003ca4e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1003ca51:	5e                   	pop    esi
1003ca52:	5d                   	pop    ebp
1003ca53:	c3                   	ret
1003ca54:	33 c0                	xor    eax,eax
1003ca56:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1003ca59:	5e                   	pop    esi
1003ca5a:	5d                   	pop    ebp
1003ca5b:	c3                   	ret
