
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10066260 <.text+0x65260>:
10066260:	55                   	push   ebp
10066261:	8b ec                	mov    ebp,esp
10066263:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10066266:	8b 10                	mov    edx,DWORD PTR [eax]
10066268:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006626d:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
10066273:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10066276:	89 50 18             	mov    DWORD PTR [eax+0x18],edx
10066279:	c7 40 08 fc 77 1b 10 	mov    DWORD PTR [eax+0x8],0x101b77fc
10066280:	c7 40 0c 32 00 00 00 	mov    DWORD PTR [eax+0xc],0x32
10066287:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
1006628e:	c7 40 14 ff ff ff ff 	mov    DWORD PTR [eax+0x14],0xffffffff
10066295:	c7 40 1c 05 00 00 00 	mov    DWORD PTR [eax+0x1c],0x5
1006629c:	c7 00 04 00 00 00    	mov    DWORD PTR [eax],0x4
100662a2:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
100662a9:	c7 40 24 00 00 00 00 	mov    DWORD PTR [eax+0x24],0x0
100662b0:	c7 81 68 01 00 00 0b 	mov    DWORD PTR [ecx+0x168],0xb
100662b7:	00 00 00 
100662ba:	c7 40 20 0b 00 00 00 	mov    DWORD PTR [eax+0x20],0xb
100662c1:	c7 40 28 05 00 00 00 	mov    DWORD PTR [eax+0x28],0x5
100662c8:	b8 01 00 00 00       	mov    eax,0x1
100662cd:	5d                   	pop    ebp
100662ce:	c2 04 00             	ret    0x4
