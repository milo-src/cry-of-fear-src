
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10090b20 <.text+0x8fb20>:
10090b20:	55                   	push   ebp
10090b21:	8b ec                	mov    ebp,esp
10090b23:	56                   	push   esi
10090b24:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10090b27:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10090b2a:	85 f6                	test   esi,esi
10090b2c:	75 13                	jne    0x10090b41
10090b2e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10090b34:	85 c0                	test   eax,eax
10090b36:	74 06                	je     0x10090b3e
10090b38:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10090b3e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10090b41:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10090b47:	85 c9                	test   ecx,ecx
10090b49:	74 07                	je     0x10090b52
10090b4b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10090b4e:	85 c0                	test   eax,eax
10090b50:	75 27                	jne    0x10090b79
10090b52:	68 68 03 00 00       	push   0x368
10090b57:	51                   	push   ecx
10090b58:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10090b5e:	83 c4 08             	add    esp,0x8
10090b61:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10090b64:	85 c0                	test   eax,eax
10090b66:	74 0c                	je     0x10090b74
10090b68:	c7 00 f8 4f 1c 10    	mov    DWORD PTR [eax],0x101c4ff8
10090b6e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10090b71:	5e                   	pop    esi
10090b72:	5d                   	pop    ebp
10090b73:	c3                   	ret
10090b74:	33 c0                	xor    eax,eax
10090b76:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10090b79:	5e                   	pop    esi
10090b7a:	5d                   	pop    ebp
10090b7b:	c3                   	ret
