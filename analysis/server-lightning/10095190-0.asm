
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10095190 <.text+0x94190>:
10095190:	55                   	push   ebp
10095191:	8b ec                	mov    ebp,esp
10095193:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10095196:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10095199:	83 b8 b4 00 00 00 00 	cmp    DWORD PTR [eax+0xb4],0x0
100951a0:	74 10                	je     0x100951b2
100951a2:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x20000000
100951a9:	00 00 20 
100951ac:	75 04                	jne    0x100951b2
100951ae:	33 c0                	xor    eax,eax
100951b0:	5d                   	pop    ebp
100951b1:	c3                   	ret
100951b2:	b8 01 00 00 00       	mov    eax,0x1
100951b7:	5d                   	pop    ebp
100951b8:	c3                   	ret
