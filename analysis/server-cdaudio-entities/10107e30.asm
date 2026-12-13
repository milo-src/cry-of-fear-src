
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10107e30 <.text+0x106e30>:
10107e30:	55                   	push   ebp
10107e31:	8b ec                	mov    ebp,esp
10107e33:	56                   	push   esi
10107e34:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10107e37:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10107e3a:	85 f6                	test   esi,esi
10107e3c:	75 13                	jne    0x10107e51
10107e3e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10107e44:	85 c0                	test   eax,eax
10107e46:	74 06                	je     0x10107e4e
10107e48:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10107e4e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10107e51:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10107e57:	85 c9                	test   ecx,ecx
10107e59:	74 07                	je     0x10107e62
10107e5b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10107e5e:	85 c0                	test   eax,eax
10107e60:	75 27                	jne    0x10107e89
10107e62:	68 dc 00 00 00       	push   0xdc
10107e67:	51                   	push   ecx
10107e68:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10107e6e:	83 c4 08             	add    esp,0x8
10107e71:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10107e74:	85 c0                	test   eax,eax
10107e76:	74 0c                	je     0x10107e84
10107e78:	c7 00 8c 1c 1e 10    	mov    DWORD PTR [eax],0x101e1c8c
10107e7e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10107e81:	5e                   	pop    esi
10107e82:	5d                   	pop    ebp
10107e83:	c3                   	ret
10107e84:	33 c0                	xor    eax,eax
10107e86:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10107e89:	5e                   	pop    esi
10107e8a:	5d                   	pop    ebp
10107e8b:	c3                   	ret
