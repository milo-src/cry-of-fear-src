
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10091c60 <.text+0x90c60>:
10091c60:	55                   	push   ebp
10091c61:	8b ec                	mov    ebp,esp
10091c63:	56                   	push   esi
10091c64:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10091c67:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10091c6a:	85 f6                	test   esi,esi
10091c6c:	75 13                	jne    0x10091c81
10091c6e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10091c74:	85 c0                	test   eax,eax
10091c76:	74 06                	je     0x10091c7e
10091c78:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10091c7e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10091c81:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10091c87:	85 c9                	test   ecx,ecx
10091c89:	74 07                	je     0x10091c92
10091c8b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10091c8e:	85 c0                	test   eax,eax
10091c90:	75 27                	jne    0x10091cb9
10091c92:	68 dc 00 00 00       	push   0xdc
10091c97:	51                   	push   ecx
10091c98:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10091c9e:	83 c4 08             	add    esp,0x8
10091ca1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10091ca4:	85 c0                	test   eax,eax
10091ca6:	74 0c                	je     0x10091cb4
10091ca8:	c7 00 18 22 1c 10    	mov    DWORD PTR [eax],0x101c2218
10091cae:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10091cb1:	5e                   	pop    esi
10091cb2:	5d                   	pop    ebp
10091cb3:	c3                   	ret
10091cb4:	33 c0                	xor    eax,eax
10091cb6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10091cb9:	5e                   	pop    esi
10091cba:	5d                   	pop    ebp
10091cbb:	c3                   	ret
