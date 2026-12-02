
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010b700 <.text+0x10a700>:
1010b700:	55                   	push   ebp
1010b701:	8b ec                	mov    ebp,esp
1010b703:	56                   	push   esi
1010b704:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1010b707:	57                   	push   edi
1010b708:	8b f9                	mov    edi,ecx
1010b70a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010b70d:	f3 0f 10 80 70 01 00 	movss  xmm0,DWORD PTR [eax+0x170]
1010b714:	00 
1010b715:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
1010b71c:	9f                   	lahf
1010b71d:	f6 c4 44             	test   ah,0x44
1010b720:	0f 8b 85 02 00 00    	jnp    0x1010b9ab
1010b726:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010b729:	f6 80 a4 01 00 00 20 	test   BYTE PTR [eax+0x1a4],0x20
1010b730:	74 14                	je     0x1010b746
1010b732:	8b 06                	mov    eax,DWORD PTR [esi]
1010b734:	8b ce                	mov    ecx,esi
1010b736:	8b 80 d0 00 00 00    	mov    eax,DWORD PTR [eax+0xd0]
1010b73c:	ff d0                	call   eax
1010b73e:	85 c0                	test   eax,eax
1010b740:	0f 84 65 02 00 00    	je     0x1010b9ab
1010b746:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010b749:	f6 80 a4 01 00 00 08 	test   BYTE PTR [eax+0x1a4],0x8
1010b750:	74 14                	je     0x1010b766
1010b752:	8b 06                	mov    eax,DWORD PTR [esi]
1010b754:	8b ce                	mov    ecx,esi
1010b756:	8b 80 d0 00 00 00    	mov    eax,DWORD PTR [eax+0xd0]
1010b75c:	ff d0                	call   eax
1010b75e:	85 c0                	test   eax,eax
1010b760:	0f 85 45 02 00 00    	jne    0x1010b9ab
1010b766:	8b 06                	mov    eax,DWORD PTR [esi]
1010b768:	8b ce                	mov    ecx,esi
1010b76a:	8b 80 d0 00 00 00    	mov    eax,DWORD PTR [eax+0xd0]
1010b770:	ff d0                	call   eax
1010b772:	85 c0                	test   eax,eax
1010b774:	74 6f                	je     0x1010b7e5
1010b776:	ff 76 04             	push   DWORD PTR [esi+0x4]
1010b779:	e8 62 6e f0 ff       	call   0x100125e0
1010b77e:	8b d0                	mov    edx,eax
1010b780:	83 c4 04             	add    esp,0x4
1010b783:	85 d2                	test   edx,edx
1010b785:	74 5e                	je     0x1010b7e5
1010b787:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010b78a:	8b c8                	mov    ecx,eax
1010b78c:	83 b8 48 02 00 00 00 	cmp    DWORD PTR [eax+0x248],0x0
1010b793:	74 23                	je     0x1010b7b8
1010b795:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
1010b798:	8b f1                	mov    esi,ecx
1010b79a:	f3 0f 10 86 e4 01 00 	movss  xmm0,DWORD PTR [esi+0x1e4]
1010b7a1:	00 
1010b7a2:	0f 2f 80 64 01 00 00 	comiss xmm0,DWORD PTR [eax+0x164]
1010b7a9:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1010b7ac:	72 0a                	jb     0x1010b7b8
1010b7ae:	c6 82 2a 1f 00 00 01 	mov    BYTE PTR [edx+0x1f2a],0x1
1010b7b5:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1010b7b8:	83 b9 4c 02 00 00 00 	cmp    DWORD PTR [ecx+0x24c],0x0
1010b7bf:	74 24                	je     0x1010b7e5
1010b7c1:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
1010b7c4:	f3 0f 10 81 e4 01 00 	movss  xmm0,DWORD PTR [ecx+0x1e4]
1010b7cb:	00 
1010b7cc:	0f 2f 80 64 01 00 00 	comiss xmm0,DWORD PTR [eax+0x164]
1010b7d3:	72 10                	jb     0x1010b7e5
1010b7d5:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
1010b7db:	50                   	push   eax
1010b7dc:	50                   	push   eax
1010b7dd:	e8 9e b9 00 00       	call   0x10117180
1010b7e2:	83 c4 08             	add    esp,0x8
1010b7e5:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1010b7eb:	85 c9                	test   ecx,ecx
1010b7ed:	0f 84 c5 00 00 00    	je     0x1010b8b8
1010b7f3:	8b 01                	mov    eax,DWORD PTR [ecx]
1010b7f5:	8b 40 20             	mov    eax,DWORD PTR [eax+0x20]
1010b7f8:	ff d0                	call   eax
1010b7fa:	85 c0                	test   eax,eax
1010b7fc:	0f 84 b6 00 00 00    	je     0x1010b8b8
1010b802:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1010b805:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010b80a:	f3 0f 10 81 e8 01 00 	movss  xmm0,DWORD PTR [ecx+0x1e8]
1010b811:	00 
1010b812:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1010b816:	0f 2f c1             	comiss xmm0,xmm1
1010b819:	76 5c                	jbe    0x1010b877
1010b81b:	0f 2e 89 04 02 00 00 	ucomiss xmm1,DWORD PTR [ecx+0x204]
1010b822:	9f                   	lahf
1010b823:	f6 c4 44             	test   ah,0x44
1010b826:	0f 8b b6 00 00 00    	jnp    0x1010b8e2
1010b82c:	8b 06                	mov    eax,DWORD PTR [esi]
1010b82e:	8b ce                	mov    ecx,esi
1010b830:	8b 80 d0 00 00 00    	mov    eax,DWORD PTR [eax+0xd0]
1010b836:	ff d0                	call   eax
1010b838:	85 c0                	test   eax,eax
1010b83a:	0f 84 6b 01 00 00    	je     0x1010b9ab
1010b840:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010b843:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1010b849:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1010b84f:	ba 01 00 00 00       	mov    edx,0x1
1010b854:	83 c4 04             	add    esp,0x4
1010b857:	8d 48 ff             	lea    ecx,[eax-0x1]
1010b85a:	d3 e2                	shl    edx,cl
1010b85c:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1010b85f:	8b 81 88 01 00 00    	mov    eax,DWORD PTR [ecx+0x188]
1010b865:	85 c2                	test   edx,eax
1010b867:	0f 85 3e 01 00 00    	jne    0x1010b9ab
1010b86d:	0b c2                	or     eax,edx
1010b86f:	89 81 88 01 00 00    	mov    DWORD PTR [ecx+0x188],eax
1010b875:	eb 6b                	jmp    0x1010b8e2
1010b877:	c7 81 88 01 00 00 00 	mov    DWORD PTR [ecx+0x188],0x0
1010b87e:	00 00 00 
1010b881:	8b ce                	mov    ecx,esi
1010b883:	8b 06                	mov    eax,DWORD PTR [esi]
1010b885:	8b 80 d0 00 00 00    	mov    eax,DWORD PTR [eax+0xd0]
1010b88b:	ff d0                	call   eax
1010b88d:	85 c0                	test   eax,eax
1010b88f:	74 51                	je     0x1010b8e2
1010b891:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010b894:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1010b89a:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1010b8a0:	ba 01 00 00 00       	mov    edx,0x1
1010b8a5:	83 c4 04             	add    esp,0x4
1010b8a8:	8d 48 ff             	lea    ecx,[eax-0x1]
1010b8ab:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010b8ae:	d3 e2                	shl    edx,cl
1010b8b0:	09 90 88 01 00 00    	or     DWORD PTR [eax+0x188],edx
1010b8b6:	eb 2a                	jmp    0x1010b8e2
1010b8b8:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1010b8bb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010b8c0:	f3 0f 10 81 e8 01 00 	movss  xmm0,DWORD PTR [ecx+0x1e8]
1010b8c7:	00 
1010b8c8:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1010b8cc:	0f 2f c1             	comiss xmm0,xmm1
1010b8cf:	76 11                	jbe    0x1010b8e2
1010b8d1:	0f 2e 89 04 02 00 00 	ucomiss xmm1,DWORD PTR [ecx+0x204]
1010b8d8:	9f                   	lahf
1010b8d9:	f6 c4 44             	test   ah,0x44
1010b8dc:	0f 8a c9 00 00 00    	jp     0x1010b9ab
1010b8e2:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010b8e5:	0f 57 c9             	xorps  xmm1,xmm1
1010b8e8:	8b 8f 78 01 00 00    	mov    ecx,DWORD PTR [edi+0x178]
1010b8ee:	8b 16                	mov    edx,DWORD PTR [esi]
1010b8f0:	51                   	push   ecx
1010b8f1:	f3 0f 10 80 e4 01 00 	movss  xmm0,DWORD PTR [eax+0x1e4]
1010b8f8:	00 
1010b8f9:	0f 5a c0             	cvtps2pd xmm0,xmm0
1010b8fc:	51                   	push   ecx
1010b8fd:	8b ce                	mov    ecx,esi
1010b8ff:	f2 0f 59 05 48 1e 1a 	mulsd  xmm0,QWORD PTR ds:0x101a1e48
1010b906:	10 
1010b907:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1010b90b:	0f 2f c8             	comiss xmm1,xmm0
1010b90e:	76 11                	jbe    0x1010b921
1010b910:	0f 57 05 e0 13 1a 10 	xorps  xmm0,XMMWORD PTR ds:0x101a13e0
1010b917:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1010b91c:	ff 52 68             	call   DWORD PTR [edx+0x68]
1010b91f:	eb 0a                	jmp    0x1010b92b
1010b921:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1010b926:	50                   	push   eax
1010b927:	50                   	push   eax
1010b928:	ff 52 64             	call   DWORD PTR [edx+0x64]
1010b92b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010b930:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1010b933:	8b 00                	mov    eax,DWORD PTR [eax]
1010b935:	89 81 04 02 00 00    	mov    DWORD PTR [ecx+0x204],eax
1010b93b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010b940:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1010b944:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010b947:	0f 5a c0             	cvtps2pd xmm0,xmm0
1010b94a:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
1010b951:	10 
1010b952:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1010b956:	f3 0f 11 80 e8 01 00 	movss  DWORD PTR [eax+0x1e8],xmm0
1010b95d:	00 
1010b95e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010b961:	83 b8 cc 01 00 00 00 	cmp    DWORD PTR [eax+0x1cc],0x0
1010b968:	74 41                	je     0x1010b9ab
1010b96a:	f6 80 a4 01 00 00 10 	test   BYTE PTR [eax+0x1a4],0x10
1010b971:	74 10                	je     0x1010b983
1010b973:	8b 06                	mov    eax,DWORD PTR [esi]
1010b975:	8b ce                	mov    ecx,esi
1010b977:	8b 80 d0 00 00 00    	mov    eax,DWORD PTR [eax+0xd0]
1010b97d:	ff d0                	call   eax
1010b97f:	85 c0                	test   eax,eax
1010b981:	74 28                	je     0x1010b9ab
1010b983:	51                   	push   ecx
1010b984:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1010b98b:	8b cf                	mov    ecx,edi
1010b98d:	6a 03                	push   0x3
1010b98f:	56                   	push   esi
1010b990:	e8 9b 6f ff ff       	call   0x10102930
1010b995:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010b998:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
1010b99f:	74 0a                	je     0x1010b9ab
1010b9a1:	c7 80 cc 01 00 00 00 	mov    DWORD PTR [eax+0x1cc],0x0
1010b9a8:	00 00 00 
1010b9ab:	5f                   	pop    edi
1010b9ac:	5e                   	pop    esi
1010b9ad:	5d                   	pop    ebp
1010b9ae:	c2 04 00             	ret    0x4
