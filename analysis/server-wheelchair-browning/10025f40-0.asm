
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10025f40 <.text+0x24f40>:
10025f40:	55                   	push   ebp
10025f41:	8b ec                	mov    ebp,esp
10025f43:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10025f46:	8b 10                	mov    edx,DWORD PTR [eax]
10025f48:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10025f4d:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
10025f53:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10025f56:	89 50 18             	mov    DWORD PTR [eax+0x18],edx
10025f59:	c7 40 08 c4 b5 1a 10 	mov    DWORD PTR [eax+0x8],0x101ab5c4
10025f60:	c7 40 0c 82 00 00 00 	mov    DWORD PTR [eax+0xc],0x82
10025f67:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
10025f6e:	c7 40 14 ff ff ff ff 	mov    DWORD PTR [eax+0x14],0xffffffff
10025f75:	c7 40 1c 0d 00 00 00 	mov    DWORD PTR [eax+0x1c],0xd
10025f7c:	c7 00 04 00 00 00    	mov    DWORD PTR [eax],0x4
10025f82:	c7 40 04 02 00 00 00 	mov    DWORD PTR [eax+0x4],0x2
10025f89:	c7 40 24 00 00 00 00 	mov    DWORD PTR [eax+0x24],0x0
10025f90:	c7 81 68 01 00 00 14 	mov    DWORD PTR [ecx+0x168],0x14
10025f97:	00 00 00 
10025f9a:	c7 40 20 14 00 00 00 	mov    DWORD PTR [eax+0x20],0x14
10025fa1:	c7 40 28 05 00 00 00 	mov    DWORD PTR [eax+0x28],0x5
10025fa8:	b8 01 00 00 00       	mov    eax,0x1
10025fad:	5d                   	pop    ebp
10025fae:	c2 04 00             	ret    0x4
