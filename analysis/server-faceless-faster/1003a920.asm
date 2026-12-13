
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003a920 <.text+0x39920>:
1003a920:	55                   	push   ebp
1003a921:	8b ec                	mov    ebp,esp
1003a923:	83 e4 f0             	and    esp,0xfffffff0
1003a926:	83 ec 1c             	sub    esp,0x1c
1003a929:	83 7d 14 02          	cmp    DWORD PTR [ebp+0x14],0x2
1003a92d:	56                   	push   esi
1003a92e:	8b f1                	mov    esi,ecx
1003a930:	0f 85 84 01 00 00    	jne    0x1003aaba
1003a936:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1003a939:	f3 0f 10 0d d8 1d 1a 	movss  xmm1,DWORD PTR ds:0x101a1dd8
1003a940:	10 
1003a941:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003a944:	f3 0f 10 81 d0 00 00 	movss  xmm0,DWORD PTR [ecx+0xd0]
1003a94b:	00 
1003a94c:	f3 0f 58 81 c4 00 00 	addss  xmm0,DWORD PTR [ecx+0xc4]
1003a953:	00 
1003a954:	f3 0f 10 60 08       	movss  xmm4,DWORD PTR [eax+0x8]
1003a959:	f3 0f 10 58 0c       	movss  xmm3,DWORD PTR [eax+0xc]
1003a95e:	f3 0f 10 50 10       	movss  xmm2,DWORD PTR [eax+0x10]
1003a963:	f3 0f 59 c1          	mulss  xmm0,xmm1
1003a967:	f3 0f 5c e0          	subss  xmm4,xmm0
1003a96b:	f3 0f 10 81 d4 00 00 	movss  xmm0,DWORD PTR [ecx+0xd4]
1003a972:	00 
1003a973:	f3 0f 58 81 c8 00 00 	addss  xmm0,DWORD PTR [ecx+0xc8]
1003a97a:	00 
1003a97b:	f3 0f 11 64 24 0c    	movss  DWORD PTR [esp+0xc],xmm4
1003a981:	f3 0f 59 c1          	mulss  xmm0,xmm1
1003a985:	f3 0f 5c d8          	subss  xmm3,xmm0
1003a989:	f3 0f 10 81 d8 00 00 	movss  xmm0,DWORD PTR [ecx+0xd8]
1003a990:	00 
1003a991:	f3 0f 58 81 cc 00 00 	addss  xmm0,DWORD PTR [ecx+0xcc]
1003a998:	00 
1003a999:	f3 0f 11 5c 24 04    	movss  DWORD PTR [esp+0x4],xmm3
1003a99f:	f3 0f 59 c1          	mulss  xmm0,xmm1
1003a9a3:	0f 28 cb             	movaps xmm1,xmm3
1003a9a6:	f3 0f 59 cb          	mulss  xmm1,xmm3
1003a9aa:	f3 0f 5c d0          	subss  xmm2,xmm0
1003a9ae:	0f 28 c4             	movaps xmm0,xmm4
1003a9b1:	f3 0f 59 c4          	mulss  xmm0,xmm4
1003a9b5:	f3 0f 58 c8          	addss  xmm1,xmm0
1003a9b9:	f3 0f 11 54 24 08    	movss  DWORD PTR [esp+0x8],xmm2
1003a9bf:	0f 28 c2             	movaps xmm0,xmm2
1003a9c2:	f3 0f 59 c2          	mulss  xmm0,xmm2
1003a9c6:	f3 0f 58 c8          	addss  xmm1,xmm0
1003a9ca:	0f 5a c1             	cvtps2pd xmm0,xmm1
1003a9cd:	0f 57 c9             	xorps  xmm1,xmm1
1003a9d0:	66 0f 2e c8          	ucomisd xmm1,xmm0
1003a9d4:	77 06                	ja     0x1003a9dc
1003a9d6:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1003a9da:	eb 05                	jmp    0x1003a9e1
1003a9dc:	e8 af 14 13 00       	call   0x1016be90
1003a9e1:	0f 57 d2             	xorps  xmm2,xmm2
1003a9e4:	0f 57 c9             	xorps  xmm1,xmm1
1003a9e7:	f2 0f 5a d0          	cvtsd2ss xmm2,xmm0
1003a9eb:	0f 29 4c 24 10       	movaps XMMWORD PTR [esp+0x10],xmm1
1003a9f0:	0f 2e d1             	ucomiss xmm2,xmm1
1003a9f3:	9f                   	lahf
1003a9f4:	f6 c4 44             	test   ah,0x44
1003a9f7:	7a 10                	jp     0x1003aa09
1003a9f9:	f3 0f 11 4c 24 04    	movss  DWORD PTR [esp+0x4],xmm1
1003a9ff:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
1003aa06:	10 
1003aa07:	eb 35                	jmp    0x1003aa3e
1003aa09:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
1003aa10:	10 
1003aa11:	f3 0f 5e c2          	divss  xmm0,xmm2
1003aa15:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
1003aa1b:	f3 0f 59 c8          	mulss  xmm1,xmm0
1003aa1f:	0f 29 4c 24 10       	movaps XMMWORD PTR [esp+0x10],xmm1
1003aa24:	f3 0f 10 4c 24 04    	movss  xmm1,DWORD PTR [esp+0x4]
1003aa2a:	f3 0f 59 c8          	mulss  xmm1,xmm0
1003aa2e:	f3 0f 11 4c 24 04    	movss  DWORD PTR [esp+0x4],xmm1
1003aa34:	f3 0f 10 4c 24 08    	movss  xmm1,DWORD PTR [esp+0x8]
1003aa3a:	f3 0f 59 c8          	mulss  xmm1,xmm0
1003aa3e:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
1003aa43:	51                   	push   ecx
1003aa44:	8b ce                	mov    ecx,esi
1003aa46:	f3 0f 11 4c 24 0c    	movss  DWORD PTR [esp+0xc],xmm1
1003aa4c:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1003aa51:	e8 4a d3 04 00       	call   0x10087da0
1003aa56:	0f 28 4c 24 10       	movaps xmm1,XMMWORD PTR [esp+0x10]
1003aa5b:	f3 0f 10 5c 24 04    	movss  xmm3,DWORD PTR [esp+0x4]
1003aa61:	f3 0f 10 54 24 08    	movss  xmm2,DWORD PTR [esp+0x8]
1003aa67:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1003aa6a:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
1003aa6e:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
1003aa74:	f3 0f 59 c8          	mulss  xmm1,xmm0
1003aa78:	f3 0f 59 d8          	mulss  xmm3,xmm0
1003aa7c:	f3 0f 58 49 20       	addss  xmm1,DWORD PTR [ecx+0x20]
1003aa81:	f3 0f 59 d0          	mulss  xmm2,xmm0
1003aa85:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
1003aa8a:	f3 0f 58 59 24       	addss  xmm3,DWORD PTR [ecx+0x24]
1003aa8f:	f3 0f 58 51 28       	addss  xmm2,DWORD PTR [ecx+0x28]
1003aa94:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003aa97:	0f 14 cb             	unpcklps xmm1,xmm3
1003aa9a:	f2 0f 59 05 78 13 1a 	mulsd  xmm0,QWORD PTR ds:0x101a1378
1003aaa1:	10 
1003aaa2:	f3 0f 11 54 24 18    	movss  DWORD PTR [esp+0x18],xmm2
1003aaa8:	8b 44 24 18          	mov    eax,DWORD PTR [esp+0x18]
1003aaac:	66 0f d6 49 20       	movq   QWORD PTR [ecx+0x20],xmm1
1003aab1:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1003aab4:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003aab8:	eb 05                	jmp    0x1003aabf
1003aaba:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
1003aabf:	8b 06                	mov    eax,DWORD PTR [esi]
1003aac1:	8b ce                	mov    ecx,esi
1003aac3:	f3 0f 11 44 24 08    	movss  DWORD PTR [esp+0x8],xmm0
1003aac9:	8b 80 bc 00 00 00    	mov    eax,DWORD PTR [eax+0xbc]
1003aacf:	ff d0                	call   eax
1003aad1:	85 c0                	test   eax,eax
1003aad3:	74 13                	je     0x1003aae8
1003aad5:	80 be fc 01 00 00 00 	cmp    BYTE PTR [esi+0x1fc],0x0
1003aadc:	75 0a                	jne    0x1003aae8
1003aade:	8b 06                	mov    eax,DWORD PTR [esi]
1003aae0:	8b ce                	mov    ecx,esi
1003aae2:	ff 90 38 02 00 00    	call   DWORD PTR [eax+0x238]
1003aae8:	ff 75 14             	push   DWORD PTR [ebp+0x14]
1003aaeb:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
1003aaf1:	51                   	push   ecx
1003aaf2:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1003aaf7:	8b ce                	mov    ecx,esi
1003aaf9:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1003aafc:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1003aaff:	e8 4c 11 05 00       	call   0x1008bc50
1003ab04:	5e                   	pop    esi
1003ab05:	8b e5                	mov    esp,ebp
1003ab07:	5d                   	pop    ebp
1003ab08:	c2 10 00             	ret    0x10
