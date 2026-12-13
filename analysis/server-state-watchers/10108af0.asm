
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10108af0 <.text+0x107af0>:
10108af0:	55                   	push   ebp
10108af1:	8b ec                	mov    ebp,esp
10108af3:	56                   	push   esi
10108af4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10108af7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10108afa:	85 f6                	test   esi,esi
10108afc:	75 13                	jne    0x10108b11
10108afe:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10108b04:	85 c0                	test   eax,eax
10108b06:	74 06                	je     0x10108b0e
10108b08:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10108b0e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10108b11:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10108b17:	85 c9                	test   ecx,ecx
10108b19:	74 07                	je     0x10108b22
10108b1b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10108b1e:	85 c0                	test   eax,eax
10108b20:	75 27                	jne    0x10108b49
10108b22:	68 80 01 00 00       	push   0x180
10108b27:	51                   	push   ecx
10108b28:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10108b2e:	83 c4 08             	add    esp,0x8
10108b31:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10108b34:	85 c0                	test   eax,eax
10108b36:	74 0c                	je     0x10108b44
10108b38:	c7 00 5c 0f 1e 10    	mov    DWORD PTR [eax],0x101e0f5c
10108b3e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108b41:	5e                   	pop    esi
10108b42:	5d                   	pop    ebp
10108b43:	c3                   	ret
10108b44:	33 c0                	xor    eax,eax
10108b46:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108b49:	5e                   	pop    esi
10108b4a:	5d                   	pop    ebp
10108b4b:	c3                   	ret
