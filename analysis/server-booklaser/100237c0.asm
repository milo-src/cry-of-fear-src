
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100237c0 <.text+0x227c0>:
100237c0:	55                   	push   ebp
100237c1:	8b ec                	mov    ebp,esp
100237c3:	51                   	push   ecx
100237c4:	56                   	push   esi
100237c5:	8b f1                	mov    esi,ecx
100237c7:	80 be f8 01 00 00 00 	cmp    BYTE PTR [esi+0x1f8],0x0
100237ce:	74 62                	je     0x10023832
100237d0:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100237d6:	6a 64                	push   0x64
100237d8:	6a 20                	push   0x20
100237da:	83 ec 08             	sub    esp,0x8
100237dd:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100237e0:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
100237e7:	00 
100237e8:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100237ef:	68 20 ac 1a 10       	push   0x101aac20
100237f4:	6a 01                	push   0x1
100237f6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100237fc:	e8 ef 91 0d 00       	call   0x100fc9f0
10023801:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10023804:	83 c4 1c             	add    esp,0x1c
10023807:	6a 64                	push   0x64
10023809:	6a 00                	push   0x0
1002380b:	83 ec 08             	sub    esp,0x8
1002380e:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10023815:	3f 
10023816:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002381d:	68 48 ac 1a 10       	push   0x101aac48
10023822:	6a 01                	push   0x1
10023824:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002382a:	e8 c1 91 0d 00       	call   0x100fc9f0
1002382f:	83 c4 1c             	add    esp,0x1c
10023832:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10023837:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1002383b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002383e:	0f 5a c0             	cvtps2pd xmm0,xmm0
10023841:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
10023848:	10 
10023849:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1002384d:	f3 0f 11 80 5c 02 00 	movss  DWORD PTR [eax+0x25c],xmm0
10023854:	00 
10023855:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1002385b:	c6 86 f8 01 00 00 00 	mov    BYTE PTR [esi+0x1f8],0x0
10023862:	83 a0 d0 05 00 00 ef 	and    DWORD PTR [eax+0x5d0],0xffffffef
10023869:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1002386f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10023872:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10023878:	6a 00                	push   0x0
1002387a:	ff 35 60 66 22 10    	push   DWORD PTR ds:0x10226660
10023880:	6a 08                	push   0x8
10023882:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10023888:	6a 00                	push   0x0
1002388a:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10023890:	83 c4 14             	add    esp,0x14
10023893:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10023899:	8b 06                	mov    eax,DWORD PTR [esi]
1002389b:	8b ce                	mov    ecx,esi
1002389d:	6a 00                	push   0x0
1002389f:	6a 01                	push   0x1
100238a1:	6a 03                	push   0x3
100238a3:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100238a9:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100238af:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100238b2:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
100238b8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100238bb:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100238c1:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100238c7:	83 c4 04             	add    esp,0x4
100238ca:	50                   	push   eax
100238cb:	e8 c0 ba fe ff       	call   0x1000f390
100238d0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100238d5:	83 c4 08             	add    esp,0x8
100238d8:	d8 00                	fadd   DWORD PTR [eax]
100238da:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100238e0:	5e                   	pop    esi
100238e1:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
100238e4:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100238e9:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
100238f0:	00 
100238f1:	8b e5                	mov    esp,ebp
100238f3:	5d                   	pop    ebp
100238f4:	c3                   	ret
