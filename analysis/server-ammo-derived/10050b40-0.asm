
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10050b40 <.text+0x4fb40>:
10050b40:	55                   	push   ebp
10050b41:	8b ec                	mov    ebp,esp
10050b43:	56                   	push   esi
10050b44:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10050b47:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10050b4a:	85 f6                	test   esi,esi
10050b4c:	75 13                	jne    0x10050b61
10050b4e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10050b54:	85 c0                	test   eax,eax
10050b56:	74 06                	je     0x10050b5e
10050b58:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10050b5e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10050b61:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10050b67:	85 c9                	test   ecx,ecx
10050b69:	74 07                	je     0x10050b72
10050b6b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10050b6e:	85 c0                	test   eax,eax
10050b70:	75 27                	jne    0x10050b99
10050b72:	68 e0 00 00 00       	push   0xe0
10050b77:	51                   	push   ecx
10050b78:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10050b7e:	83 c4 08             	add    esp,0x8
10050b81:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10050b84:	85 c0                	test   eax,eax
10050b86:	74 0c                	je     0x10050b94
10050b88:	c7 00 88 25 1b 10    	mov    DWORD PTR [eax],0x101b2588
10050b8e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10050b91:	5e                   	pop    esi
10050b92:	5d                   	pop    ebp
10050b93:	c3                   	ret
10050b94:	33 c0                	xor    eax,eax
10050b96:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10050b99:	5e                   	pop    esi
10050b9a:	5d                   	pop    ebp
10050b9b:	c3                   	ret
