
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10023760 <.text+0x22760>:
10023760:	55                   	push   ebp
10023761:	8b ec                	mov    ebp,esp
10023763:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10023766:	8b 08                	mov    ecx,DWORD PTR [eax]
10023768:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002376d:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10023773:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10023776:	89 48 18             	mov    DWORD PTR [eax+0x18],ecx
10023779:	c7 40 08 00 00 00 00 	mov    DWORD PTR [eax+0x8],0x0
10023780:	c7 40 0c ff ff ff ff 	mov    DWORD PTR [eax+0xc],0xffffffff
10023787:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
1002378e:	c7 40 14 ff ff ff ff 	mov    DWORD PTR [eax+0x14],0xffffffff
10023795:	c7 40 1c ff ff ff ff 	mov    DWORD PTR [eax+0x1c],0xffffffff
1002379c:	c7 00 02 00 00 00    	mov    DWORD PTR [eax],0x2
100237a2:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
100237a9:	c7 40 20 19 00 00 00 	mov    DWORD PTR [eax+0x20],0x19
100237b0:	c7 40 28 01 00 00 00 	mov    DWORD PTR [eax+0x28],0x1
100237b7:	b8 01 00 00 00       	mov    eax,0x1
100237bc:	5d                   	pop    ebp
100237bd:	c2 04 00             	ret    0x4
