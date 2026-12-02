
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10025610 <.text+0x24610>:
10025610:	55                   	push   ebp
10025611:	8b ec                	mov    ebp,esp
10025613:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10025616:	8b 08                	mov    ecx,DWORD PTR [eax]
10025618:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002561d:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10025623:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10025626:	89 48 18             	mov    DWORD PTR [eax+0x18],ecx
10025629:	c7 40 08 00 00 00 00 	mov    DWORD PTR [eax+0x8],0x0
10025630:	c7 40 0c ff ff ff ff 	mov    DWORD PTR [eax+0xc],0xffffffff
10025637:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
1002563e:	c7 40 14 ff ff ff ff 	mov    DWORD PTR [eax+0x14],0xffffffff
10025645:	c7 40 1c ff ff ff ff 	mov    DWORD PTR [eax+0x1c],0xffffffff
1002564c:	c7 00 02 00 00 00    	mov    DWORD PTR [eax],0x2
10025652:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
10025659:	c7 40 20 10 00 00 00 	mov    DWORD PTR [eax+0x20],0x10
10025660:	c7 40 28 01 00 00 00 	mov    DWORD PTR [eax+0x28],0x1
10025667:	b8 01 00 00 00       	mov    eax,0x1
1002566c:	5d                   	pop    ebp
1002566d:	c2 04 00             	ret    0x4
