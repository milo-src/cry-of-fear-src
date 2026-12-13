
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1004b6a0 <.text+0x4a6a0>:
1004b6a0:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1004b6a3:	8b 88 ec 01 00 00    	mov    ecx,DWORD PTR [eax+0x1ec]
1004b6a9:	85 c9                	test   ecx,ecx
1004b6ab:	74 14                	je     0x1004b6c1
1004b6ad:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004b6b2:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1004b6b8:	03 c1                	add    eax,ecx
1004b6ba:	50                   	push   eax
1004b6bb:	e8 70 b3 0c 00       	call   0x10116a30
1004b6c0:	59                   	pop    ecx
1004b6c1:	c3                   	ret
