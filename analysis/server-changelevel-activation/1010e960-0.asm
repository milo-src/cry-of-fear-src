
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010e960 <.text+0x10d960>:
1010e960:	8b 49 14             	mov    ecx,DWORD PTR [ecx+0x14]
1010e963:	85 c9                	test   ecx,ecx
1010e965:	74 0e                	je     0x1010e975
1010e967:	8b 01                	mov    eax,DWORD PTR [ecx]
1010e969:	ff 50 40             	call   DWORD PTR [eax+0x40]
1010e96c:	83 e0 02             	and    eax,0x2
1010e96f:	0d 80 00 00 00       	or     eax,0x80
1010e974:	c3                   	ret
1010e975:	b8 02 00 00 00       	mov    eax,0x2
1010e97a:	0d 80 00 00 00       	or     eax,0x80
1010e97f:	c3                   	ret
