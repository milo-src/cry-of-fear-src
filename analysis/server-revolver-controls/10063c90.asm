
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10063c90 <.text+0x62c90>:
10063c90:	55                   	push   ebp
10063c91:	8b ec                	mov    ebp,esp
10063c93:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10063c96:	8b 10                	mov    edx,DWORD PTR [eax]
10063c98:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10063c9d:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
10063ca3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10063ca6:	89 50 18             	mov    DWORD PTR [eax+0x18],edx
10063ca9:	c7 40 08 d8 72 1b 10 	mov    DWORD PTR [eax+0x8],0x101b72d8
10063cb0:	c7 40 0c 32 00 00 00 	mov    DWORD PTR [eax+0xc],0x32
10063cb7:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
10063cbe:	c7 40 14 ff ff ff ff 	mov    DWORD PTR [eax+0x14],0xffffffff
10063cc5:	c7 40 1c 05 00 00 00 	mov    DWORD PTR [eax+0x1c],0x5
10063ccc:	c7 00 04 00 00 00    	mov    DWORD PTR [eax],0x4
10063cd2:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
10063cd9:	c7 40 24 00 00 00 00 	mov    DWORD PTR [eax+0x24],0x0
10063ce0:	c7 81 68 01 00 00 15 	mov    DWORD PTR [ecx+0x168],0x15
10063ce7:	00 00 00 
10063cea:	c7 40 20 15 00 00 00 	mov    DWORD PTR [eax+0x20],0x15
10063cf1:	c7 40 28 05 00 00 00 	mov    DWORD PTR [eax+0x28],0x5
10063cf8:	b8 01 00 00 00       	mov    eax,0x1
10063cfd:	5d                   	pop    ebp
10063cfe:	c2 04 00             	ret    0x4
