
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100678b0 <.text+0x668b0>:
100678b0:	55                   	push   ebp
100678b1:	8b ec                	mov    ebp,esp
100678b3:	51                   	push   ecx
100678b4:	56                   	push   esi
100678b5:	8b f1                	mov    esi,ecx
100678b7:	8b 96 dc 01 00 00    	mov    edx,DWORD PTR [esi+0x1dc]
100678bd:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100678c3:	8b 94 90 40 25 00 00 	mov    edx,DWORD PTR [eax+edx*4+0x2540]
100678ca:	85 d2                	test   edx,edx
100678cc:	0f 8e aa 02 00 00    	jle    0x10067b7c
100678d2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100678d7:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
100678de:	00 
100678df:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
100678e2:	0f 87 94 02 00 00    	ja     0x10067b7c
100678e8:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
100678ef:	0f 85 87 02 00 00    	jne    0x10067b7c
100678f5:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
100678fc:	0f 85 7a 02 00 00    	jne    0x10067b7c
10067902:	80 be 06 01 00 00 00 	cmp    BYTE PTR [esi+0x106],0x0
10067909:	0f 84 41 01 00 00    	je     0x10067a50
1006790f:	8b 06                	mov    eax,DWORD PTR [esi]
10067911:	6a 00                	push   0x0
10067913:	6a 01                	push   0x1
10067915:	6a 08                	push   0x8
10067917:	c6 86 06 01 00 00 00 	mov    BYTE PTR [esi+0x106],0x0
1006791e:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10067924:	8b ce                	mov    ecx,esi
10067926:	e8 35 f6 ff ff       	call   0x10066f60
1006792b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10067931:	80 b8 bc 03 00 00 00 	cmp    BYTE PTR [eax+0x3bc],0x0
10067938:	74 71                	je     0x100679ab
1006793a:	c6 80 bc 03 00 00 00 	mov    BYTE PTR [eax+0x3bc],0x0
10067941:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10067947:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006794a:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10067950:	6a 00                	push   0x0
10067952:	ff 35 c4 66 22 10    	push   DWORD PTR ds:0x102266c4
10067958:	6a 08                	push   0x8
1006795a:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10067960:	6a 00                	push   0x0
10067962:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10067968:	83 c4 14             	add    esp,0x14
1006796b:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10067971:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10067977:	6a 64                	push   0x64
10067979:	6a 00                	push   0x0
1006797b:	83 ec 08             	sub    esp,0x8
1006797e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10067981:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10067988:	3f 
10067989:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10067990:	68 14 77 1b 10       	push   0x101b7714
10067995:	6a 02                	push   0x2
10067997:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006799d:	e8 4e 50 09 00       	call   0x100fc9f0
100679a2:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100679a8:	83 c4 1c             	add    esp,0x1c
100679ab:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100679ae:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100679b4:	6a 00                	push   0x0
100679b6:	ff 35 cc 65 22 10    	push   DWORD PTR ds:0x102265cc
100679bc:	6a 01                	push   0x1
100679be:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100679c4:	83 c4 0c             	add    esp,0xc
100679c7:	c7 04 24 00 80 26 44 	mov    DWORD PTR [esp],0x44268000
100679ce:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100679d4:	6a 00                	push   0x0
100679d6:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100679dc:	6a 00                	push   0x0
100679de:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100679e4:	83 c4 0c             	add    esp,0xc
100679e7:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100679ed:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100679f3:	c6 86 08 02 00 00 01 	mov    BYTE PTR [esi+0x208],0x1
100679fa:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100679fd:	c7 80 74 02 00 00 00 	mov    DWORD PTR [eax+0x274],0x42b40000
10067a04:	00 b4 42 
10067a07:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10067a0d:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10067a10:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10067a16:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10067a19:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10067a1f:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10067a25:	83 c4 04             	add    esp,0x4
10067a28:	50                   	push   eax
10067a29:	e8 62 79 fa ff       	call   0x1000f390
10067a2e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10067a33:	83 c4 08             	add    esp,0x8
10067a36:	d8 00                	fadd   DWORD PTR [eax]
10067a38:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10067a3b:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10067a40:	0f c6 c0 00          	shufps xmm0,xmm0,0x0
10067a44:	0f 11 86 cc 01 00 00 	movups XMMWORD PTR [esi+0x1cc],xmm0
10067a4b:	5e                   	pop    esi
10067a4c:	8b e5                	mov    esp,ebp
10067a4e:	5d                   	pop    ebp
10067a4f:	c3                   	ret
10067a50:	8b 8e e4 01 00 00    	mov    ecx,DWORD PTR [esi+0x1e4]
10067a56:	b8 05 00 00 00       	mov    eax,0x5
10067a5b:	2b c1                	sub    eax,ecx
10067a5d:	3b c2                	cmp    eax,edx
10067a5f:	7d 08                	jge    0x10067a69
10067a61:	85 c0                	test   eax,eax
10067a63:	0f 84 13 01 00 00    	je     0x10067b7c
10067a69:	80 be 08 02 00 00 00 	cmp    BYTE PTR [esi+0x208],0x0
10067a70:	74 07                	je     0x10067a79
10067a72:	c6 86 08 02 00 00 00 	mov    BYTE PTR [esi+0x208],0x0
10067a79:	85 c9                	test   ecx,ecx
10067a7b:	74 2a                	je     0x10067aa7
10067a7d:	c7 86 00 02 00 00 02 	mov    DWORD PTR [esi+0x200],0x2
10067a84:	00 00 00 
10067a87:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10067a8c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10067a90:	0f 5a c0             	cvtps2pd xmm0,xmm0
10067a93:	f2 0f 58 05 30 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e30
10067a9a:	10 
10067a9b:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10067a9f:	f3 0f 11 86 04 02 00 	movss  DWORD PTR [esi+0x204],xmm0
10067aa6:	00 
10067aa7:	8b 06                	mov    eax,DWORD PTR [esi]
10067aa9:	8b ce                	mov    ecx,esi
10067aab:	6a 00                	push   0x0
10067aad:	6a 01                	push   0x1
10067aaf:	6a 04                	push   0x4
10067ab1:	c7 86 38 01 00 00 00 	mov    DWORD PTR [esi+0x138],0x0
10067ab8:	00 00 00 
10067abb:	c7 86 28 01 00 00 02 	mov    DWORD PTR [esi+0x128],0x2
10067ac2:	00 00 00 
10067ac5:	c6 86 04 01 00 00 01 	mov    BYTE PTR [esi+0x104],0x1
10067acc:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10067ad2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10067ad7:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
10067ade:	10 
10067adf:	6a 00                	push   0x0
10067ae1:	68 40 78 1b 10       	push   0x101b7840
10067ae6:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10067aea:	f3 0f 58 c1          	addss  xmm0,xmm1
10067aee:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10067af5:	00 
10067af6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10067afb:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10067aff:	f3 0f 58 c1          	addss  xmm0,xmm1
10067b03:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10067b0a:	00 
10067b0b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10067b10:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10067b14:	f3 0f 58 c1          	addss  xmm0,xmm1
10067b18:	f3 0f 11 86 d4 01 00 	movss  DWORD PTR [esi+0x1d4],xmm0
10067b1f:	00 
10067b20:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10067b25:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10067b29:	f3 0f 58 c1          	addss  xmm0,xmm1
10067b2d:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10067b34:	00 
10067b35:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10067b3b:	e8 00 27 08 00       	call   0x100ea240
10067b40:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10067b45:	51                   	push   ecx
10067b46:	8b ce                	mov    ecx,esi
10067b48:	c7 04 24 c3 f5 28 3f 	mov    DWORD PTR [esp],0x3f28f5c3
10067b4f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10067b53:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10067b59:	0f 5a c0             	cvtps2pd xmm0,xmm0
10067b5c:	f2 0f 58 05 88 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e88
10067b63:	10 
10067b64:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10067b68:	f3 0f 11 80 f4 04 00 	movss  DWORD PTR [eax+0x4f4],xmm0
10067b6f:	00 
10067b70:	8b 06                	mov    eax,DWORD PTR [esi]
10067b72:	ff 50 08             	call   DWORD PTR [eax+0x8]
10067b75:	c7 46 78 e0 5f 06 10 	mov    DWORD PTR [esi+0x78],0x10065fe0
10067b7c:	5e                   	pop    esi
10067b7d:	8b e5                	mov    esp,ebp
10067b7f:	5d                   	pop    ebp
10067b80:	c3                   	ret
