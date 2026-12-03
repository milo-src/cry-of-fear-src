
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10098980 <.text+0x97980>:
10098980:	55                   	push   ebp
10098981:	8b ec                	mov    ebp,esp
10098983:	83 ec 44             	sub    esp,0x44
10098986:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10098989:	ba f6 ff ff ff       	mov    edx,0xfffffff6
1009898e:	56                   	push   esi
1009898f:	a8 01                	test   al,0x1
10098991:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
10098998:	8b f1                	mov    esi,ecx
1009899a:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
100989a1:	b9 0a 00 00 00       	mov    ecx,0xa
100989a6:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
100989ad:	0f 45 d1             	cmovne edx,ecx
100989b0:	66 0f 6e c2          	movd   xmm0,edx
100989b4:	99                   	cdq
100989b5:	2b c2                	sub    eax,edx
100989b7:	8d 55 bc             	lea    edx,[ebp-0x44]
100989ba:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100989bd:	d1 f8                	sar    eax,1
100989bf:	52                   	push   edx
100989c0:	f3 0f 11 44 85 f4    	movss  DWORD PTR [ebp+eax*4-0xc],xmm0
100989c6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100989c9:	f3 0f 10 50 0c       	movss  xmm2,DWORD PTR [eax+0xc]
100989ce:	8d 48 08             	lea    ecx,[eax+0x8]
100989d1:	f3 0f 10 49 08       	movss  xmm1,DWORD PTR [ecx+0x8]
100989d6:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
100989db:	f3 0f 58 01          	addss  xmm0,DWORD PTR [ecx]
100989df:	f3 0f 58 55 f8       	addss  xmm2,DWORD PTR [ebp-0x8]
100989e4:	f3 0f 58 4d fc       	addss  xmm1,DWORD PTR [ebp-0x4]
100989e9:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
100989ee:	f3 0f 11 55 f8       	movss  DWORD PTR [ebp-0x8],xmm2
100989f3:	f3 0f 11 4d fc       	movss  DWORD PTR [ebp-0x4],xmm1
100989f8:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100989fe:	8d 45 f4             	lea    eax,[ebp-0xc]
10098a01:	6a 01                	push   0x1
10098a03:	50                   	push   eax
10098a04:	51                   	push   ecx
10098a05:	e8 f6 1d 08 00       	call   0x1011a800
10098a0a:	f3 0f 10 45 cc       	movss  xmm0,DWORD PTR [ebp-0x34]
10098a0f:	83 c4 14             	add    esp,0x14
10098a12:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
10098a19:	9f                   	lahf
10098a1a:	f6 c4 44             	test   ah,0x44
10098a1d:	0f 8b d0 00 00 00    	jnp    0x10098af3
10098a23:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
10098a26:	85 c0                	test   eax,eax
10098a28:	74 12                	je     0x10098a3c
10098a2a:	50                   	push   eax
10098a2b:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
10098a31:	83 c4 04             	add    esp,0x4
10098a34:	85 c0                	test   eax,eax
10098a36:	0f 85 b7 00 00 00    	jne    0x10098af3
10098a3c:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
10098a3f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10098a42:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10098a48:	6a 00                	push   0x0
10098a4a:	ff 35 58 65 22 10    	push   DWORD PTR ds:0x10226558
10098a50:	6a 01                	push   0x1
10098a52:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10098a58:	f3 0f 10 45 d0       	movss  xmm0,DWORD PTR [ebp-0x30]
10098a5d:	83 c4 0c             	add    esp,0xc
10098a60:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10098a65:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10098a6b:	f3 0f 10 45 d4       	movss  xmm0,DWORD PTR [ebp-0x2c]
10098a70:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10098a75:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10098a7b:	f3 0f 10 45 d8       	movss  xmm0,DWORD PTR [ebp-0x28]
10098a80:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10098a85:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10098a8b:	f3 0f 10 45 e0       	movss  xmm0,DWORD PTR [ebp-0x20]
10098a90:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10098a95:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10098a9b:	f3 0f 10 45 e4       	movss  xmm0,DWORD PTR [ebp-0x1c]
10098aa0:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10098aa5:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10098aab:	f3 0f 10 45 e8       	movss  xmm0,DWORD PTR [ebp-0x18]
10098ab0:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10098ab5:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10098abb:	6a 01                	push   0x1
10098abd:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10098ac3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10098ac6:	8b 88 d4 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d4]
10098acc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10098ad1:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10098ad7:	51                   	push   ecx
10098ad8:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10098ade:	83 c4 0c             	add    esp,0xc
10098ae1:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10098ae7:	b8 01 00 00 00       	mov    eax,0x1
10098aec:	5e                   	pop    esi
10098aed:	8b e5                	mov    esp,ebp
10098aef:	5d                   	pop    ebp
10098af0:	c2 08 00             	ret    0x8
10098af3:	33 c0                	xor    eax,eax
10098af5:	5e                   	pop    esi
10098af6:	8b e5                	mov    esp,ebp
10098af8:	5d                   	pop    ebp
10098af9:	c2 08 00             	ret    0x8
