
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10083440 <.text+0x82440>:
10083440:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10083443:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
10083449:	85 c9                	test   ecx,ecx
1008344b:	74 15                	je     0x10083462
1008344d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10083452:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10083458:	03 c1                	add    eax,ecx
1008345a:	50                   	push   eax
1008345b:	e8 30 35 09 00       	call   0x10116990
10083460:	59                   	pop    ecx
10083461:	c3                   	ret
10083462:	b8 e0 e0 1b 10       	mov    eax,0x101be0e0
10083467:	50                   	push   eax
10083468:	e8 23 35 09 00       	call   0x10116990
1008346d:	59                   	pop    ecx
1008346e:	c3                   	ret
