
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100bda10 <.text+0xbca10>:
100bda10:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
100bda13:	8b 82 a8 01 00 00    	mov    eax,DWORD PTR [edx+0x1a8]
100bda19:	a9 00 02 00 00       	test   eax,0x200
100bda1e:	74 0b                	je     0x100bda2b
100bda20:	05 00 fe ff ff       	add    eax,0xfffffe00
100bda25:	89 82 a8 01 00 00    	mov    DWORD PTR [edx+0x1a8],eax
100bda2b:	b8 01 00 00 00       	mov    eax,0x1
100bda30:	c7 81 28 02 00 00 05 	mov    DWORD PTR [ecx+0x228],0x5
100bda37:	00 00 00 
100bda3a:	c3                   	ret
