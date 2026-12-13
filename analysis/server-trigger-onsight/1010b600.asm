
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010b600 <.text+0x10a600>:
1010b600:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1010b603:	8b 80 a4 01 00 00    	mov    eax,DWORD PTR [eax+0x1a4]
1010b609:	a9 00 00 01 00       	test   eax,0x10000
1010b60e:	74 0d                	je     0x1010b61d
1010b610:	e8 1b a5 00 00       	call   0x10115b30
1010b615:	f7 d8                	neg    eax
1010b617:	1b c0                	sbb    eax,eax
1010b619:	83 e0 02             	and    eax,0x2
1010b61c:	c3                   	ret
1010b61d:	c1 e8 0e             	shr    eax,0xe
1010b620:	83 e0 02             	and    eax,0x2
1010b623:	c3                   	ret
