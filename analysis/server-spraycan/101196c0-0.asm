
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

101196c0 <.text+0x1186c0>:
101196c0:	55                   	push   ebp
101196c1:	8b ec                	mov    ebp,esp
101196c3:	83 7d 14 00          	cmp    DWORD PTR [ebp+0x14],0x0
101196c7:	56                   	push   esi
101196c8:	8b 75 10             	mov    esi,DWORD PTR [ebp+0x10]
101196cb:	75 17                	jne    0x101196e4
101196cd:	85 f6                	test   esi,esi
101196cf:	0f 88 9c 00 00 00    	js     0x10119771
101196d5:	8b 34 f5 44 b9 21 10 	mov    esi,DWORD PTR [esi*8+0x1021b944]
101196dc:	85 f6                	test   esi,esi
101196de:	0f 88 8d 00 00 00    	js     0x10119771
101196e4:	57                   	push   edi
101196e5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
101196e8:	f3 0f 10 47 10       	movss  xmm0,DWORD PTR [edi+0x10]
101196ed:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
101196f4:	9f                   	lahf
101196f5:	f6 c4 44             	test   ah,0x44
101196f8:	7b 76                	jnp    0x10119770
101196fa:	6a 00                	push   0x0
101196fc:	6a 00                	push   0x0
101196fe:	6a 17                	push   0x17
10119700:	6a 00                	push   0x0
10119702:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10119708:	6a 70                	push   0x70
1011970a:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10119710:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10119713:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10119719:	f3 0f 10 47 14       	movss  xmm0,DWORD PTR [edi+0x14]
1011971e:	83 c4 14             	add    esp,0x14
10119721:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10119726:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1011972c:	f3 0f 10 47 18       	movss  xmm0,DWORD PTR [edi+0x18]
10119731:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10119736:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1011973c:	f3 0f 10 47 1c       	movss  xmm0,DWORD PTR [edi+0x1c]
10119741:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10119746:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1011974c:	ff 77 30             	push   DWORD PTR [edi+0x30]
1011974f:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
10119755:	98                   	cwde
10119756:	50                   	push   eax
10119757:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1011975d:	56                   	push   esi
1011975e:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10119764:	83 c4 10             	add    esp,0x10
10119767:	5f                   	pop    edi
10119768:	5e                   	pop    esi
10119769:	5d                   	pop    ebp
1011976a:	ff 25 04 30 22 10    	jmp    DWORD PTR ds:0x10223004
10119770:	5f                   	pop    edi
10119771:	5e                   	pop    esi
10119772:	5d                   	pop    ebp
10119773:	c3                   	ret
