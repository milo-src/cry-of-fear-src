
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10091d20 <.text+0x90d20>:
10091d20:	55                   	push   ebp
10091d21:	8b ec                	mov    ebp,esp
10091d23:	56                   	push   esi
10091d24:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10091d27:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10091d2a:	85 f6                	test   esi,esi
10091d2c:	75 13                	jne    0x10091d41
10091d2e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10091d34:	85 c0                	test   eax,eax
10091d36:	74 06                	je     0x10091d3e
10091d38:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10091d3e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10091d41:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10091d47:	85 c9                	test   ecx,ecx
10091d49:	74 07                	je     0x10091d52
10091d4b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10091d4e:	85 c0                	test   eax,eax
10091d50:	75 27                	jne    0x10091d79
10091d52:	68 1c 01 00 00       	push   0x11c
10091d57:	51                   	push   ecx
10091d58:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10091d5e:	83 c4 08             	add    esp,0x8
10091d61:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10091d64:	85 c0                	test   eax,eax
10091d66:	74 0c                	je     0x10091d74
10091d68:	c7 00 e4 11 1c 10    	mov    DWORD PTR [eax],0x101c11e4
10091d6e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10091d71:	5e                   	pop    esi
10091d72:	5d                   	pop    ebp
10091d73:	c3                   	ret
10091d74:	33 c0                	xor    eax,eax
10091d76:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10091d79:	5e                   	pop    esi
10091d7a:	5d                   	pop    ebp
10091d7b:	c3                   	ret
