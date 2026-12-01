
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10092590 <.text+0x91590>:
10092590:	55                   	push   ebp
10092591:	8b ec                	mov    ebp,esp
10092593:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10092596:	83 ec 08             	sub    esp,0x8
10092599:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
1009259e:	f3 0f 58 80 34 01 00 	addss  xmm0,DWORD PTR [eax+0x134]
100925a5:	00 
100925a6:	56                   	push   esi
100925a7:	f3 0f 11 80 34 01 00 	movss  DWORD PTR [eax+0x134],xmm0
100925ae:	00 
100925af:	8b 71 04             	mov    esi,DWORD PTR [ecx+0x4]
100925b2:	f3 0f 10 89 e0 00 00 	movss  xmm1,DWORD PTR [ecx+0xe0]
100925b9:	00 
100925ba:	f3 0f 10 86 34 01 00 	movss  xmm0,DWORD PTR [esi+0x134]
100925c1:	00 
100925c2:	0f 2f c1             	comiss xmm0,xmm1
100925c5:	76 3f                	jbe    0x10092606
100925c7:	f6 86 a4 01 00 00 02 	test   BYTE PTR [esi+0x1a4],0x2
100925ce:	74 0c                	je     0x100925dc
100925d0:	e8 8b f3 00 00       	call   0x100a1960
100925d5:	5e                   	pop    esi
100925d6:	8b e5                	mov    esp,ebp
100925d8:	5d                   	pop    ebp
100925d9:	c2 04 00             	ret    0x4
100925dc:	0f 2f 0d 70 13 1a 10 	comiss xmm1,DWORD PTR ds:0x101a1370
100925e3:	76 21                	jbe    0x10092606
100925e5:	0f 5a c0             	cvtps2pd xmm0,xmm0
100925e8:	f2 0f 11 45 f8       	movsd  QWORD PTR [ebp-0x8],xmm0
100925ed:	dd 45 f8             	fld    QWORD PTR [ebp-0x8]
100925f0:	0f 5a c1             	cvtps2pd xmm0,xmm1
100925f3:	f2 0f 11 45 f8       	movsd  QWORD PTR [ebp-0x8],xmm0
100925f8:	dd 45 f8             	fld    QWORD PTR [ebp-0x8]
100925fb:	e8 70 f0 0d 00       	call   0x10171670
10092600:	d9 9e 34 01 00 00    	fstp   DWORD PTR [esi+0x134]
10092606:	5e                   	pop    esi
10092607:	8b e5                	mov    esp,ebp
10092609:	5d                   	pop    ebp
1009260a:	c2 04 00             	ret    0x4
