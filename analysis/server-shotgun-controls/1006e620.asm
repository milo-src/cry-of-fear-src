
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1006e620 <.text+0x6d620>:
1006e620:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006e625:	56                   	push   esi
1006e626:	8b f1                	mov    esi,ecx
1006e628:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1006e62c:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1006e633:	00 
1006e634:	0f 2f c1             	comiss xmm0,xmm1
1006e637:	0f 87 ab 00 00 00    	ja     0x1006e6e8
1006e63d:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1006e644:	00 
1006e645:	0f 2f c1             	comiss xmm0,xmm1
1006e648:	0f 87 9a 00 00 00    	ja     0x1006e6e8
1006e64e:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1006e655:	0f 85 8d 00 00 00    	jne    0x1006e6e8
1006e65b:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1006e662:	0f 85 80 00 00 00    	jne    0x1006e6e8
1006e668:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1006e66f:	75 77                	jne    0x1006e6e8
1006e671:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1006e677:	0f 57 c0             	xorps  xmm0,xmm0
1006e67a:	0f 2f 81 f0 21 00 00 	comiss xmm0,DWORD PTR [ecx+0x21f0]
1006e681:	73 65                	jae    0x1006e6e8
1006e683:	8b 01                	mov    eax,DWORD PTR [ecx]
1006e685:	51                   	push   ecx
1006e686:	c7 04 24 1f 85 6b 3e 	mov    DWORD PTR [esp],0x3e6b851f
1006e68d:	ff 50 08             	call   DWORD PTR [eax+0x8]
1006e690:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006e696:	8b ce                	mov    ecx,esi
1006e698:	6a 00                	push   0x0
1006e69a:	6a 01                	push   0x1
1006e69c:	6a 12                	push   0x12
1006e69e:	c7 40 78 40 8b 0e 10 	mov    DWORD PTR [eax+0x78],0x100e8b40
1006e6a5:	8b 06                	mov    eax,DWORD PTR [esi]
1006e6a7:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006e6ad:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1006e6b3:	6a 00                	push   0x0
1006e6b5:	68 ec 91 1b 10       	push   0x101b91ec
1006e6ba:	e8 81 bb 07 00       	call   0x100ea240
1006e6bf:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006e6c4:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006e6c8:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1006e6cf:	10 
1006e6d0:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1006e6d7:	00 
1006e6d8:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1006e6df:	00 
1006e6e0:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1006e6e7:	00 
1006e6e8:	5e                   	pop    esi
1006e6e9:	c3                   	ret
