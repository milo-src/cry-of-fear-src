
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100256e0 <.text+0x246e0>:
100256e0:	55                   	push   ebp
100256e1:	8b ec                	mov    ebp,esp
100256e3:	83 e4 f8             	and    esp,0xfffffff8
100256e6:	83 ec 08             	sub    esp,0x8
100256e9:	56                   	push   esi
100256ea:	8b f1                	mov    esi,ecx
100256ec:	57                   	push   edi
100256ed:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
100256f3:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100256f6:	f3 0f 10 48 24       	movss  xmm1,DWORD PTR [eax+0x24]
100256fb:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
10025700:	f3 0f 59 c0          	mulss  xmm0,xmm0
10025704:	f3 0f 59 c9          	mulss  xmm1,xmm1
10025708:	f3 0f 58 c1          	addss  xmm0,xmm1
1002570c:	0f 57 c9             	xorps  xmm1,xmm1
1002570f:	0f 5a c0             	cvtps2pd xmm0,xmm0
10025712:	66 0f 2e c8          	ucomisd xmm1,xmm0
10025716:	77 06                	ja     0x1002571e
10025718:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1002571c:	eb 05                	jmp    0x10025723
1002571e:	e8 6d 67 14 00       	call   0x1016be90
10025723:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
1002572a:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1002572e:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
10025734:	0f 85 a4 03 00 00    	jne    0x10025ade
1002573a:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10025741:	0f 85 97 03 00 00    	jne    0x10025ade
10025747:	83 be 28 01 00 00 02 	cmp    DWORD PTR [esi+0x128],0x2
1002574e:	0f 84 8a 03 00 00    	je     0x10025ade
10025754:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10025759:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1002575d:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
10025764:	0f 86 74 03 00 00    	jbe    0x10025ade
1002576a:	8b cf                	mov    ecx,edi
1002576c:	e8 2f 06 0d 00       	call   0x100f5da0
10025771:	8b 8e 28 01 00 00    	mov    ecx,DWORD PTR [esi+0x128]
10025777:	85 c0                	test   eax,eax
10025779:	0f 84 8c 00 00 00    	je     0x1002580b
1002577f:	85 c9                	test   ecx,ecx
10025781:	0f 85 fc 00 00 00    	jne    0x10025883
10025787:	8b 06                	mov    eax,DWORD PTR [esi]
10025789:	51                   	push   ecx
1002578a:	6a 01                	push   0x1
1002578c:	6a 0c                	push   0xc
1002578e:	8b ce                	mov    ecx,esi
10025790:	c7 86 28 01 00 00 05 	mov    DWORD PTR [esi+0x128],0x5
10025797:	00 00 00 
1002579a:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100257a0:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100257a6:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100257a9:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
100257af:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100257b2:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100257b8:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100257be:	83 c4 04             	add    esp,0x4
100257c1:	50                   	push   eax
100257c2:	e8 c9 9b fe ff       	call   0x1000f390
100257c7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100257cc:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
100257d0:	f3 0f 10 54 24 10    	movss  xmm2,DWORD PTR [esp+0x10]
100257d6:	0f 5a ca             	cvtps2pd xmm1,xmm2
100257d9:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100257dd:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
100257e4:	10 
100257e5:	0f 5a c0             	cvtps2pd xmm0,xmm0
100257e8:	f2 0f 58 c8          	addsd  xmm1,xmm0
100257ec:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
100257f0:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
100257f7:	00 
100257f8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100257fd:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
10025801:	f3 0f 11 96 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm2
10025808:	00 
10025809:	eb 75                	jmp    0x10025880
1002580b:	83 f9 05             	cmp    ecx,0x5
1002580e:	75 73                	jne    0x10025883
10025810:	8b 06                	mov    eax,DWORD PTR [esi]
10025812:	8b ce                	mov    ecx,esi
10025814:	6a 00                	push   0x0
10025816:	6a 01                	push   0x1
10025818:	6a 0d                	push   0xd
1002581a:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10025820:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10025826:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10025829:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1002582f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10025832:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10025838:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1002583e:	83 c4 04             	add    esp,0x4
10025841:	50                   	push   eax
10025842:	e8 49 9b fe ff       	call   0x1000f390
10025847:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002584c:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
10025850:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
10025856:	0f 28 c1             	movaps xmm0,xmm1
10025859:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1002585d:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10025864:	00 
10025865:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002586a:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
1002586e:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10025875:	00 00 00 
10025878:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
1002587f:	00 
10025880:	83 c4 08             	add    esp,0x8
10025883:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
10025889:	0f 57 c0             	xorps  xmm0,xmm0
1002588c:	0f 2f c8             	comiss xmm1,xmm0
1002588f:	0f 86 a9 00 00 00    	jbe    0x1002593e
10025895:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1002589b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1002589e:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
100258a5:	00 04 00 
100258a8:	0f 84 90 00 00 00    	je     0x1002593e
100258ae:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
100258b4:	83 f8 05             	cmp    eax,0x5
100258b7:	0f 84 81 00 00 00    	je     0x1002593e
100258bd:	83 f8 01             	cmp    eax,0x1
100258c0:	74 7c                	je     0x1002593e
100258c2:	8b 06                	mov    eax,DWORD PTR [esi]
100258c4:	8b ce                	mov    ecx,esi
100258c6:	6a 00                	push   0x0
100258c8:	6a 01                	push   0x1
100258ca:	6a 05                	push   0x5
100258cc:	c7 86 28 01 00 00 01 	mov    DWORD PTR [esi+0x128],0x1
100258d3:	00 00 00 
100258d6:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100258dc:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100258e2:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100258e5:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
100258eb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100258ee:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100258f4:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100258fa:	83 c4 04             	add    esp,0x4
100258fd:	50                   	push   eax
100258fe:	e8 8d 9a fe ff       	call   0x1000f390
10025903:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10025908:	83 c4 08             	add    esp,0x8
1002590b:	d9 5c 24 08          	fstp   DWORD PTR [esp+0x8]
1002590f:	f3 0f 10 4c 24 08    	movss  xmm1,DWORD PTR [esp+0x8]
10025915:	0f 28 c1             	movaps xmm0,xmm1
10025918:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1002591c:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10025923:	00 
10025924:	0f 57 c0             	xorps  xmm0,xmm0
10025927:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002592c:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
10025930:	f3 0f 11 8e 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm1
10025937:	00 
10025938:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
1002593e:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10025944:	8b f9                	mov    edi,ecx
10025946:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
10025949:	f7 82 a8 01 00 00 00 	test   DWORD PTR [edx+0x1a8],0x40000
10025950:	00 04 00 
10025953:	0f 84 cf 00 00 00    	je     0x10025a28
10025959:	0f 2f c8             	comiss xmm1,xmm0
1002595c:	0f 86 c6 00 00 00    	jbe    0x10025a28
10025962:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10025968:	83 f8 05             	cmp    eax,0x5
1002596b:	0f 84 b7 00 00 00    	je     0x10025a28
10025971:	83 f8 01             	cmp    eax,0x1
10025974:	0f 85 ae 00 00 00    	jne    0x10025a28
1002597a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002597f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10025983:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1002598a:	0f 86 98 00 00 00    	jbe    0x10025a28
10025990:	f3 0f 10 4a 24       	movss  xmm1,DWORD PTR [edx+0x24]
10025995:	f3 0f 10 42 20       	movss  xmm0,DWORD PTR [edx+0x20]
1002599a:	f3 0f 59 c0          	mulss  xmm0,xmm0
1002599e:	f3 0f 59 c9          	mulss  xmm1,xmm1
100259a2:	f3 0f 58 c1          	addss  xmm0,xmm1
100259a6:	0f 57 c9             	xorps  xmm1,xmm1
100259a9:	0f 5a c0             	cvtps2pd xmm0,xmm0
100259ac:	66 0f 2e c8          	ucomisd xmm1,xmm0
100259b0:	77 06                	ja     0x100259b8
100259b2:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100259b6:	eb 05                	jmp    0x100259bd
100259b8:	e8 d3 64 14 00       	call   0x1016be90
100259bd:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100259c1:	0f 57 c9             	xorps  xmm1,xmm1
100259c4:	0f 2e c1             	ucomiss xmm0,xmm1
100259c7:	9f                   	lahf
100259c8:	f6 c4 44             	test   ah,0x44
100259cb:	7b 5e                	jnp    0x10025a2b
100259cd:	8b 06                	mov    eax,DWORD PTR [esi]
100259cf:	8b ce                	mov    ecx,esi
100259d1:	6a 00                	push   0x0
100259d3:	6a 01                	push   0x1
100259d5:	6a 06                	push   0x6
100259d7:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100259dd:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100259e3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100259e6:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
100259ec:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100259ef:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100259f5:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100259fb:	83 c4 04             	add    esp,0x4
100259fe:	50                   	push   eax
100259ff:	e8 8c 99 fe ff       	call   0x1000f390
10025a04:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10025a09:	83 c4 08             	add    esp,0x8
10025a0c:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
10025a12:	d9 5c 24 08          	fstp   DWORD PTR [esp+0x8]
10025a16:	f3 0f 10 44 24 08    	movss  xmm0,DWORD PTR [esp+0x8]
10025a1c:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10025a20:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
10025a27:	00 
10025a28:	0f 57 c9             	xorps  xmm1,xmm1
10025a2b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10025a2e:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
10025a35:	00 04 00 
10025a38:	74 0b                	je     0x10025a45
10025a3a:	0f 2f 4c 24 0c       	comiss xmm1,DWORD PTR [esp+0xc]
10025a3f:	0f 82 99 00 00 00    	jb     0x10025ade
10025a45:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10025a4a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10025a4e:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
10025a55:	0f 86 83 00 00 00    	jbe    0x10025ade
10025a5b:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10025a61:	83 f8 05             	cmp    eax,0x5
10025a64:	74 78                	je     0x10025ade
10025a66:	83 f8 01             	cmp    eax,0x1
10025a69:	75 73                	jne    0x10025ade
10025a6b:	8b 06                	mov    eax,DWORD PTR [esi]
10025a6d:	8b ce                	mov    ecx,esi
10025a6f:	6a 00                	push   0x0
10025a71:	6a 01                	push   0x1
10025a73:	6a 07                	push   0x7
10025a75:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10025a7b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10025a81:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10025a84:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10025a8a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10025a8d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10025a93:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10025a99:	83 c4 04             	add    esp,0x4
10025a9c:	50                   	push   eax
10025a9d:	e8 ee 98 fe ff       	call   0x1000f390
10025aa2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10025aa7:	83 c4 08             	add    esp,0x8
10025aaa:	d9 5c 24 08          	fstp   DWORD PTR [esp+0x8]
10025aae:	f3 0f 10 4c 24 08    	movss  xmm1,DWORD PTR [esp+0x8]
10025ab4:	0f 28 c1             	movaps xmm0,xmm1
10025ab7:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10025abb:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10025ac2:	00 
10025ac3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10025ac8:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
10025acc:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10025ad3:	00 00 00 
10025ad6:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
10025add:	00 
10025ade:	8b ce                	mov    ecx,esi
10025ae0:	e8 7b 7a 0f 00       	call   0x1011d560
10025ae5:	5f                   	pop    edi
10025ae6:	5e                   	pop    esi
10025ae7:	8b e5                	mov    esp,ebp
10025ae9:	5d                   	pop    ebp
10025aea:	c3                   	ret
