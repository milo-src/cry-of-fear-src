
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007aa00 <.text+0x79a00>:
1007aa00:	55                   	push   ebp
1007aa01:	8b ec                	mov    ebp,esp
1007aa03:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1007aa06:	8b 08                	mov    ecx,DWORD PTR [eax]
1007aa08:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007aa0d:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1007aa13:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1007aa16:	89 48 18             	mov    DWORD PTR [eax+0x18],ecx
1007aa19:	c7 40 08 38 be 1b 10 	mov    DWORD PTR [eax+0x8],0x101bbe38
1007aa20:	c7 40 0c 0a 00 00 00 	mov    DWORD PTR [eax+0xc],0xa
1007aa27:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
1007aa2e:	c7 40 14 ff ff ff ff 	mov    DWORD PTR [eax+0x14],0xffffffff
1007aa35:	c7 40 1c ff ff ff ff 	mov    DWORD PTR [eax+0x1c],0xffffffff
1007aa3c:	c7 00 03 00 00 00    	mov    DWORD PTR [eax],0x3
1007aa42:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
1007aa49:	c7 40 20 08 00 00 00 	mov    DWORD PTR [eax+0x20],0x8
1007aa50:	c7 40 28 01 00 00 00 	mov    DWORD PTR [eax+0x28],0x1
1007aa57:	c7 40 24 40 00 00 00 	mov    DWORD PTR [eax+0x24],0x40
1007aa5e:	b8 01 00 00 00       	mov    eax,0x1
1007aa63:	5d                   	pop    ebp
1007aa64:	c2 04 00             	ret    0x4
