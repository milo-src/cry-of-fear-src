
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002c7a0 <.text+0x2b7a0>:
1002c7a0:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1002c7a3:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
1002c7a9:	85 c9                	test   ecx,ecx
1002c7ab:	74 15                	je     0x1002c7c2
1002c7ad:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002c7b2:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1002c7b8:	03 c1                	add    eax,ecx
1002c7ba:	50                   	push   eax
1002c7bb:	e8 d0 a1 0e 00       	call   0x10116990
1002c7c0:	59                   	pop    ecx
1002c7c1:	c3                   	ret
1002c7c2:	b8 64 cb 1a 10       	mov    eax,0x101acb64
1002c7c7:	50                   	push   eax
1002c7c8:	e8 c3 a1 0e 00       	call   0x10116990
1002c7cd:	59                   	pop    ecx
1002c7ce:	c3                   	ret
