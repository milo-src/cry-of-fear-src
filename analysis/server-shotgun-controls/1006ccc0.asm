
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1006ccc0 <.text+0x6bcc0>:
1006ccc0:	55                   	push   ebp
1006ccc1:	8b ec                	mov    ebp,esp
1006ccc3:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1006ccc6:	8b 10                	mov    edx,DWORD PTR [eax]
1006ccc8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006cccd:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
1006ccd3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1006ccd6:	89 50 18             	mov    DWORD PTR [eax+0x18],edx
1006ccd9:	c7 40 08 e0 91 1b 10 	mov    DWORD PTR [eax+0x8],0x101b91e0
1006cce0:	c7 40 0c 32 00 00 00 	mov    DWORD PTR [eax+0xc],0x32
1006cce7:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
1006ccee:	c7 40 14 ff ff ff ff 	mov    DWORD PTR [eax+0x14],0xffffffff
1006ccf5:	c7 40 1c 05 00 00 00 	mov    DWORD PTR [eax+0x1c],0x5
1006ccfc:	c7 00 05 00 00 00    	mov    DWORD PTR [eax],0x5
1006cd02:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
1006cd09:	c7 40 24 00 00 00 00 	mov    DWORD PTR [eax+0x24],0x0
1006cd10:	c7 81 68 01 00 00 04 	mov    DWORD PTR [ecx+0x168],0x4
1006cd17:	00 00 00 
1006cd1a:	c7 40 20 04 00 00 00 	mov    DWORD PTR [eax+0x20],0x4
1006cd21:	c7 40 28 14 00 00 00 	mov    DWORD PTR [eax+0x28],0x14
1006cd28:	b8 01 00 00 00       	mov    eax,0x1
1006cd2d:	5d                   	pop    ebp
1006cd2e:	c2 04 00             	ret    0x4
