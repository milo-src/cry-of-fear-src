
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003a7d0 <.text+0x397d0>:
1003a7d0:	53                   	push   ebx
1003a7d1:	8b dc                	mov    ebx,esp
1003a7d3:	83 ec 08             	sub    esp,0x8
1003a7d6:	83 e4 f0             	and    esp,0xfffffff0
1003a7d9:	83 c4 04             	add    esp,0x4
1003a7dc:	55                   	push   ebp
1003a7dd:	8b 6b 04             	mov    ebp,DWORD PTR [ebx+0x4]
1003a7e0:	89 6c 24 04          	mov    DWORD PTR [esp+0x4],ebp
1003a7e4:	8b ec                	mov    ebp,esp
1003a7e6:	83 ec 3c             	sub    esp,0x3c
1003a7e9:	56                   	push   esi
1003a7ea:	8b f1                	mov    esi,ecx
1003a7ec:	8b 06                	mov    eax,DWORD PTR [esi]
1003a7ee:	ff 50 30             	call   DWORD PTR [eax+0x30]
1003a7f1:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1003a7f4:	8b 91 b8 00 00 00    	mov    edx,DWORD PTR [ecx+0xb8]
1003a7fa:	85 d2                	test   edx,edx
1003a7fc:	74 10                	je     0x1003a80e
1003a7fe:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003a803:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1003a809:	03 c2                	add    eax,edx
1003a80b:	50                   	push   eax
1003a80c:	eb 05                	jmp    0x1003a813
1003a80e:	68 2c e8 1a 10       	push   0x101ae82c
1003a813:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1003a819:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1003a81f:	83 c4 08             	add    esp,0x8
1003a822:	68 80 af 1a 10       	push   0x101aaf80
1003a827:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
1003a82d:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1003a830:	f3 0f 2c 45 fc       	cvttss2si eax,DWORD PTR [ebp-0x4]
1003a835:	c7 45 f8 00 00 90 42 	mov    DWORD PTR [ebp-0x8],0x42900000
1003a83c:	c7 45 ec 00 00 00 00 	mov    DWORD PTR [ebp-0x14],0x0
1003a843:	66 0f 6e c0          	movd   xmm0,eax
1003a847:	f7 d8                	neg    eax
1003a849:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1003a84c:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
1003a851:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
1003a856:	66 0f 6e c0          	movd   xmm0,eax
1003a85a:	8d 45 f0             	lea    eax,[ebp-0x10]
1003a85d:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1003a860:	50                   	push   eax
1003a861:	8d 45 e4             	lea    eax,[ebp-0x1c]
1003a864:	50                   	push   eax
1003a865:	ff 76 04             	push   DWORD PTR [esi+0x4]
1003a868:	f3 0f 11 45 e4       	movss  DWORD PTR [ebp-0x1c],xmm0
1003a86d:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
1003a872:	0f 57 c0             	xorps  xmm0,xmm0
1003a875:	0f 29 45 d0          	movaps XMMWORD PTR [ebp-0x30],xmm0
1003a879:	e8 b2 f7 0d 00       	call   0x1011a030
1003a87e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003a881:	83 c4 10             	add    esp,0x10
1003a884:	0f 28 4d d0          	movaps xmm1,XMMWORD PTR [ebp-0x30]
1003a888:	c7 80 0c 01 00 00 03 	mov    DWORD PTR [eax+0x10c],0x3
1003a88f:	00 00 00 
1003a892:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003a895:	c7 80 08 01 00 00 04 	mov    DWORD PTR [eax+0x108],0x4
1003a89c:	00 00 00 
1003a89f:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1003a8a2:	c7 86 1c 03 00 00 f7 	mov    DWORD PTR [esi+0x31c],0xf7
1003a8a9:	00 00 00 
1003a8ac:	f3 0f 10 81 64 01 00 	movss  xmm0,DWORD PTR [ecx+0x164]
1003a8b3:	00 
1003a8b4:	0f 2e c1             	ucomiss xmm0,xmm1
1003a8b7:	9f                   	lahf
1003a8b8:	f6 c4 44             	test   ah,0x44
1003a8bb:	7a 13                	jp     0x1003a8d0
1003a8bd:	f3 0f 10 05 b0 67 22 	movss  xmm0,DWORD PTR ds:0x102267b0
1003a8c4:	10 
1003a8c5:	f3 0f 11 81 64 01 00 	movss  DWORD PTR [ecx+0x164],xmm0
1003a8cc:	00 
1003a8cd:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1003a8d0:	0f 14 c9             	unpcklps xmm1,xmm1
1003a8d3:	66 0f d6 89 78 01 00 	movq   QWORD PTR [ecx+0x178],xmm1
1003a8da:	00 
1003a8db:	c7 45 ec 00 00 e0 41 	mov    DWORD PTR [ebp-0x14],0x41e00000
1003a8e2:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
1003a8e5:	89 81 80 01 00 00    	mov    DWORD PTR [ecx+0x180],eax
1003a8eb:	8b ce                	mov    ecx,esi
1003a8ed:	8b 06                	mov    eax,DWORD PTR [esi]
1003a8ef:	c7 86 08 02 00 00 00 	mov    DWORD PTR [esi+0x208],0x3f000000
1003a8f6:	00 00 3f 
1003a8f9:	c7 86 24 02 00 00 00 	mov    DWORD PTR [esi+0x224],0x0
1003a900:	00 00 00 
1003a903:	c7 86 04 03 00 00 40 	mov    DWORD PTR [esi+0x304],0x340
1003a90a:	03 00 00 
1003a90d:	ff 90 3c 01 00 00    	call   DWORD PTR [eax+0x13c]
1003a913:	5e                   	pop    esi
1003a914:	8b e5                	mov    esp,ebp
1003a916:	5d                   	pop    ebp
1003a917:	8b e3                	mov    esp,ebx
1003a919:	5b                   	pop    ebx
1003a91a:	c3                   	ret
