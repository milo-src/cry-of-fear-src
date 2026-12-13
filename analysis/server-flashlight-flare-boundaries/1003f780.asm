
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003f780 <.text+0x3e780>:
1003f780:	55                   	push   ebp
1003f781:	8b ec                	mov    ebp,esp
1003f783:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1003f786:	8b 10                	mov    edx,DWORD PTR [eax]
1003f788:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003f78d:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
1003f793:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1003f796:	89 50 18             	mov    DWORD PTR [eax+0x18],edx
1003f799:	c7 40 08 b0 8c 1a 10 	mov    DWORD PTR [eax+0x8],0x101a8cb0
1003f7a0:	c7 40 0c c8 00 00 00 	mov    DWORD PTR [eax+0xc],0xc8
1003f7a7:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
1003f7ae:	c7 40 14 ff ff ff ff 	mov    DWORD PTR [eax+0x14],0xffffffff
1003f7b5:	c7 40 1c 64 00 00 00 	mov    DWORD PTR [eax+0x1c],0x64
1003f7bc:	c7 00 04 00 00 00    	mov    DWORD PTR [eax],0x4
1003f7c2:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
1003f7c9:	c7 40 24 00 00 00 00 	mov    DWORD PTR [eax+0x24],0x0
1003f7d0:	c7 81 68 01 00 00 01 	mov    DWORD PTR [ecx+0x168],0x1
1003f7d7:	00 00 00 
1003f7da:	c7 40 20 01 00 00 00 	mov    DWORD PTR [eax+0x20],0x1
1003f7e1:	c7 40 28 01 00 00 00 	mov    DWORD PTR [eax+0x28],0x1
1003f7e8:	b8 01 00 00 00       	mov    eax,0x1
1003f7ed:	5d                   	pop    ebp
1003f7ee:	c2 04 00             	ret    0x4
