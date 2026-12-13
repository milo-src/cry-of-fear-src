
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10050e40 <.text+0x4fe40>:
10050e40:	55                   	push   ebp
10050e41:	8b ec                	mov    ebp,esp
10050e43:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10050e46:	8b 10                	mov    edx,DWORD PTR [eax]
10050e48:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10050e4d:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
10050e53:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10050e56:	89 50 18             	mov    DWORD PTR [eax+0x18],edx
10050e59:	c7 40 08 6c 25 1b 10 	mov    DWORD PTR [eax+0x8],0x101b256c
10050e60:	c7 40 0c c8 00 00 00 	mov    DWORD PTR [eax+0xc],0xc8
10050e67:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
10050e6e:	c7 40 14 ff ff ff ff 	mov    DWORD PTR [eax+0x14],0xffffffff
10050e75:	c7 40 1c 14 00 00 00 	mov    DWORD PTR [eax+0x1c],0x14
10050e7c:	c7 00 04 00 00 00    	mov    DWORD PTR [eax],0x4
10050e82:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
10050e89:	c7 40 24 00 00 00 00 	mov    DWORD PTR [eax+0x24],0x0
10050e90:	c7 81 68 01 00 00 09 	mov    DWORD PTR [ecx+0x168],0x9
10050e97:	00 00 00 
10050e9a:	c7 40 20 09 00 00 00 	mov    DWORD PTR [eax+0x20],0x9
10050ea1:	c7 40 28 05 00 00 00 	mov    DWORD PTR [eax+0x28],0x5
10050ea8:	b8 01 00 00 00       	mov    eax,0x1
10050ead:	5d                   	pop    ebp
10050eae:	c2 04 00             	ret    0x4
