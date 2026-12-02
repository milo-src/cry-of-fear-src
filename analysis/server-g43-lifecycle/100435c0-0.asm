
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100435c0 <.text+0x425c0>:
100435c0:	55                   	push   ebp
100435c1:	8b ec                	mov    ebp,esp
100435c3:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100435c6:	8b 10                	mov    edx,DWORD PTR [eax]
100435c8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100435cd:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
100435d3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100435d6:	89 50 18             	mov    DWORD PTR [eax+0x18],edx
100435d9:	c7 40 08 94 03 1b 10 	mov    DWORD PTR [eax+0x8],0x101b0394
100435e0:	c7 40 0c 28 00 00 00 	mov    DWORD PTR [eax+0xc],0x28
100435e7:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
100435ee:	c7 40 14 ff ff ff ff 	mov    DWORD PTR [eax+0x14],0xffffffff
100435f5:	c7 40 1c 0a 00 00 00 	mov    DWORD PTR [eax+0x1c],0xa
100435fc:	c7 00 04 00 00 00    	mov    DWORD PTR [eax],0x4
10043602:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
10043609:	c7 40 24 00 00 00 00 	mov    DWORD PTR [eax+0x24],0x0
10043610:	c7 81 68 01 00 00 1a 	mov    DWORD PTR [ecx+0x168],0x1a
10043617:	00 00 00 
1004361a:	c7 40 20 1a 00 00 00 	mov    DWORD PTR [eax+0x20],0x1a
10043621:	c7 40 28 05 00 00 00 	mov    DWORD PTR [eax+0x28],0x5
10043628:	b8 01 00 00 00       	mov    eax,0x1
1004362d:	5d                   	pop    ebp
1004362e:	c2 04 00             	ret    0x4
