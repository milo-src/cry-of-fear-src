
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10083940 <.text+0x82940>:
10083940:	55                   	push   ebp
10083941:	8b ec                	mov    ebp,esp
10083943:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10083946:	8b 10                	mov    edx,DWORD PTR [eax]
10083948:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1008394d:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
10083953:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10083956:	89 50 18             	mov    DWORD PTR [eax+0x18],edx
10083959:	c7 40 08 64 df 1a 10 	mov    DWORD PTR [eax+0x8],0x101adf64
10083960:	c7 40 0c b4 00 00 00 	mov    DWORD PTR [eax+0xc],0xb4
10083967:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
1008396e:	c7 40 14 ff ff ff ff 	mov    DWORD PTR [eax+0x14],0xffffffff
10083975:	c7 40 1c 12 00 00 00 	mov    DWORD PTR [eax+0x1c],0x12
1008397c:	c7 00 04 00 00 00    	mov    DWORD PTR [eax],0x4
10083982:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
10083989:	c7 40 24 00 00 00 00 	mov    DWORD PTR [eax+0x24],0x0
10083990:	c7 81 68 01 00 00 13 	mov    DWORD PTR [ecx+0x168],0x13
10083997:	00 00 00 
1008399a:	c7 40 20 13 00 00 00 	mov    DWORD PTR [eax+0x20],0x13
100839a1:	c7 40 28 05 00 00 00 	mov    DWORD PTR [eax+0x28],0x5
100839a8:	b8 01 00 00 00       	mov    eax,0x1
100839ad:	5d                   	pop    ebp
100839ae:	c2 04 00             	ret    0x4
