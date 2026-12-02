
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10026d10 <.text+0x25d10>:
10026d10:	55                   	push   ebp
10026d11:	8b ec                	mov    ebp,esp
10026d13:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10026d16:	8b 08                	mov    ecx,DWORD PTR [eax]
10026d18:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10026d1d:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10026d23:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10026d26:	89 48 18             	mov    DWORD PTR [eax+0x18],ecx
10026d29:	c7 40 08 00 00 00 00 	mov    DWORD PTR [eax+0x8],0x0
10026d30:	c7 40 0c ff ff ff ff 	mov    DWORD PTR [eax+0xc],0xffffffff
10026d37:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
10026d3e:	c7 40 14 ff ff ff ff 	mov    DWORD PTR [eax+0x14],0xffffffff
10026d45:	c7 40 1c ff ff ff ff 	mov    DWORD PTR [eax+0x1c],0xffffffff
10026d4c:	c7 00 06 00 00 00    	mov    DWORD PTR [eax],0x6
10026d52:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
10026d59:	c7 40 20 05 00 00 00 	mov    DWORD PTR [eax+0x20],0x5
10026d60:	c7 40 28 01 00 00 00 	mov    DWORD PTR [eax+0x28],0x1
10026d67:	b8 01 00 00 00       	mov    eax,0x1
10026d6c:	5d                   	pop    ebp
10026d6d:	c2 04 00             	ret    0x4
