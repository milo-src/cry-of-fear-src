
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100798b0 <.text+0x788b0>:
100798b0:	55                   	push   ebp
100798b1:	8b ec                	mov    ebp,esp
100798b3:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100798b6:	8b 08                	mov    ecx,DWORD PTR [eax]
100798b8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100798bd:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100798c3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100798c6:	89 48 18             	mov    DWORD PTR [eax+0x18],ecx
100798c9:	c7 40 08 00 00 00 00 	mov    DWORD PTR [eax+0x8],0x0
100798d0:	c7 40 0c ff ff ff ff 	mov    DWORD PTR [eax+0xc],0xffffffff
100798d7:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
100798de:	c7 40 14 ff ff ff ff 	mov    DWORD PTR [eax+0x14],0xffffffff
100798e5:	c7 40 1c ff ff ff ff 	mov    DWORD PTR [eax+0x1c],0xffffffff
100798ec:	c7 00 00 00 00 00    	mov    DWORD PTR [eax],0x0
100798f2:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
100798f9:	c7 40 20 06 00 00 00 	mov    DWORD PTR [eax+0x20],0x6
10079900:	c7 40 28 01 00 00 00 	mov    DWORD PTR [eax+0x28],0x1
10079907:	b8 01 00 00 00       	mov    eax,0x1
1007990c:	5d                   	pop    ebp
1007990d:	c2 04 00             	ret    0x4
