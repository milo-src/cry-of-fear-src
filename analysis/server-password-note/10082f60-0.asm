
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10082f60 <.text+0x81f60>:
10082f60:	55                   	push   ebp
10082f61:	8b ec                	mov    ebp,esp
10082f63:	56                   	push   esi
10082f64:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10082f67:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10082f6a:	85 f6                	test   esi,esi
10082f6c:	75 13                	jne    0x10082f81
10082f6e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10082f74:	85 c0                	test   eax,eax
10082f76:	74 06                	je     0x10082f7e
10082f78:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10082f7e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10082f81:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10082f87:	85 c9                	test   ecx,ecx
10082f89:	74 07                	je     0x10082f92
10082f8b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10082f8e:	85 c0                	test   eax,eax
10082f90:	75 27                	jne    0x10082fb9
10082f92:	68 08 01 00 00       	push   0x108
10082f97:	51                   	push   ecx
10082f98:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10082f9e:	83 c4 08             	add    esp,0x8
10082fa1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10082fa4:	85 c0                	test   eax,eax
10082fa6:	74 0c                	je     0x10082fb4
10082fa8:	c7 00 a4 df 1b 10    	mov    DWORD PTR [eax],0x101bdfa4
10082fae:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10082fb1:	5e                   	pop    esi
10082fb2:	5d                   	pop    ebp
10082fb3:	c3                   	ret
10082fb4:	33 c0                	xor    eax,eax
10082fb6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10082fb9:	5e                   	pop    esi
10082fba:	5d                   	pop    ebp
10082fbb:	c3                   	ret
