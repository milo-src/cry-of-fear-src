
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10117800 <.text+0x116800>:
10117800:	55                   	push   ebp
10117801:	8b ec                	mov    ebp,esp
10117803:	57                   	push   edi
10117804:	8b 7d 10             	mov    edi,DWORD PTR [ebp+0x10]
10117807:	57                   	push   edi
10117808:	e8 13 29 00 00       	call   0x1011a120
1011780d:	83 c4 04             	add    esp,0x4
10117810:	85 c0                	test   eax,eax
10117812:	0f 84 b7 00 00 00    	je     0x101178cf
10117818:	83 3d ec 2e 22 10 01 	cmp    DWORD PTR ds:0x10222eec,0x1
1011781f:	75 0b                	jne    0x1011782c
10117821:	33 c0                	xor    eax,eax
10117823:	81 ff f7 00 00 00    	cmp    edi,0xf7
10117829:	0f 44 f8             	cmove  edi,eax
1011782c:	56                   	push   esi
1011782d:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10117830:	6a 00                	push   0x0
10117832:	56                   	push   esi
10117833:	6a 17                	push   0x17
10117835:	6a 04                	push   0x4
10117837:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1011783d:	6a 65                	push   0x65
1011783f:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10117845:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
10117849:	83 c4 10             	add    esp,0x10
1011784c:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10117851:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10117857:	f3 0f 10 46 04       	movss  xmm0,DWORD PTR [esi+0x4]
1011785c:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10117861:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10117867:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
1011786c:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10117871:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10117877:	8b 75 0c             	mov    esi,DWORD PTR [ebp+0xc]
1011787a:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
1011787e:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10117883:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10117889:	f3 0f 10 46 04       	movss  xmm0,DWORD PTR [esi+0x4]
1011788e:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10117893:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10117899:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
1011789e:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
101178a3:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
101178a9:	57                   	push   edi
101178aa:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
101178b0:	b9 ff 00 00 00       	mov    ecx,0xff
101178b5:	39 4d 14             	cmp    DWORD PTR [ebp+0x14],ecx
101178b8:	0f 4c 4d 14          	cmovl  ecx,DWORD PTR [ebp+0x14]
101178bc:	51                   	push   ecx
101178bd:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
101178c3:	83 c4 0c             	add    esp,0xc
101178c6:	5e                   	pop    esi
101178c7:	5f                   	pop    edi
101178c8:	5d                   	pop    ebp
101178c9:	ff 25 04 30 22 10    	jmp    DWORD PTR ds:0x10223004
101178cf:	5f                   	pop    edi
101178d0:	5d                   	pop    ebp
101178d1:	c3                   	ret
