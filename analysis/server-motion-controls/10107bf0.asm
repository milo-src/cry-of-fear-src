
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10107bf0 <.text+0x106bf0>:
10107bf0:	55                   	push   ebp
10107bf1:	8b ec                	mov    ebp,esp
10107bf3:	56                   	push   esi
10107bf4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10107bf7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10107bfa:	85 f6                	test   esi,esi
10107bfc:	75 13                	jne    0x10107c11
10107bfe:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10107c04:	85 c0                	test   eax,eax
10107c06:	74 06                	je     0x10107c0e
10107c08:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10107c0e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10107c11:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10107c17:	85 c9                	test   ecx,ecx
10107c19:	74 07                	je     0x10107c22
10107c1b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10107c1e:	85 c0                	test   eax,eax
10107c20:	75 27                	jne    0x10107c49
10107c22:	68 fc 00 00 00       	push   0xfc
10107c27:	51                   	push   ecx
10107c28:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10107c2e:	83 c4 08             	add    esp,0x8
10107c31:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10107c34:	85 c0                	test   eax,eax
10107c36:	74 0c                	je     0x10107c44
10107c38:	c7 00 b0 38 1e 10    	mov    DWORD PTR [eax],0x101e38b0
10107c3e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10107c41:	5e                   	pop    esi
10107c42:	5d                   	pop    ebp
10107c43:	c3                   	ret
10107c44:	33 c0                	xor    eax,eax
10107c46:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10107c49:	5e                   	pop    esi
10107c4a:	5d                   	pop    ebp
10107c4b:	c3                   	ret
