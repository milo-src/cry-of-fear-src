
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100501a0 <.text+0x4f1a0>:
100501a0:	55                   	push   ebp
100501a1:	8b ec                	mov    ebp,esp
100501a3:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100501a6:	8b 10                	mov    edx,DWORD PTR [eax]
100501a8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100501ad:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
100501b3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100501b6:	89 50 18             	mov    DWORD PTR [eax+0x18],edx
100501b9:	c7 40 08 00 00 00 00 	mov    DWORD PTR [eax+0x8],0x0
100501c0:	c7 40 0c ff ff ff ff 	mov    DWORD PTR [eax+0xc],0xffffffff
100501c7:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
100501ce:	c7 40 14 ff ff ff ff 	mov    DWORD PTR [eax+0x14],0xffffffff
100501d5:	c7 40 1c ff ff ff ff 	mov    DWORD PTR [eax+0x1c],0xffffffff
100501dc:	c7 00 04 00 00 00    	mov    DWORD PTR [eax],0x4
100501e2:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
100501e9:	c7 40 24 80 00 00 00 	mov    DWORD PTR [eax+0x24],0x80
100501f0:	c7 81 68 01 00 00 0a 	mov    DWORD PTR [ecx+0x168],0xa
100501f7:	00 00 00 
100501fa:	c7 40 20 0a 00 00 00 	mov    DWORD PTR [eax+0x20],0xa
10050201:	c7 40 28 05 00 00 00 	mov    DWORD PTR [eax+0x28],0x5
10050208:	b8 01 00 00 00       	mov    eax,0x1
1005020d:	5d                   	pop    ebp
1005020e:	c2 04 00             	ret    0x4
