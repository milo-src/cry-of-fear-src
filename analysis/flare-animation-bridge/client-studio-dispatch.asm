
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1004c6c0 <.text+0x4b6c0>:
1004c6c0:	55                   	push   ebp
1004c6c1:	8b ec                	mov    ebp,esp
1004c6c3:	81 ec 44 02 00 00    	sub    esp,0x244
1004c6c9:	a1 00 06 19 10       	mov    eax,ds:0x10190600
1004c6ce:	33 c5                	xor    eax,ebp
1004c6d0:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1004c6d3:	53                   	push   ebx
1004c6d4:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
1004c6d7:	56                   	push   esi
1004c6d8:	57                   	push   edi
1004c6d9:	8b 7d 0c             	mov    edi,DWORD PTR [ebp+0xc]
1004c6dc:	68 30 96 14 10       	push   0x10149630
1004c6e1:	c6 85 d7 fd ff ff 00 	mov    BYTE PTR [ebp-0x229],0x0
1004c6e8:	ff b7 94 0b 00 00    	push   DWORD PTR [edi+0xb94]
1004c6ee:	e8 fd 75 08 00       	call   0x100d3cf0
1004c6f3:	0f b6 8d d7 fd ff ff 	movzx  ecx,BYTE PTR [ebp-0x229]
1004c6fa:	83 c4 08             	add    esp,0x8
1004c6fd:	85 c0                	test   eax,eax
1004c6ff:	ba 01 00 00 00       	mov    edx,0x1
1004c704:	0f 45 ca             	cmovne ecx,edx
1004c707:	89 8d e4 fd ff ff    	mov    DWORD PTR [ebp-0x21c],ecx
1004c70d:	ff 15 d4 26 1b 10    	call   DWORD PTR ds:0x101b26d4
1004c713:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1004c716:	81 c1 77 ec ff ff    	add    ecx,0xffffec77
1004c71c:	83 f9 5d             	cmp    ecx,0x5d
1004c71f:	0f 87 59 0a 00 00    	ja     0x1004d17e
1004c725:	0f b6 89 d8 d1 04 10 	movzx  ecx,BYTE PTR [ecx+0x1004d1d8]
1004c72c:	ff 24 8d 94 d1 04 10 	jmp    DWORD PTR [ecx*4+0x1004d194]
