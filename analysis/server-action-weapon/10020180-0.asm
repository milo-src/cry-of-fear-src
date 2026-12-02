
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10020180 <.text+0x1f180>:
10020180:	55                   	push   ebp
10020181:	8b ec                	mov    ebp,esp
10020183:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10020186:	8b 08                	mov    ecx,DWORD PTR [eax]
10020188:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002018d:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10020193:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10020196:	89 48 18             	mov    DWORD PTR [eax+0x18],ecx
10020199:	c7 40 08 00 00 00 00 	mov    DWORD PTR [eax+0x8],0x0
100201a0:	c7 40 0c ff ff ff ff 	mov    DWORD PTR [eax+0xc],0xffffffff
100201a7:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
100201ae:	c7 40 14 ff ff ff ff 	mov    DWORD PTR [eax+0x14],0xffffffff
100201b5:	c7 40 1c ff ff ff ff 	mov    DWORD PTR [eax+0x1c],0xffffffff
100201bc:	c7 00 00 00 00 00    	mov    DWORD PTR [eax],0x0
100201c2:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
100201c9:	c7 40 20 11 00 00 00 	mov    DWORD PTR [eax+0x20],0x11
100201d0:	c7 40 28 01 00 00 00 	mov    DWORD PTR [eax+0x28],0x1
100201d7:	c7 40 24 40 00 00 00 	mov    DWORD PTR [eax+0x24],0x40
100201de:	b8 01 00 00 00       	mov    eax,0x1
100201e3:	5d                   	pop    ebp
100201e4:	c2 04 00             	ret    0x4
