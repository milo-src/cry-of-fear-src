
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1006f890 <.text+0x6e890>:
1006f890:	55                   	push   ebp
1006f891:	8b ec                	mov    ebp,esp
1006f893:	56                   	push   esi
1006f894:	ff 75 10             	push   DWORD PTR [ebp+0x10]
1006f897:	ff 75 14             	push   DWORD PTR [ebp+0x14]
1006f89a:	e8 b1 0f 01 00       	call   0x10080850
1006f89f:	83 c4 08             	add    esp,0x8
1006f8a2:	e8 69 11 01 00       	call   0x10080a10
1006f8a7:	8b f0                	mov    esi,eax
1006f8a9:	e8 02 10 01 00       	call   0x100808b0
1006f8ae:	a3 c4 2b 54 10       	mov    ds:0x10542bc4,eax
1006f8b3:	e8 f8 0f 01 00       	call   0x100808b0
1006f8b8:	a3 c8 2b 54 10       	mov    ds:0x10542bc8,eax
1006f8bd:	e8 ee 10 01 00       	call   0x100809b0
1006f8c2:	66 0f 6e c0          	movd   xmm0,eax
1006f8c6:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1006f8c9:	f3 0f 11 05 b4 31 54 	movss  DWORD PTR ds:0x105431b4,xmm0
1006f8d0:	10 
1006f8d1:	e8 da 10 01 00       	call   0x100809b0
1006f8d6:	66 0f 6e c0          	movd   xmm0,eax
1006f8da:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1006f8dd:	f3 0f 11 05 b8 31 54 	movss  DWORD PTR ds:0x105431b8,xmm0
1006f8e4:	10 
1006f8e5:	e8 c6 10 01 00       	call   0x100809b0
1006f8ea:	f3 0f 7e 05 cc 95 55 	movq   xmm0,QWORD PTR ds:0x105595cc
1006f8f1:	10 
1006f8f2:	a1 d4 95 55 10       	mov    eax,ds:0x105595d4
1006f8f7:	c7 05 c8 2b 54 10 01 	mov    DWORD PTR ds:0x10542bc8,0x1
1006f8fe:	00 00 00 
1006f901:	66 0f d6 05 b4 31 54 	movq   QWORD PTR ds:0x105431b4,xmm0
1006f908:	10 
1006f909:	a3 bc 31 54 10       	mov    ds:0x105431bc,eax
1006f90e:	c7 05 cc 2b 54 10 00 	mov    DWORD PTR ds:0x10542bcc,0x40000000
1006f915:	00 00 40 
1006f918:	c7 05 d4 2b 54 10 00 	mov    DWORD PTR ds:0x10542bd4,0x40000000
1006f91f:	00 00 40 
1006f922:	c7 05 d0 2b 54 10 00 	mov    DWORD PTR ds:0x10542bd0,0x41080000
1006f929:	00 08 41 
1006f92c:	c6 05 b3 2b 54 10 00 	mov    BYTE PTR ds:0x10542bb3,0x0
1006f933:	c6 05 14 95 55 10 00 	mov    BYTE PTR ds:0x10559514,0x0
1006f93a:	85 f6                	test   esi,esi
1006f93c:	7f 49                	jg     0x1006f987
1006f93e:	83 3d c0 2b 54 10 00 	cmp    DWORD PTR ds:0x10542bc0,0x0
1006f945:	74 2e                	je     0x1006f975
1006f947:	f3 0f 7e 05 24 03 55 	movq   xmm0,QWORD PTR ds:0x10550324
1006f94e:	10 
1006f94f:	a1 2c 03 55 10       	mov    eax,ds:0x1055032c
1006f954:	c7 05 c8 2b 54 10 02 	mov    DWORD PTR ds:0x10542bc8,0x2
1006f95b:	00 00 00 
1006f95e:	66 0f d6 05 b4 31 54 	movq   QWORD PTR ds:0x105431b4,xmm0
1006f965:	10 
1006f966:	a3 bc 31 54 10       	mov    ds:0x105431bc,eax
1006f96b:	c7 05 cc 2b 54 10 00 	mov    DWORD PTR ds:0x10542bcc,0x40200000
1006f972:	00 20 40 
1006f975:	c7 05 c0 2b 54 10 00 	mov    DWORD PTR ds:0x10542bc0,0x0
1006f97c:	00 00 00 
1006f97f:	b8 01 00 00 00       	mov    eax,0x1
1006f984:	5e                   	pop    esi
1006f985:	5d                   	pop    ebp
1006f986:	c3                   	ret
1006f987:	56                   	push   esi
1006f988:	ff 15 dc 26 1b 10    	call   DWORD PTR ds:0x101b26dc
1006f98e:	f3 0f 7e 05 cc 95 55 	movq   xmm0,QWORD PTR ds:0x105595cc
1006f995:	10 
1006f996:	a3 c0 2b 54 10       	mov    ds:0x10542bc0,eax
1006f99b:	a1 d4 95 55 10       	mov    eax,ds:0x105595d4
1006f9a0:	68 c0 31 54 10       	push   0x105431c0
1006f9a5:	66 0f d6 05 cc 31 54 	movq   QWORD PTR ds:0x105431cc,xmm0
1006f9ac:	10 
1006f9ad:	a3 d4 31 54 10       	mov    ds:0x105431d4,eax
1006f9b2:	ff 15 90 26 1b 10    	call   DWORD PTR ds:0x101b2690
1006f9b8:	83 c4 08             	add    esp,0x8
1006f9bb:	b8 01 00 00 00       	mov    eax,0x1
1006f9c0:	5e                   	pop    esi
1006f9c1:	5d                   	pop    ebp
1006f9c2:	c3                   	ret
