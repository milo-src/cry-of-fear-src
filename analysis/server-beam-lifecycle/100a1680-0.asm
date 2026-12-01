
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a1680 <.text+0xa0680>:
100a1680:	55                   	push   ebp
100a1681:	8b ec                	mov    ebp,esp
100a1683:	56                   	push   esi
100a1684:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100a1687:	8b d1                	mov    edx,ecx
100a1689:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a168c:	f6 80 a8 01 00 00 28 	test   BYTE PTR [eax+0x1a8],0x28
100a1693:	74 34                	je     0x100a16c9
100a1695:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
100a1698:	8b 88 9c 01 00 00    	mov    ecx,DWORD PTR [eax+0x19c]
100a169e:	85 c9                	test   ecx,ecx
100a16a0:	74 17                	je     0x100a16b9
100a16a2:	8b 49 7c             	mov    ecx,DWORD PTR [ecx+0x7c]
100a16a5:	51                   	push   ecx
100a16a6:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a16ad:	6a 03                	push   0x3
100a16af:	8b 01                	mov    eax,DWORD PTR [ecx]
100a16b1:	52                   	push   edx
100a16b2:	56                   	push   esi
100a16b3:	ff 90 e8 00 00 00    	call   DWORD PTR [eax+0xe8]
100a16b9:	68 44 0d 1c 10       	push   0x101c0d44
100a16be:	6a 01                	push   0x1
100a16c0:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100a16c6:	83 c4 08             	add    esp,0x8
100a16c9:	5e                   	pop    esi
100a16ca:	5d                   	pop    ebp
100a16cb:	c2 04 00             	ret    0x4
