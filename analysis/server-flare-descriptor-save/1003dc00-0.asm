
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003dc00 <.text+0x3cc00>:
1003dc00:	55                   	push   ebp
1003dc01:	8b ec                	mov    ebp,esp
1003dc03:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1003dc06:	8b 08                	mov    ecx,DWORD PTR [eax]
1003dc08:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003dc0d:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1003dc13:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1003dc16:	89 48 18             	mov    DWORD PTR [eax+0x18],ecx
1003dc19:	c7 40 08 7c f1 1a 10 	mov    DWORD PTR [eax+0x8],0x101af17c
1003dc20:	c7 40 0c 05 00 00 00 	mov    DWORD PTR [eax+0xc],0x5
1003dc27:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
1003dc2e:	c7 40 14 ff ff ff ff 	mov    DWORD PTR [eax+0x14],0xffffffff
1003dc35:	c7 40 1c ff ff ff ff 	mov    DWORD PTR [eax+0x1c],0xffffffff
1003dc3c:	c7 00 02 00 00 00    	mov    DWORD PTR [eax],0x2
1003dc42:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
1003dc49:	c7 40 20 0d 00 00 00 	mov    DWORD PTR [eax+0x20],0xd
1003dc50:	c7 40 28 01 00 00 00 	mov    DWORD PTR [eax+0x28],0x1
1003dc57:	b8 01 00 00 00       	mov    eax,0x1
1003dc5c:	5d                   	pop    ebp
1003dc5d:	c2 04 00             	ret    0x4
