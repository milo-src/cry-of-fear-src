
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10099110 <.text+0x98110>:
10099110:	8b 89 dc 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1dc]
10099116:	85 c9                	test   ecx,ecx
10099118:	74 14                	je     0x1009912e
1009911a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009911f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10099125:	03 c1                	add    eax,ecx
10099127:	50                   	push   eax
10099128:	e8 03 d9 07 00       	call   0x10116a30
1009912d:	59                   	pop    ecx
1009912e:	c3                   	ret
