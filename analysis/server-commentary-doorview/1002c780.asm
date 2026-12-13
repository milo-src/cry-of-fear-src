
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002c780 <.text+0x2b780>:
1002c780:	8b 49 14             	mov    ecx,DWORD PTR [ecx+0x14]
1002c783:	85 c9                	test   ecx,ecx
1002c785:	74 0c                	je     0x1002c793
1002c787:	8b 01                	mov    eax,DWORD PTR [ecx]
1002c789:	ff 50 40             	call   DWORD PTR [eax+0x40]
1002c78c:	83 e0 02             	and    eax,0x2
1002c78f:	83 c8 08             	or     eax,0x8
1002c792:	c3                   	ret
1002c793:	b8 02 00 00 00       	mov    eax,0x2
1002c798:	83 c8 08             	or     eax,0x8
1002c79b:	c3                   	ret
