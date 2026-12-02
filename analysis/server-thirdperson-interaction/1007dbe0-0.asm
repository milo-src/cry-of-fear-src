
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007dbe0 <.text+0x7cbe0>:
1007dbe0:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1007dbe3:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
1007dbe9:	85 c9                	test   ecx,ecx
1007dbeb:	74 14                	je     0x1007dc01
1007dbed:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007dbf2:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1007dbf8:	03 c1                	add    eax,ecx
1007dbfa:	50                   	push   eax
1007dbfb:	e8 90 8d 09 00       	call   0x10116990
1007dc00:	59                   	pop    ecx
1007dc01:	c3                   	ret
