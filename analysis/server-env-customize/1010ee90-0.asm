
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010ee90 <.text+0x10de90>:
1010ee90:	8b 89 e0 00 00 00    	mov    ecx,DWORD PTR [ecx+0xe0]
1010ee96:	85 c9                	test   ecx,ecx
1010ee98:	74 14                	je     0x1010eeae
1010ee9a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010ee9f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010eea5:	03 c1                	add    eax,ecx
1010eea7:	50                   	push   eax
1010eea8:	e8 e3 7a 00 00       	call   0x10116990
1010eead:	59                   	pop    ecx
1010eeae:	c3                   	ret
