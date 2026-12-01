
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b7f30 <.text+0xb6f30>:
100b7f30:	55                   	push   ebp
100b7f31:	8b ec                	mov    ebp,esp
100b7f33:	56                   	push   esi
100b7f34:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100b7f37:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100b7f3a:	85 f6                	test   esi,esi
100b7f3c:	75 13                	jne    0x100b7f51
100b7f3e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100b7f44:	85 c0                	test   eax,eax
100b7f46:	74 06                	je     0x100b7f4e
100b7f48:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100b7f4e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100b7f51:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100b7f57:	85 c9                	test   ecx,ecx
100b7f59:	74 07                	je     0x100b7f62
100b7f5b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100b7f5e:	85 c0                	test   eax,eax
100b7f60:	75 27                	jne    0x100b7f89
100b7f62:	68 dc 00 00 00       	push   0xdc
100b7f67:	51                   	push   ecx
100b7f68:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100b7f6e:	83 c4 08             	add    esp,0x8
100b7f71:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100b7f74:	85 c0                	test   eax,eax
100b7f76:	74 0c                	je     0x100b7f84
100b7f78:	c7 00 2c 33 1d 10    	mov    DWORD PTR [eax],0x101d332c
100b7f7e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100b7f81:	5e                   	pop    esi
100b7f82:	5d                   	pop    ebp
100b7f83:	c3                   	ret
100b7f84:	33 c0                	xor    eax,eax
100b7f86:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100b7f89:	5e                   	pop    esi
100b7f8a:	5d                   	pop    ebp
100b7f8b:	c3                   	ret
