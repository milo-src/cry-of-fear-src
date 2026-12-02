
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003c700 <.text+0x3b700>:
1003c700:	55                   	push   ebp
1003c701:	8b ec                	mov    ebp,esp
1003c703:	83 ec 0c             	sub    esp,0xc
1003c706:	56                   	push   esi
1003c707:	6a 00                	push   0x0
1003c709:	68 ff 00 00 00       	push   0xff
1003c70e:	83 ec 08             	sub    esp,0x8
1003c711:	c7 45 f4 00 00 00 43 	mov    DWORD PTR [ebp-0xc],0x43000000
1003c718:	8b f1                	mov    esi,ecx
1003c71a:	c7 45 f8 00 00 00 43 	mov    DWORD PTR [ebp-0x8],0x43000000
1003c721:	8d 45 f4             	lea    eax,[ebp-0xc]
1003c724:	c7 45 fc 00 00 00 43 	mov    DWORD PTR [ebp-0x4],0x43000000
1003c72b:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1003c732:	00 
1003c733:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
1003c73a:	50                   	push   eax
1003c73b:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
1003c741:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
1003c748:	c7 86 48 01 00 00 00 	mov    DWORD PTR [esi+0x148],0x0
1003c74f:	00 00 00 
1003c752:	c7 86 40 01 00 00 00 	mov    DWORD PTR [esi+0x140],0x0
1003c759:	00 00 00 
1003c75c:	e8 9f d4 0d 00       	call   0x10119c00
1003c761:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003c767:	83 c4 18             	add    esp,0x18
1003c76a:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
1003c76d:	f3 0f 10 81 60 02 00 	movss  xmm0,DWORD PTR [ecx+0x260]
1003c774:	00 
1003c775:	0f 2e 05 e0 1e 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1ee0
1003c77c:	9f                   	lahf
1003c77d:	f6 c4 44             	test   ah,0x44
1003c780:	7a 0a                	jp     0x1003c78c
1003c782:	c7 81 60 02 00 00 00 	mov    DWORD PTR [ecx+0x260],0x0
1003c789:	00 00 00 
1003c78c:	8b 06                	mov    eax,DWORD PTR [esi]
1003c78e:	8b ce                	mov    ecx,esi
1003c790:	6a 00                	push   0x0
1003c792:	6a 01                	push   0x1
1003c794:	6a 01                	push   0x1
1003c796:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003c79c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003c7a1:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003c7a5:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1003c7ac:	10 
1003c7ad:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003c7b3:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
1003c7ba:	00 
1003c7bb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003c7c0:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003c7c4:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1003c7cb:	10 
1003c7cc:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1003c7d3:	00 
1003c7d4:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1003c7db:	00 
1003c7dc:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003c7e3:	00 
1003c7e4:	5e                   	pop    esi
1003c7e5:	8b e5                	mov    esp,ebp
1003c7e7:	5d                   	pop    ebp
1003c7e8:	c3                   	ret
