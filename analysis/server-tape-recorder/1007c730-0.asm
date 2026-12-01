
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007c730 <.text+0x7b730>:
1007c730:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1007c733:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
1007c739:	85 c9                	test   ecx,ecx
1007c73b:	74 0f                	je     0x1007c74c
1007c73d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007c742:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1007c748:	03 c1                	add    eax,ecx
1007c74a:	eb 05                	jmp    0x1007c751
1007c74c:	b8 c8 4a 1b 10       	mov    eax,0x101b4ac8
1007c751:	50                   	push   eax
1007c752:	e8 39 a2 09 00       	call   0x10116990
1007c757:	68 8c c3 1b 10       	push   0x101bc38c
1007c75c:	e8 2f a2 09 00       	call   0x10116990
1007c761:	68 a0 c3 1b 10       	push   0x101bc3a0
1007c766:	e8 c5 a2 09 00       	call   0x10116a30
1007c76b:	68 b4 c3 1b 10       	push   0x101bc3b4
1007c770:	e8 bb a2 09 00       	call   0x10116a30
1007c775:	68 c8 c3 1b 10       	push   0x101bc3c8
1007c77a:	e8 b1 a2 09 00       	call   0x10116a30
1007c77f:	83 c4 14             	add    esp,0x14
1007c782:	c3                   	ret
