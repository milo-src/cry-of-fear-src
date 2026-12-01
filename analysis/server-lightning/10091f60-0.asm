
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10091f60 <.text+0x90f60>:
10091f60:	55                   	push   ebp
10091f61:	8b ec                	mov    ebp,esp
10091f63:	56                   	push   esi
10091f64:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10091f67:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10091f6a:	85 f6                	test   esi,esi
10091f6c:	75 13                	jne    0x10091f81
10091f6e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10091f74:	85 c0                	test   eax,eax
10091f76:	74 06                	je     0x10091f7e
10091f78:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10091f7e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10091f81:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10091f87:	85 c9                	test   ecx,ecx
10091f89:	74 07                	je     0x10091f92
10091f8b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10091f8e:	85 c0                	test   eax,eax
10091f90:	75 27                	jne    0x10091fb9
10091f92:	68 10 01 00 00       	push   0x110
10091f97:	51                   	push   ecx
10091f98:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10091f9e:	83 c4 08             	add    esp,0x8
10091fa1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10091fa4:	85 c0                	test   eax,eax
10091fa6:	74 0c                	je     0x10091fb4
10091fa8:	c7 00 5c 0d 1c 10    	mov    DWORD PTR [eax],0x101c0d5c
10091fae:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10091fb1:	5e                   	pop    esi
10091fb2:	5d                   	pop    ebp
10091fb3:	c3                   	ret
10091fb4:	33 c0                	xor    eax,eax
10091fb6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10091fb9:	5e                   	pop    esi
10091fba:	5d                   	pop    ebp
10091fbb:	c3                   	ret
