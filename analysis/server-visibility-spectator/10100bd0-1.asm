
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10100bd0 <.text+0xffbd0>:
10100bd0:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10100bd3:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x4000000
10100bda:	00 00 04 
10100bdd:	75 0d                	jne    0x10100bec
10100bdf:	c7 80 a8 01 00 00 00 	mov    DWORD PTR [eax+0x1a8],0x4000000
10100be6:	00 00 04 
10100be9:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10100bec:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
10100bf3:	00 00 00 
10100bf6:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10100bf9:	c7 80 08 01 00 00 08 	mov    DWORD PTR [eax+0x108],0x8
10100c00:	00 00 00 
10100c03:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10100c06:	83 b8 88 01 00 00 00 	cmp    DWORD PTR [eax+0x188],0x0
10100c0d:	0f 85 cd fe ff ff    	jne    0x10100ae0
10100c13:	c3                   	ret
