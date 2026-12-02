
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100af610 <.text+0xae610>:
100af610:	55                   	push   ebp
100af611:	8b ec                	mov    ebp,esp
100af613:	83 ec 0c             	sub    esp,0xc
100af616:	56                   	push   esi
100af617:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100af61a:	57                   	push   edi
100af61b:	56                   	push   esi
100af61c:	e8 5f fb 02 00       	call   0x100df180
100af621:	8b d0                	mov    edx,eax
100af623:	83 c4 04             	add    esp,0x4
100af626:	85 d2                	test   edx,edx
100af628:	75 09                	jne    0x100af633
100af62a:	33 c9                	xor    ecx,ecx
100af62c:	bf 80 00 00 00       	mov    edi,0x80
100af631:	eb 08                	jmp    0x100af63b
100af633:	8d 8a 80 00 00 00    	lea    ecx,[edx+0x80]
100af639:	8b f9                	mov    edi,ecx
100af63b:	f3 0f 10 51 08       	movss  xmm2,DWORD PTR [ecx+0x8]
100af640:	0f 57 c0             	xorps  xmm0,xmm0
100af643:	f3 0f 10 49 0c       	movss  xmm1,DWORD PTR [ecx+0xc]
100af648:	f3 0f 58 d0          	addss  xmm2,xmm0
100af64c:	f3 0f 58 c8          	addss  xmm1,xmm0
100af650:	f3 0f 10 41 10       	movss  xmm0,DWORD PTR [ecx+0x10]
100af655:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100af658:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100af65f:	10 
100af660:	0f 14 d1             	unpcklps xmm2,xmm1
100af663:	66 0f d6 51 08       	movq   QWORD PTR [ecx+0x8],xmm2
100af668:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
100af66d:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
100af670:	89 41 10             	mov    DWORD PTR [ecx+0x10],eax
100af673:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100af676:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
100af67d:	10 
100af67e:	66 0f d6 41 74       	movq   QWORD PTR [ecx+0x74],xmm0
100af683:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
100af688:	89 41 7c             	mov    DWORD PTR [ecx+0x7c],eax
100af68b:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100af68e:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
100af695:	10 
100af696:	66 0f d6 41 20       	movq   QWORD PTR [ecx+0x20],xmm0
100af69b:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
100af6a0:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
100af6a3:	33 c0                	xor    eax,eax
100af6a5:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100af6a8:	85 d2                	test   edx,edx
100af6aa:	0f 44 f8             	cmove  edi,eax
100af6ad:	f3 0f 7e 47 50       	movq   xmm0,QWORD PTR [edi+0x50]
100af6b2:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
100af6b7:	8b 47 58             	mov    eax,DWORD PTR [edi+0x58]
100af6ba:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
100af6bd:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100af6c0:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
100af6c7:	10 
100af6c8:	5f                   	pop    edi
100af6c9:	66 0f d6 41 68       	movq   QWORD PTR [ecx+0x68],xmm0
100af6ce:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
100af6d3:	89 41 70             	mov    DWORD PTR [ecx+0x70],eax
100af6d6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100af6d9:	c7 80 a0 00 00 00 01 	mov    DWORD PTR [eax+0xa0],0x1
100af6e0:	00 00 00 
100af6e3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100af6e6:	f3 0f 7e 40 08       	movq   xmm0,QWORD PTR [eax+0x8]
100af6eb:	66 0f d6 86 18 06 00 	movq   QWORD PTR [esi+0x618],xmm0
100af6f2:	00 
100af6f3:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
100af6f6:	89 86 20 06 00 00    	mov    DWORD PTR [esi+0x620],eax
100af6fc:	8b c2                	mov    eax,edx
100af6fe:	5e                   	pop    esi
100af6ff:	8b e5                	mov    esp,ebp
100af701:	5d                   	pop    ebp
100af702:	c2 04 00             	ret    0x4
