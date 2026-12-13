
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002bee0 <.text+0x2aee0>:
1002bee0:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1002bee3:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
1002bee9:	85 c9                	test   ecx,ecx
1002beeb:	74 15                	je     0x1002bf02
1002beed:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002bef2:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1002bef8:	03 c1                	add    eax,ecx
1002befa:	50                   	push   eax
1002befb:	e8 90 aa 0e 00       	call   0x10116990
1002bf00:	59                   	pop    ecx
1002bf01:	c3                   	ret
1002bf02:	b8 f4 9a 1a 10       	mov    eax,0x101a9af4
1002bf07:	50                   	push   eax
1002bf08:	e8 83 aa 0e 00       	call   0x10116990
1002bf0d:	59                   	pop    ecx
1002bf0e:	c3                   	ret
