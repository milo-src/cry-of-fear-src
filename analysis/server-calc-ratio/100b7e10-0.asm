
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b7e10 <.text+0xb6e10>:
100b7e10:	55                   	push   ebp
100b7e11:	8b ec                	mov    ebp,esp
100b7e13:	56                   	push   esi
100b7e14:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100b7e17:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100b7e1a:	85 f6                	test   esi,esi
100b7e1c:	75 13                	jne    0x100b7e31
100b7e1e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100b7e24:	85 c0                	test   eax,eax
100b7e26:	74 06                	je     0x100b7e2e
100b7e28:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100b7e2e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100b7e31:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100b7e37:	85 c9                	test   ecx,ecx
100b7e39:	74 07                	je     0x100b7e42
100b7e3b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100b7e3e:	85 c0                	test   eax,eax
100b7e40:	75 27                	jne    0x100b7e69
100b7e42:	68 dc 00 00 00       	push   0xdc
100b7e47:	51                   	push   ecx
100b7e48:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100b7e4e:	83 c4 08             	add    esp,0x8
100b7e51:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100b7e54:	85 c0                	test   eax,eax
100b7e56:	74 0c                	je     0x100b7e64
100b7e58:	c7 00 cc 2f 1d 10    	mov    DWORD PTR [eax],0x101d2fcc
100b7e5e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100b7e61:	5e                   	pop    esi
100b7e62:	5d                   	pop    ebp
100b7e63:	c3                   	ret
100b7e64:	33 c0                	xor    eax,eax
100b7e66:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100b7e69:	5e                   	pop    esi
100b7e6a:	5d                   	pop    ebp
100b7e6b:	c3                   	ret
