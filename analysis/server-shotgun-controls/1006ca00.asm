
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1006ca00 <.text+0x6ba00>:
1006ca00:	55                   	push   ebp
1006ca01:	8b ec                	mov    ebp,esp
1006ca03:	56                   	push   esi
1006ca04:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1006ca07:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1006ca0a:	85 f6                	test   esi,esi
1006ca0c:	75 13                	jne    0x1006ca21
1006ca0e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1006ca14:	85 c0                	test   eax,eax
1006ca16:	74 06                	je     0x1006ca1e
1006ca18:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1006ca1e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1006ca21:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1006ca27:	85 c9                	test   ecx,ecx
1006ca29:	74 07                	je     0x1006ca32
1006ca2b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1006ca2e:	85 c0                	test   eax,eax
1006ca30:	75 27                	jne    0x1006ca59
1006ca32:	68 04 02 00 00       	push   0x204
1006ca37:	51                   	push   ecx
1006ca38:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1006ca3e:	83 c4 08             	add    esp,0x8
1006ca41:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1006ca44:	85 c0                	test   eax,eax
1006ca46:	74 0c                	je     0x1006ca54
1006ca48:	c7 00 9c 8e 1b 10    	mov    DWORD PTR [eax],0x101b8e9c
1006ca4e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1006ca51:	5e                   	pop    esi
1006ca52:	5d                   	pop    ebp
1006ca53:	c3                   	ret
1006ca54:	33 c0                	xor    eax,eax
1006ca56:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1006ca59:	5e                   	pop    esi
1006ca5a:	5d                   	pop    ebp
1006ca5b:	c3                   	ret
