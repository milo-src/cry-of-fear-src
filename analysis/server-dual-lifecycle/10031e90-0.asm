
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10031e90 <.text+0x30e90>:
10031e90:	55                   	push   ebp
10031e91:	8b ec                	mov    ebp,esp
10031e93:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10031e96:	8b 08                	mov    ecx,DWORD PTR [eax]
10031e98:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10031e9d:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10031ea3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10031ea6:	89 48 18             	mov    DWORD PTR [eax+0x18],ecx
10031ea9:	c7 40 08 00 00 00 00 	mov    DWORD PTR [eax+0x8],0x0
10031eb0:	c7 40 0c ff ff ff ff 	mov    DWORD PTR [eax+0xc],0xffffffff
10031eb7:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
10031ebe:	c7 40 14 ff ff ff ff 	mov    DWORD PTR [eax+0x14],0xffffffff
10031ec5:	c7 40 1c ff ff ff ff 	mov    DWORD PTR [eax+0x1c],0xffffffff
10031ecc:	c7 00 02 00 00 00    	mov    DWORD PTR [eax],0x2
10031ed2:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
10031ed9:	c7 40 20 0f 00 00 00 	mov    DWORD PTR [eax+0x20],0xf
10031ee0:	c7 40 28 01 00 00 00 	mov    DWORD PTR [eax+0x28],0x1
10031ee7:	c7 40 24 02 00 00 00 	mov    DWORD PTR [eax+0x24],0x2
10031eee:	b8 01 00 00 00       	mov    eax,0x1
10031ef3:	5d                   	pop    ebp
10031ef4:	c2 04 00             	ret    0x4
