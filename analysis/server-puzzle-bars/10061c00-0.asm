
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10061c00 <.text+0x60c00>:
10061c00:	55                   	push   ebp
10061c01:	8b ec                	mov    ebp,esp
10061c03:	56                   	push   esi
10061c04:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10061c07:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10061c0a:	85 f6                	test   esi,esi
10061c0c:	75 13                	jne    0x10061c21
10061c0e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10061c14:	85 c0                	test   eax,eax
10061c16:	74 06                	je     0x10061c1e
10061c18:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10061c1e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10061c21:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10061c27:	85 c9                	test   ecx,ecx
10061c29:	74 07                	je     0x10061c32
10061c2b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10061c2e:	85 c0                	test   eax,eax
10061c30:	75 27                	jne    0x10061c59
10061c32:	68 68 03 00 00       	push   0x368
10061c37:	51                   	push   ecx
10061c38:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10061c3e:	83 c4 08             	add    esp,0x8
10061c41:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10061c44:	85 c0                	test   eax,eax
10061c46:	74 0c                	je     0x10061c54
10061c48:	c7 00 38 64 1b 10    	mov    DWORD PTR [eax],0x101b6438
10061c4e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10061c51:	5e                   	pop    esi
10061c52:	5d                   	pop    ebp
10061c53:	c3                   	ret
10061c54:	33 c0                	xor    eax,eax
10061c56:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10061c59:	5e                   	pop    esi
10061c5a:	5d                   	pop    ebp
10061c5b:	c3                   	ret
