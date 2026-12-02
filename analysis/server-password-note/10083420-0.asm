
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10083420 <.text+0x82420>:
10083420:	8b 49 14             	mov    ecx,DWORD PTR [ecx+0x14]
10083423:	85 c9                	test   ecx,ecx
10083425:	74 0c                	je     0x10083433
10083427:	8b 01                	mov    eax,DWORD PTR [ecx]
10083429:	ff 50 40             	call   DWORD PTR [eax+0x40]
1008342c:	83 e0 02             	and    eax,0x2
1008342f:	83 c8 08             	or     eax,0x8
10083432:	c3                   	ret
10083433:	b8 02 00 00 00       	mov    eax,0x2
10083438:	83 c8 08             	or     eax,0x8
1008343b:	c3                   	ret
