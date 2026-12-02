
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005a490 <.text+0x59490>:
1005a490:	55                   	push   ebp
1005a491:	8b ec                	mov    ebp,esp
1005a493:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1005a496:	8b 10                	mov    edx,DWORD PTR [eax]
1005a498:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005a49d:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
1005a4a3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1005a4a6:	89 50 18             	mov    DWORD PTR [eax+0x18],edx
1005a4a9:	c7 40 08 30 f5 1a 10 	mov    DWORD PTR [eax+0x8],0x101af530
1005a4b0:	c7 40 0c 2c 01 00 00 	mov    DWORD PTR [eax+0xc],0x12c
1005a4b7:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
1005a4be:	c7 40 14 ff ff ff ff 	mov    DWORD PTR [eax+0x14],0xffffffff
1005a4c5:	c7 40 1c 1e 00 00 00 	mov    DWORD PTR [eax+0x1c],0x1e
1005a4cc:	c7 00 04 00 00 00    	mov    DWORD PTR [eax],0x4
1005a4d2:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
1005a4d9:	c7 40 24 00 00 00 00 	mov    DWORD PTR [eax+0x24],0x0
1005a4e0:	c7 81 68 01 00 00 1b 	mov    DWORD PTR [ecx+0x168],0x1b
1005a4e7:	00 00 00 
1005a4ea:	c7 40 20 1b 00 00 00 	mov    DWORD PTR [eax+0x20],0x1b
1005a4f1:	c7 40 28 05 00 00 00 	mov    DWORD PTR [eax+0x28],0x5
1005a4f8:	b8 01 00 00 00       	mov    eax,0x1
1005a4fd:	5d                   	pop    ebp
1005a4fe:	c2 04 00             	ret    0x4
