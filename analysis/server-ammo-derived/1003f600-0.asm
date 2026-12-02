
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003f600 <.text+0x3e600>:
1003f600:	55                   	push   ebp
1003f601:	8b ec                	mov    ebp,esp
1003f603:	56                   	push   esi
1003f604:	8b f1                	mov    esi,ecx
1003f606:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1003f609:	6a 00                	push   0x0
1003f60b:	68 c8 00 00 00       	push   0xc8
1003f610:	68 b0 8c 1a 10       	push   0x101a8cb0
1003f615:	8b 01                	mov    eax,DWORD PTR [ecx]
1003f617:	6a 64                	push   0x64
1003f619:	ff 90 94 00 00 00    	call   DWORD PTR [eax+0x94]
1003f61f:	83 f8 ff             	cmp    eax,0xffffffff
1003f622:	74 38                	je     0x1003f65c
1003f624:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003f627:	6a 64                	push   0x64
1003f629:	6a 00                	push   0x0
1003f62b:	83 ec 08             	sub    esp,0x8
1003f62e:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1003f635:	3f 
1003f636:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1003f63d:	68 3c b5 1a 10       	push   0x101ab53c
1003f642:	6a 03                	push   0x3
1003f644:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003f64a:	e8 a1 d3 0b 00       	call   0x100fc9f0
1003f64f:	83 c4 1c             	add    esp,0x1c
1003f652:	b8 01 00 00 00       	mov    eax,0x1
1003f657:	5e                   	pop    esi
1003f658:	5d                   	pop    ebp
1003f659:	c2 04 00             	ret    0x4
1003f65c:	33 c0                	xor    eax,eax
1003f65e:	5e                   	pop    esi
1003f65f:	5d                   	pop    ebp
1003f660:	c2 04 00             	ret    0x4
