
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100245e0 <.text+0x235e0>:
100245e0:	55                   	push   ebp
100245e1:	8b ec                	mov    ebp,esp
100245e3:	51                   	push   ecx
100245e4:	56                   	push   esi
100245e5:	8b f1                	mov    esi,ecx
100245e7:	e8 34 65 0f 00       	call   0x1011ab20
100245ec:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
100245f3:	00 
100245f4:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
100245f7:	0f 2f 45 fc          	comiss xmm0,DWORD PTR [ebp-0x4]
100245fb:	77 6a                	ja     0x10024667
100245fd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10024602:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10024609:	00 
1002460a:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1002460e:	0f 2f c1             	comiss xmm0,xmm1
10024611:	77 54                	ja     0x10024667
10024613:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1002461a:	00 
1002461b:	0f 2f c1             	comiss xmm0,xmm1
1002461e:	77 47                	ja     0x10024667
10024620:	8b 06                	mov    eax,DWORD PTR [esi]
10024622:	8b ce                	mov    ecx,esi
10024624:	6a 00                	push   0x0
10024626:	6a 01                	push   0x1
10024628:	6a 00                	push   0x0
1002462a:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10024630:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10024636:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10024639:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1002463f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10024642:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10024648:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1002464e:	83 c4 04             	add    esp,0x4
10024651:	50                   	push   eax
10024652:	e8 39 ad fe ff       	call   0x1000f390
10024657:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002465c:	83 c4 08             	add    esp,0x8
1002465f:	d8 00                	fadd   DWORD PTR [eax]
10024661:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
10024667:	5e                   	pop    esi
10024668:	8b e5                	mov    esp,ebp
1002466a:	5d                   	pop    ebp
1002466b:	c3                   	ret
