
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10023670 <.text+0x22670>:
10023670:	56                   	push   esi
10023671:	8b f1                	mov    esi,ecx
10023673:	80 be f8 01 00 00 00 	cmp    BYTE PTR [esi+0x1f8],0x0
1002367a:	74 62                	je     0x100236de
1002367c:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10023682:	6a 64                	push   0x64
10023684:	6a 20                	push   0x20
10023686:	83 ec 08             	sub    esp,0x8
10023689:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1002368c:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10023693:	00 
10023694:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1002369b:	68 20 ac 1a 10       	push   0x101aac20
100236a0:	6a 01                	push   0x1
100236a2:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100236a8:	e8 43 93 0d 00       	call   0x100fc9f0
100236ad:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100236b0:	83 c4 1c             	add    esp,0x1c
100236b3:	6a 64                	push   0x64
100236b5:	6a 00                	push   0x0
100236b7:	83 ec 08             	sub    esp,0x8
100236ba:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100236c1:	3f 
100236c2:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100236c9:	68 48 ac 1a 10       	push   0x101aac48
100236ce:	6a 01                	push   0x1
100236d0:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100236d6:	e8 15 93 0d 00       	call   0x100fc9f0
100236db:	83 c4 1c             	add    esp,0x1c
100236de:	c6 86 f8 01 00 00 00 	mov    BYTE PTR [esi+0x1f8],0x0
100236e5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100236ea:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100236ee:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100236f1:	0f 5a c0             	cvtps2pd xmm0,xmm0
100236f4:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
100236fb:	10 
100236fc:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10023700:	f3 0f 11 80 5c 02 00 	movss  DWORD PTR [eax+0x25c],xmm0
10023707:	00 
10023708:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1002370e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10023711:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10023717:	6a 00                	push   0x0
10023719:	ff 35 60 66 22 10    	push   DWORD PTR ds:0x10226660
1002371f:	6a 08                	push   0x8
10023721:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10023727:	6a 00                	push   0x0
10023729:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1002372f:	83 c4 14             	add    esp,0x14
10023732:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10023738:	6a 00                	push   0x0
1002373a:	6a 00                	push   0x0
1002373c:	68 48 9b 1a 10       	push   0x101a9b48
10023741:	6a 02                	push   0x2
10023743:	68 f4 9a 1a 10       	push   0x101a9af4
10023748:	68 e0 ab 1a 10       	push   0x101aabe0
1002374d:	8b ce                	mov    ecx,esi
1002374f:	e8 4c 8a 0f 00       	call   0x1011c1a0
10023754:	5e                   	pop    esi
10023755:	c3                   	ret
