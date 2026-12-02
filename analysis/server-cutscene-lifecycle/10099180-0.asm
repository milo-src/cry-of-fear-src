
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10099180 <.text+0x98180>:
10099180:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10099183:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
10099189:	85 c9                	test   ecx,ecx
1009918b:	74 14                	je     0x100991a1
1009918d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10099192:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10099198:	03 c1                	add    eax,ecx
1009919a:	50                   	push   eax
1009919b:	e8 f0 d7 07 00       	call   0x10116990
100991a0:	59                   	pop    ecx
100991a1:	c3                   	ret
