
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100118a0 <.text+0x108a0>:
100118a0:	55                   	push   ebp
100118a1:	8b ec                	mov    ebp,esp
100118a3:	83 ec 0c             	sub    esp,0xc
100118a6:	56                   	push   esi
100118a7:	8b f1                	mov    esi,ecx
100118a9:	ff 76 04             	push   DWORD PTR [esi+0x4]
100118ac:	e8 4f 05 0f 00       	call   0x10101e00
100118b1:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100118b4:	8b 82 a4 01 00 00    	mov    eax,DWORD PTR [edx+0x1a4]
100118ba:	d1 e8                	shr    eax,1
100118bc:	f7 d0                	not    eax
100118be:	83 e0 04             	and    eax,0x4
100118c1:	89 82 0c 01 00 00    	mov    DWORD PTR [edx+0x10c],eax
100118c7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100118ca:	c7 80 08 01 00 00 07 	mov    DWORD PTR [eax+0x108],0x7
100118d1:	00 00 00 
100118d4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100118d7:	83 c0 08             	add    eax,0x8
100118da:	50                   	push   eax
100118db:	56                   	push   esi
100118dc:	e8 ff 86 10 00       	call   0x10119fe0
100118e1:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100118e4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100118e9:	8b 8a b8 00 00 00    	mov    ecx,DWORD PTR [edx+0xb8]
100118ef:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100118f5:	51                   	push   ecx
100118f6:	ff b2 0c 02 00 00    	push   DWORD PTR [edx+0x20c]
100118fc:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10011902:	f3 0f 10 96 e0 00 00 	movss  xmm2,DWORD PTR [esi+0xe0]
10011909:	00 
1001190a:	83 c4 14             	add    esp,0x14
1001190d:	0f 57 c9             	xorps  xmm1,xmm1
10011910:	0f 2e d1             	ucomiss xmm2,xmm1
10011913:	9f                   	lahf
10011914:	f6 c4 44             	test   ah,0x44
10011917:	0f 8b 0c 01 00 00    	jnp    0x10011a29
1001191d:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10011920:	f3 0f 10 81 fc 01 00 	movss  xmm0,DWORD PTR [ecx+0x1fc]
10011927:	00 
10011928:	0f 2e c1             	ucomiss xmm0,xmm1
1001192b:	9f                   	lahf
1001192c:	f6 c4 44             	test   ah,0x44
1001192f:	7a 15                	jp     0x10011946
10011931:	c7 81 fc 01 00 00 00 	mov    DWORD PTR [ecx+0x1fc],0x42c80000
10011938:	00 c8 42 
1001193b:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1001193e:	f3 0f 10 96 e0 00 00 	movss  xmm2,DWORD PTR [esi+0xe0]
10011945:	00 
10011946:	f3 0f 10 89 fc 01 00 	movss  xmm1,DWORD PTR [ecx+0x1fc]
1001194d:	00 
1001194e:	0f 28 c2             	movaps xmm0,xmm2
10011951:	0f 54 05 80 1f 1a 10 	andps  xmm0,XMMWORD PTR ds:0x101a1f80
10011958:	f3 0f 58 c0          	addss  xmm0,xmm0
1001195c:	f3 0f 59 c9          	mulss  xmm1,xmm1
10011960:	f3 0f 5e c8          	divss  xmm1,xmm0
10011964:	f3 0f 11 8e dc 00 00 	movss  DWORD PTR [esi+0xdc],xmm1
1001196b:	00 
1001196c:	8b 81 fc 01 00 00    	mov    eax,DWORD PTR [ecx+0x1fc]
10011972:	89 86 ec 00 00 00    	mov    DWORD PTR [esi+0xec],eax
10011978:	f3 0f 7e 41 50       	movq   xmm0,QWORD PTR [ecx+0x50]
1001197d:	66 0f d6 86 00 01 00 	movq   QWORD PTR [esi+0x100],xmm0
10011984:	00 
10011985:	8b 41 58             	mov    eax,DWORD PTR [ecx+0x58]
10011988:	0f 5a c2             	cvtps2pd xmm0,xmm2
1001198b:	89 86 08 01 00 00    	mov    DWORD PTR [esi+0x108],eax
10011991:	f3 0f 10 59 44       	movss  xmm3,DWORD PTR [ecx+0x44]
10011996:	f2 0f 59 05 48 1e 1a 	mulsd  xmm0,QWORD PTR ds:0x101a1e48
1001199d:	10 
1001199e:	f3 0f 10 49 48       	movss  xmm1,DWORD PTR [ecx+0x48]
100119a3:	66 0f 5a d0          	cvtpd2ps xmm2,xmm0
100119a7:	f3 0f 10 41 4c       	movss  xmm0,DWORD PTR [ecx+0x4c]
100119ac:	f3 0f 59 da          	mulss  xmm3,xmm2
100119b0:	f3 0f 59 ca          	mulss  xmm1,xmm2
100119b4:	f3 0f 58 59 50       	addss  xmm3,DWORD PTR [ecx+0x50]
100119b9:	f3 0f 59 c2          	mulss  xmm0,xmm2
100119bd:	f3 0f 58 49 54       	addss  xmm1,DWORD PTR [ecx+0x54]
100119c2:	f3 0f 58 41 58       	addss  xmm0,DWORD PTR [ecx+0x58]
100119c7:	0f 14 d9             	unpcklps xmm3,xmm1
100119ca:	66 0f d6 9e f4 00 00 	movq   QWORD PTR [esi+0xf4],xmm3
100119d1:	00 
100119d2:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
100119d7:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
100119da:	89 86 fc 00 00 00    	mov    DWORD PTR [esi+0xfc],eax
100119e0:	f6 81 a4 01 00 00 01 	test   BYTE PTR [ecx+0x1a4],0x1
100119e7:	74 19                	je     0x10011a02
100119e9:	8b 06                	mov    eax,DWORD PTR [esi]
100119eb:	51                   	push   ecx
100119ec:	8b ce                	mov    ecx,esi
100119ee:	c7 46 78 b0 14 00 10 	mov    DWORD PTR [esi+0x78],0x100014b0
100119f5:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100119fc:	ff 50 08             	call   DWORD PTR [eax+0x8]
100119ff:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10011a02:	c7 81 fc 01 00 00 00 	mov    DWORD PTR [ecx+0x1fc],0x0
10011a09:	00 00 00 
10011a0c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10011a0f:	c7 86 80 00 00 00 90 	mov    DWORD PTR [esi+0x80],0x10010990
10011a16:	09 01 10 
10011a19:	f6 80 a4 01 00 00 02 	test   BYTE PTR [eax+0x1a4],0x2
10011a20:	74 07                	je     0x10011a29
10011a22:	c7 46 7c 00 0f 01 10 	mov    DWORD PTR [esi+0x7c],0x10010f00
10011a29:	5e                   	pop    esi
10011a2a:	8b e5                	mov    esp,ebp
10011a2c:	5d                   	pop    ebp
10011a2d:	c3                   	ret
