
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10065660 <.text+0x64660>:
10065660:	8b 81 60 01 00 00    	mov    eax,DWORD PTR [ecx+0x160]
10065666:	80 b8 ea 21 00 00 00 	cmp    BYTE PTR [eax+0x21ea],0x0
1006566d:	75 17                	jne    0x10065686
1006566f:	c7 81 f8 01 00 00 00 	mov    DWORD PTR [ecx+0x1f8],0x0
10065676:	00 00 00 
10065679:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006567c:	c7 80 94 02 00 00 00 	mov    DWORD PTR [eax+0x294],0x0
10065683:	00 00 00 
10065686:	8b 01                	mov    eax,DWORD PTR [ecx]
10065688:	51                   	push   ecx
10065689:	c7 41 78 30 54 06 10 	mov    DWORD PTR [ecx+0x78],0x10065430
10065690:	c7 04 24 66 66 a6 3f 	mov    DWORD PTR [esp],0x3fa66666
10065697:	ff 50 08             	call   DWORD PTR [eax+0x8]
1006569a:	c3                   	ret
