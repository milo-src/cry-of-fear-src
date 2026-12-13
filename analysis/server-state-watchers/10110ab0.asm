
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10110ab0 <.text+0x10fab0>:
10110ab0:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10110ab3:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
10110aba:	00 00 00 
10110abd:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10110ac0:	83 b8 cc 01 00 00 00 	cmp    DWORD PTR [eax+0x1cc],0x0
10110ac7:	74 0d                	je     0x10110ad6
10110ac9:	8b 01                	mov    eax,DWORD PTR [ecx]
10110acb:	51                   	push   ecx
10110acc:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
10110ad3:	ff 50 08             	call   DWORD PTR [eax+0x8]
10110ad6:	c3                   	ret
