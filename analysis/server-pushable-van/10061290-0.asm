
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10061290 <.text+0x60290>:
10061290:	8b 49 14             	mov    ecx,DWORD PTR [ecx+0x14]
10061293:	85 c9                	test   ecx,ecx
10061295:	74 0c                	je     0x100612a3
10061297:	8b 01                	mov    eax,DWORD PTR [ecx]
10061299:	ff 50 40             	call   DWORD PTR [eax+0x40]
1006129c:	83 e0 02             	and    eax,0x2
1006129f:	83 c8 10             	or     eax,0x10
100612a2:	c3                   	ret
100612a3:	b8 02 00 00 00       	mov    eax,0x2
100612a8:	83 c8 10             	or     eax,0x10
100612ab:	c3                   	ret
