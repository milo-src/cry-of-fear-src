
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10065e10 <.text+0x64e10>:
10065e10:	55                   	push   ebp
10065e11:	8b ec                	mov    ebp,esp
10065e13:	56                   	push   esi
10065e14:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10065e17:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10065e1a:	85 f6                	test   esi,esi
10065e1c:	75 13                	jne    0x10065e31
10065e1e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10065e24:	85 c0                	test   eax,eax
10065e26:	74 06                	je     0x10065e2e
10065e28:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10065e2e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10065e31:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10065e37:	85 c9                	test   ecx,ecx
10065e39:	74 07                	je     0x10065e42
10065e3b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10065e3e:	85 c0                	test   eax,eax
10065e40:	75 27                	jne    0x10065e69
10065e42:	68 e0 00 00 00       	push   0xe0
10065e47:	51                   	push   ecx
10065e48:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10065e4e:	83 c4 08             	add    esp,0x8
10065e51:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10065e54:	85 c0                	test   eax,eax
10065e56:	74 0c                	je     0x10065e64
10065e58:	c7 00 80 78 1b 10    	mov    DWORD PTR [eax],0x101b7880
10065e5e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10065e61:	5e                   	pop    esi
10065e62:	5d                   	pop    ebp
10065e63:	c3                   	ret
10065e64:	33 c0                	xor    eax,eax
10065e66:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10065e69:	5e                   	pop    esi
10065e6a:	5d                   	pop    ebp
10065e6b:	c3                   	ret
