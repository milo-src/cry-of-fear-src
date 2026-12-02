
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100210d0 <.text+0x200d0>:
100210d0:	55                   	push   ebp
100210d1:	8b ec                	mov    ebp,esp
100210d3:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100210d6:	8b 08                	mov    ecx,DWORD PTR [eax]
100210d8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100210dd:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100210e3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100210e6:	89 48 18             	mov    DWORD PTR [eax+0x18],ecx
100210e9:	c7 40 08 00 00 00 00 	mov    DWORD PTR [eax+0x8],0x0
100210f0:	c7 40 0c ff ff ff ff 	mov    DWORD PTR [eax+0xc],0xffffffff
100210f7:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
100210fe:	c7 40 14 ff ff ff ff 	mov    DWORD PTR [eax+0x14],0xffffffff
10021105:	c7 40 1c ff ff ff ff 	mov    DWORD PTR [eax+0x1c],0xffffffff
1002110c:	c7 00 02 00 00 00    	mov    DWORD PTR [eax],0x2
10021112:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
10021119:	c7 40 20 18 00 00 00 	mov    DWORD PTR [eax+0x20],0x18
10021120:	c7 40 28 01 00 00 00 	mov    DWORD PTR [eax+0x28],0x1
10021127:	b8 01 00 00 00       	mov    eax,0x1
1002112c:	5d                   	pop    ebp
1002112d:	c2 04 00             	ret    0x4
