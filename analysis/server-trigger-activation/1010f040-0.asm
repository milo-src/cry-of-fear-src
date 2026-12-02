
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010f040 <.text+0x10e040>:
1010f040:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1010f043:	8b 88 ec 01 00 00    	mov    ecx,DWORD PTR [eax+0x1ec]
1010f049:	85 c9                	test   ecx,ecx
1010f04b:	74 14                	je     0x1010f061
1010f04d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010f052:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010f058:	03 c1                	add    eax,ecx
1010f05a:	50                   	push   eax
1010f05b:	e8 d0 79 00 00       	call   0x10116a30
1010f060:	59                   	pop    ecx
1010f061:	c3                   	ret
