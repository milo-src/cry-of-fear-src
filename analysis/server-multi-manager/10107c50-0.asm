
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10107c50 <.text+0x106c50>:
10107c50:	55                   	push   ebp
10107c51:	8b ec                	mov    ebp,esp
10107c53:	56                   	push   esi
10107c54:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10107c57:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10107c5a:	85 f6                	test   esi,esi
10107c5c:	75 13                	jne    0x10107c71
10107c5e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10107c64:	85 c0                	test   eax,eax
10107c66:	74 06                	je     0x10107c6e
10107c68:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10107c6e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10107c71:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10107c77:	85 c9                	test   ecx,ecx
10107c79:	74 07                	je     0x10107c82
10107c7b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10107c7e:	85 c0                	test   eax,eax
10107c80:	75 27                	jne    0x10107ca9
10107c82:	68 90 01 00 00       	push   0x190
10107c87:	51                   	push   ecx
10107c88:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10107c8e:	83 c4 08             	add    esp,0x8
10107c91:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10107c94:	85 c0                	test   eax,eax
10107c96:	74 0c                	je     0x10107ca4
10107c98:	c7 00 e4 08 1e 10    	mov    DWORD PTR [eax],0x101e08e4
10107c9e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10107ca1:	5e                   	pop    esi
10107ca2:	5d                   	pop    ebp
10107ca3:	c3                   	ret
10107ca4:	33 c0                	xor    eax,eax
10107ca6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10107ca9:	5e                   	pop    esi
10107caa:	5d                   	pop    ebp
10107cab:	c3                   	ret
