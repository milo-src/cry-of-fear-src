
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100338b0 <.text+0x328b0>:
100338b0:	55                   	push   ebp
100338b1:	8b ec                	mov    ebp,esp
100338b3:	56                   	push   esi
100338b4:	8b f1                	mov    esi,ecx
100338b6:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100338bc:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100338bf:	8b 80 a8 01 00 00    	mov    eax,DWORD PTR [eax+0x1a8]
100338c5:	a9 00 00 04 00       	test   eax,0x40000
100338ca:	0f 85 5d 01 00 00    	jne    0x10033a2d
100338d0:	a9 00 02 00 00       	test   eax,0x200
100338d5:	0f 84 52 01 00 00    	je     0x10033a2d
100338db:	80 7d 08 00          	cmp    BYTE PTR [ebp+0x8],0x0
100338df:	0f 84 db 00 00 00    	je     0x100339c0
100338e5:	83 b9 98 1e 00 00 01 	cmp    DWORD PTR [ecx+0x1e98],0x1
100338ec:	75 63                	jne    0x10033951
100338ee:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100338f3:	b9 c0 18 21 10       	mov    ecx,0x102118c0
100338f8:	6a 08                	push   0x8
100338fa:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100338fe:	0f 5a c0             	cvtps2pd xmm0,xmm0
10033901:	c7 05 d8 19 21 10 09 	mov    DWORD PTR ds:0x102119d8,0x9
10033908:	00 00 00 
1003390b:	f2 0f 58 05 50 9b 1a 	addsd  xmm0,QWORD PTR ds:0x101a9b50
10033912:	10 
10033913:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10033917:	f3 0f 11 05 dc 19 21 	movss  DWORD PTR ds:0x102119dc,xmm0
1003391e:	10 
1003391f:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10033925:	e8 e6 55 00 00       	call   0x10038f10
1003392a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003392f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10033933:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1003393a:	10 
1003393b:	f3 0f 11 05 b0 19 21 	movss  DWORD PTR ds:0x102119b0,xmm0
10033942:	10 
10033943:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10033949:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10033950:	00 
10033951:	83 b9 98 1e 00 00 00 	cmp    DWORD PTR [ecx+0x1e98],0x0
10033958:	0f 85 cf 00 00 00    	jne    0x10033a2d
1003395e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10033963:	b9 c0 18 21 10       	mov    ecx,0x102118c0
10033968:	6a 04                	push   0x4
1003396a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003396e:	0f 5a c0             	cvtps2pd xmm0,xmm0
10033971:	c7 05 d8 19 21 10 08 	mov    DWORD PTR ds:0x102119d8,0x8
10033978:	00 00 00 
1003397b:	f2 0f 58 05 98 e0 1a 	addsd  xmm0,QWORD PTR ds:0x101ae098
10033982:	10 
10033983:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10033987:	f3 0f 11 05 dc 19 21 	movss  DWORD PTR ds:0x102119dc,xmm0
1003398e:	10 
1003398f:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10033995:	e8 76 55 00 00       	call   0x10038f10
1003399a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003399f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100339a3:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100339aa:	10 
100339ab:	f3 0f 11 05 b0 19 21 	movss  DWORD PTR ds:0x102119b0,xmm0
100339b2:	10 
100339b3:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
100339ba:	00 
100339bb:	5e                   	pop    esi
100339bc:	5d                   	pop    ebp
100339bd:	c2 04 00             	ret    0x4
100339c0:	8b 81 98 1e 00 00    	mov    eax,DWORD PTR [ecx+0x1e98]
100339c6:	83 f8 01             	cmp    eax,0x1
100339c9:	75 17                	jne    0x100339e2
100339cb:	8b 06                	mov    eax,DWORD PTR [esi]
100339cd:	51                   	push   ecx
100339ce:	8b ce                	mov    ecx,esi
100339d0:	c7 04 24 c3 f5 28 3f 	mov    DWORD PTR [esp],0x3f28f5c3
100339d7:	ff 50 08             	call   DWORD PTR [eax+0x8]
100339da:	6a 00                	push   0x0
100339dc:	6a 01                	push   0x1
100339de:	6a 08                	push   0x8
100339e0:	eb 19                	jmp    0x100339fb
100339e2:	85 c0                	test   eax,eax
100339e4:	75 47                	jne    0x10033a2d
100339e6:	8b 06                	mov    eax,DWORD PTR [esi]
100339e8:	51                   	push   ecx
100339e9:	8b ce                	mov    ecx,esi
100339eb:	c7 04 24 1f 85 6b 3e 	mov    DWORD PTR [esp],0x3e6b851f
100339f2:	ff 50 08             	call   DWORD PTR [eax+0x8]
100339f5:	6a 00                	push   0x0
100339f7:	6a 01                	push   0x1
100339f9:	6a 04                	push   0x4
100339fb:	8b 06                	mov    eax,DWORD PTR [esi]
100339fd:	8b ce                	mov    ecx,esi
100339ff:	c7 46 78 10 38 03 10 	mov    DWORD PTR [esi+0x78],0x10033810
10033a06:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10033a0c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10033a11:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10033a15:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10033a1c:	10 
10033a1d:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10033a24:	00 
10033a25:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10033a2c:	00 
10033a2d:	5e                   	pop    esi
10033a2e:	5d                   	pop    ebp
10033a2f:	c2 04 00             	ret    0x4
