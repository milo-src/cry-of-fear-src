
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10043640 <.text+0x42640>:
10043640:	55                   	push   ebp
10043641:	8b ec                	mov    ebp,esp
10043643:	83 ec 0c             	sub    esp,0xc
10043646:	56                   	push   esi
10043647:	8b f1                	mov    esi,ecx
10043649:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10043650:	0f 84 83 00 00 00    	je     0x100436d9
10043656:	6a 00                	push   0x0
10043658:	68 ff 00 00 00       	push   0xff
1004365d:	83 ec 08             	sub    esp,0x8
10043660:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
10043667:	8d 45 f4             	lea    eax,[ebp-0xc]
1004366a:	c7 86 48 01 00 00 00 	mov    DWORD PTR [esi+0x148],0x0
10043671:	00 00 00 
10043674:	c7 86 40 01 00 00 00 	mov    DWORD PTR [esi+0x140],0x0
1004367b:	00 00 00 
1004367e:	c7 45 f4 00 00 00 43 	mov    DWORD PTR [ebp-0xc],0x43000000
10043685:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1004368c:	00 
1004368d:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
10043694:	50                   	push   eax
10043695:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
1004369b:	c7 45 f8 00 00 00 43 	mov    DWORD PTR [ebp-0x8],0x43000000
100436a2:	c7 45 fc 00 00 00 43 	mov    DWORD PTR [ebp-0x4],0x43000000
100436a9:	e8 52 65 0d 00       	call   0x10119c00
100436ae:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100436b4:	83 c4 18             	add    esp,0x18
100436b7:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
100436ba:	f3 0f 10 81 60 02 00 	movss  xmm0,DWORD PTR [ecx+0x260]
100436c1:	00 
100436c2:	0f 2e 05 e0 1e 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1ee0
100436c9:	9f                   	lahf
100436ca:	f6 c4 44             	test   ah,0x44
100436cd:	7a 0a                	jp     0x100436d9
100436cf:	c7 81 60 02 00 00 00 	mov    DWORD PTR [ecx+0x260],0x0
100436d6:	00 00 00 
100436d9:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
100436e0:	0f 84 c1 00 00 00    	je     0x100437a7
100436e6:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100436ec:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100436ef:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100436f5:	6a 00                	push   0x0
100436f7:	ff 35 68 66 22 10    	push   DWORD PTR ds:0x10226668
100436fd:	6a 01                	push   0x1
100436ff:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10043705:	83 c4 0c             	add    esp,0xc
10043708:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1004370f:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10043715:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1004371c:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10043722:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10043729:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1004372f:	6a 00                	push   0x0
10043731:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10043737:	6a 01                	push   0x1
10043739:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1004373f:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10043745:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1004374b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1004374e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10043754:	6a 00                	push   0x0
10043756:	ff 35 cc 65 22 10    	push   DWORD PTR ds:0x102265cc
1004375c:	6a 01                	push   0x1
1004375e:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10043764:	83 c4 18             	add    esp,0x18
10043767:	c7 04 24 00 00 af 43 	mov    DWORD PTR [esp],0x43af0000
1004376e:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10043774:	6a 00                	push   0x0
10043776:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1004377c:	6a 00                	push   0x0
1004377e:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10043784:	83 c4 0c             	add    esp,0xc
10043787:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1004378d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10043793:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10043796:	c7 80 74 02 00 00 00 	mov    DWORD PTR [eax+0x274],0x42b40000
1004379d:	00 b4 42 
100437a0:	c6 86 78 01 00 00 00 	mov    BYTE PTR [esi+0x178],0x0
100437a7:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
100437ae:	8b ce                	mov    ecx,esi
100437b0:	8b 06                	mov    eax,DWORD PTR [esi]
100437b2:	6a 00                	push   0x0
100437b4:	6a 01                	push   0x1
100437b6:	74 04                	je     0x100437bc
100437b8:	6a 07                	push   0x7
100437ba:	eb 02                	jmp    0x100437be
100437bc:	6a 08                	push   0x8
100437be:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100437c4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100437c9:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100437cd:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100437d3:	0f 5a c0             	cvtps2pd xmm0,xmm0
100437d6:	5e                   	pop    esi
100437d7:	f2 0f 58 05 18 05 1b 	addsd  xmm0,QWORD PTR ds:0x101b0518
100437de:	10 
100437df:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100437e3:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
100437ea:	00 
100437eb:	8b e5                	mov    esp,ebp
100437ed:	5d                   	pop    ebp
100437ee:	c3                   	ret
