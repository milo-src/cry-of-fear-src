
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100527e0 <.text+0x517e0>:
100527e0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100527e5:	ba d4 96 1a 10       	mov    edx,0x101a96d4
100527ea:	56                   	push   esi
100527eb:	8b f1                	mov    esi,ecx
100527ed:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
100527f3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100527f6:	89 10                	mov    DWORD PTR [eax],edx
100527f8:	8b 06                	mov    eax,DWORD PTR [esi]
100527fa:	ff 50 30             	call   DWORD PTR [eax+0x30]
100527fd:	8b 8e 70 01 00 00    	mov    ecx,DWORD PTR [esi+0x170]
10052803:	85 c9                	test   ecx,ecx
10052805:	74 10                	je     0x10052817
10052807:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005280c:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10052812:	03 c1                	add    eax,ecx
10052814:	50                   	push   eax
10052815:	eb 05                	jmp    0x1005281c
10052817:	68 5c 24 1b 10       	push   0x101b245c
1005281c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005281f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10052825:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1005282b:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1005282e:	83 c4 08             	add    esp,0x8
10052831:	c7 86 68 01 00 00 09 	mov    DWORD PTR [esi+0x168],0x9
10052838:	00 00 00 
1005283b:	c7 86 58 01 00 00 0f 	mov    DWORD PTR [esi+0x158],0xf
10052842:	00 00 00 
10052845:	c7 86 5c 01 00 00 9a 	mov    DWORD PTR [esi+0x15c],0x29a
1005284c:	02 00 00 
1005284f:	c6 86 00 02 00 00 01 	mov    BYTE PTR [esi+0x200],0x1
10052856:	c7 86 98 01 00 00 00 	mov    DWORD PTR [esi+0x198],0x3f400000
1005285d:	00 40 3f 
10052860:	f3 0f 10 82 68 01 00 	movss  xmm0,DWORD PTR [edx+0x168]
10052867:	00 
10052868:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
1005286f:	76 06                	jbe    0x10052877
10052871:	f3 0f 2c c0          	cvttss2si eax,xmm0
10052875:	eb 1c                	jmp    0x10052893
10052877:	0f 2e 05 60 1f 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1f60
1005287e:	9f                   	lahf
1005287f:	f6 c4 44             	test   ah,0x44
10052882:	7a 0a                	jp     0x1005288e
10052884:	c7 86 e4 01 00 00 66 	mov    DWORD PTR [esi+0x1e4],0xfffffd66
1005288b:	fd ff ff 
1005288e:	b8 14 00 00 00       	mov    eax,0x14
10052893:	89 86 f4 01 00 00    	mov    DWORD PTR [esi+0x1f4],eax
10052899:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
100528a0:	75 26                	jne    0x100528c8
100528a2:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
100528a6:	66 66 0f 1f 84 00 00 	data16 nop WORD PTR [eax+eax*1+0x0]
100528ad:	00 00 00 
100528b0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100528b5:	b9 7c 24 1b 10       	mov    ecx,0x101b247c
100528ba:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
100528c0:	89 8e 10 01 00 00    	mov    DWORD PTR [esi+0x110],ecx
100528c6:	74 e8                	je     0x100528b0
100528c8:	8b 86 74 01 00 00    	mov    eax,DWORD PTR [esi+0x174]
100528ce:	85 c0                	test   eax,eax
100528d0:	74 06                	je     0x100528d8
100528d2:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
100528d8:	c7 82 60 01 00 00 63 	mov    DWORD PTR [edx+0x160],0x63
100528df:	00 00 00 
100528e2:	b9 5c 24 1b 10       	mov    ecx,0x101b245c
100528e7:	c6 86 3c 01 00 00 01 	mov    BYTE PTR [esi+0x13c],0x1
100528ee:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100528f3:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
100528f9:	89 8e 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],ecx
100528ff:	8b ce                	mov    ecx,esi
10052901:	5e                   	pop    esi
10052902:	e9 49 a8 0c 00       	jmp    0x1011d150
