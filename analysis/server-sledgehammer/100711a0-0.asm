
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100711a0 <.text+0x701a0>:
100711a0:	55                   	push   ebp
100711a1:	8b ec                	mov    ebp,esp
100711a3:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100711a6:	8b 08                	mov    ecx,DWORD PTR [eax]
100711a8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100711ad:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100711b3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100711b6:	89 48 18             	mov    DWORD PTR [eax+0x18],ecx
100711b9:	c7 40 08 00 00 00 00 	mov    DWORD PTR [eax+0x8],0x0
100711c0:	c7 40 0c ff ff ff ff 	mov    DWORD PTR [eax+0xc],0xffffffff
100711c7:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
100711ce:	c7 40 14 ff ff ff ff 	mov    DWORD PTR [eax+0x14],0xffffffff
100711d5:	c7 40 1c ff ff ff ff 	mov    DWORD PTR [eax+0x1c],0xffffffff
100711dc:	c7 00 02 00 00 00    	mov    DWORD PTR [eax],0x2
100711e2:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
100711e9:	c7 40 20 12 00 00 00 	mov    DWORD PTR [eax+0x20],0x12
100711f0:	c7 40 28 01 00 00 00 	mov    DWORD PTR [eax+0x28],0x1
100711f7:	b8 01 00 00 00       	mov    eax,0x1
100711fc:	5d                   	pop    ebp
100711fd:	c2 04 00             	ret    0x4
