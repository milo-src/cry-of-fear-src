
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005ccc0 <.text+0x5bcc0>:
1005ccc0:	55                   	push   ebp
1005ccc1:	8b ec                	mov    ebp,esp
1005ccc3:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1005ccc6:	8b 08                	mov    ecx,DWORD PTR [eax]
1005ccc8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005cccd:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1005ccd3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1005ccd6:	89 48 18             	mov    DWORD PTR [eax+0x18],ecx
1005ccd9:	c7 40 08 00 00 00 00 	mov    DWORD PTR [eax+0x8],0x0
1005cce0:	c7 40 0c ff ff ff ff 	mov    DWORD PTR [eax+0xc],0xffffffff
1005cce7:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
1005ccee:	c7 40 14 ff ff ff ff 	mov    DWORD PTR [eax+0x14],0xffffffff
1005ccf5:	c7 40 1c ff ff ff ff 	mov    DWORD PTR [eax+0x1c],0xffffffff
1005ccfc:	c7 00 02 00 00 00    	mov    DWORD PTR [eax],0x2
1005cd02:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
1005cd09:	c7 40 20 0c 00 00 00 	mov    DWORD PTR [eax+0x20],0xc
1005cd10:	c7 40 28 01 00 00 00 	mov    DWORD PTR [eax+0x28],0x1
1005cd17:	b8 01 00 00 00       	mov    eax,0x1
1005cd1c:	5d                   	pop    ebp
1005cd1d:	c2 04 00             	ret    0x4
