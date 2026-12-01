
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b8780 <.text+0xb7780>:
100b8780:	55                   	push   ebp
100b8781:	8b ec                	mov    ebp,esp
100b8783:	83 ec 0c             	sub    esp,0xc
100b8786:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b878b:	56                   	push   esi
100b878c:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100b878f:	57                   	push   edi
100b8790:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b8796:	8b f9                	mov    edi,ecx
100b8798:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
100b879b:	03 82 cc 01 00 00    	add    eax,DWORD PTR [edx+0x1cc]
100b87a1:	50                   	push   eax
100b87a2:	56                   	push   esi
100b87a3:	e8 38 fa ff ff       	call   0x100b81e0
100b87a8:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100b87ab:	83 c4 08             	add    esp,0x8
100b87ae:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
100b87b1:	8b 81 88 01 00 00    	mov    eax,DWORD PTR [ecx+0x188]
100b87b7:	83 e8 01             	sub    eax,0x1
100b87ba:	74 27                	je     0x100b87e3
100b87bc:	83 e8 01             	sub    eax,0x1
100b87bf:	74 14                	je     0x100b87d5
100b87c1:	83 e8 01             	sub    eax,0x1
100b87c4:	75 2f                	jne    0x100b87f5
100b87c6:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100b87cd:	10 
100b87ce:	f3 0f 5e 45 08       	divss  xmm0,DWORD PTR [ebp+0x8]
100b87d3:	eb 1b                	jmp    0x100b87f0
100b87d5:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
100b87da:	0f 57 05 e0 13 1a 10 	xorps  xmm0,XMMWORD PTR ds:0x101a13e0
100b87e1:	eb 0d                	jmp    0x100b87f0
100b87e3:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100b87ea:	10 
100b87eb:	f3 0f 5c 45 08       	subss  xmm0,DWORD PTR [ebp+0x8]
100b87f0:	f3 0f 11 45 08       	movss  DWORD PTR [ebp+0x8],xmm0
100b87f5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b87fa:	8b 89 d4 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d4]
100b8800:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100b8806:	51                   	push   ecx
100b8807:	56                   	push   esi
100b8808:	e8 d3 f9 ff ff       	call   0x100b81e0
100b880d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b8812:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100b8815:	d8 45 08             	fadd   DWORD PTR [ebp+0x8]
100b8818:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b881e:	03 81 d8 01 00 00    	add    eax,DWORD PTR [ecx+0x1d8]
100b8824:	50                   	push   eax
100b8825:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
100b8828:	56                   	push   esi
100b8829:	e8 b2 f9 ff ff       	call   0x100b81e0
100b882e:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100b8831:	83 c4 10             	add    esp,0x10
100b8834:	d8 4d 08             	fmul   DWORD PTR [ebp+0x8]
100b8837:	8b 91 ec 01 00 00    	mov    edx,DWORD PTR [ecx+0x1ec]
100b883d:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
100b8840:	85 d2                	test   edx,edx
100b8842:	0f 84 36 01 00 00    	je     0x100b897e
100b8848:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b884d:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b8853:	03 c2                	add    eax,edx
100b8855:	50                   	push   eax
100b8856:	56                   	push   esi
100b8857:	e8 84 f9 ff ff       	call   0x100b81e0
100b885c:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100b885f:	83 c4 08             	add    esp,0x8
100b8862:	f3 0f 10 4d 08       	movss  xmm1,DWORD PTR [ebp+0x8]
100b8867:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
100b886a:	f3 0f 11 4d f4       	movss  DWORD PTR [ebp-0xc],xmm1
100b886f:	8b 88 f0 01 00 00    	mov    ecx,DWORD PTR [eax+0x1f0]
100b8875:	85 c9                	test   ecx,ecx
100b8877:	0f 84 ec 00 00 00    	je     0x100b8969
100b887d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b8882:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b8888:	03 c1                	add    eax,ecx
100b888a:	50                   	push   eax
100b888b:	56                   	push   esi
100b888c:	e8 4f f9 ff ff       	call   0x100b81e0
100b8891:	f3 0f 10 4d f4       	movss  xmm1,DWORD PTR [ebp-0xc]
100b8896:	83 c4 08             	add    esp,0x8
100b8899:	f3 0f 10 5d fc       	movss  xmm3,DWORD PTR [ebp-0x4]
100b889e:	0f 2f cb             	comiss xmm1,xmm3
100b88a1:	d9 5d f8             	fstp   DWORD PTR [ebp-0x8]
100b88a4:	f3 0f 10 55 f8       	movss  xmm2,DWORD PTR [ebp-0x8]
100b88a9:	72 09                	jb     0x100b88b4
100b88ab:	0f 2f d1             	comiss xmm2,xmm1
100b88ae:	0f 83 f9 00 00 00    	jae    0x100b89ad
100b88b4:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100b88b7:	f3 0f 2c 80 68 01 00 	cvttss2si eax,DWORD PTR [eax+0x168]
100b88be:	00 
100b88bf:	83 e8 00             	sub    eax,0x0
100b88c2:	0f 84 91 00 00 00    	je     0x100b8959
100b88c8:	83 e8 01             	sub    eax,0x1
100b88cb:	74 46                	je     0x100b8913
100b88cd:	83 e8 01             	sub    eax,0x1
100b88d0:	0f 85 98 00 00 00    	jne    0x100b896e
100b88d6:	0f 2f d9             	comiss xmm3,xmm1
100b88d9:	77 23                	ja     0x100b88fe
100b88db:	0f 2f ca             	comiss xmm1,xmm2
100b88de:	0f 86 c9 00 00 00    	jbe    0x100b89ad
100b88e4:	0f 2f d9             	comiss xmm3,xmm1
100b88e7:	77 15                	ja     0x100b88fe
100b88e9:	0f 28 c2             	movaps xmm0,xmm2
100b88ec:	f3 0f 58 c2          	addss  xmm0,xmm2
100b88f0:	f3 0f 5c c1          	subss  xmm0,xmm1
100b88f4:	0f 28 c8             	movaps xmm1,xmm0
100b88f7:	f3 0f 11 4d 08       	movss  DWORD PTR [ebp+0x8],xmm1
100b88fc:	eb d8                	jmp    0x100b88d6
100b88fe:	0f 28 c2             	movaps xmm0,xmm2
100b8901:	f3 0f 58 c3          	addss  xmm0,xmm3
100b8905:	f3 0f 5c c1          	subss  xmm0,xmm1
100b8909:	0f 28 c8             	movaps xmm1,xmm0
100b890c:	f3 0f 11 4d 08       	movss  DWORD PTR [ebp+0x8],xmm1
100b8911:	eb c3                	jmp    0x100b88d6
100b8913:	0f 2f d9             	comiss xmm3,xmm1
100b8916:	76 19                	jbe    0x100b8931
100b8918:	0f 28 e2             	movaps xmm4,xmm2
100b891b:	f3 0f 5c e3          	subss  xmm4,xmm3
100b891f:	90                   	nop
100b8920:	0f 28 c4             	movaps xmm0,xmm4
100b8923:	f3 0f 58 c8          	addss  xmm1,xmm0
100b8927:	0f 2f d9             	comiss xmm3,xmm1
100b892a:	77 f4                	ja     0x100b8920
100b892c:	f3 0f 11 4d 08       	movss  DWORD PTR [ebp+0x8],xmm1
100b8931:	0f 2f ca             	comiss xmm1,xmm2
100b8934:	76 77                	jbe    0x100b89ad
100b8936:	0f 28 c2             	movaps xmm0,xmm2
100b8939:	f3 0f 5c c3          	subss  xmm0,xmm3
100b893d:	0f 1f 00             	nop    DWORD PTR [eax]
100b8940:	f3 0f 5c c8          	subss  xmm1,xmm0
100b8944:	0f 2f ca             	comiss xmm1,xmm2
100b8947:	77 f7                	ja     0x100b8940
100b8949:	f3 0f 11 4d 08       	movss  DWORD PTR [ebp+0x8],xmm1
100b894e:	d9 45 08             	fld    DWORD PTR [ebp+0x8]
100b8951:	5f                   	pop    edi
100b8952:	5e                   	pop    esi
100b8953:	8b e5                	mov    esp,ebp
100b8955:	5d                   	pop    ebp
100b8956:	c2 04 00             	ret    0x4
100b8959:	0f 2f d9             	comiss xmm3,xmm1
100b895c:	77 15                	ja     0x100b8973
100b895e:	d9 45 f8             	fld    DWORD PTR [ebp-0x8]
100b8961:	5f                   	pop    edi
100b8962:	5e                   	pop    esi
100b8963:	8b e5                	mov    esp,ebp
100b8965:	5d                   	pop    ebp
100b8966:	c2 04 00             	ret    0x4
100b8969:	f3 0f 10 5d fc       	movss  xmm3,DWORD PTR [ebp-0x4]
100b896e:	0f 2f cb             	comiss xmm1,xmm3
100b8971:	77 3a                	ja     0x100b89ad
100b8973:	d9 45 fc             	fld    DWORD PTR [ebp-0x4]
100b8976:	5f                   	pop    edi
100b8977:	5e                   	pop    esi
100b8978:	8b e5                	mov    esp,ebp
100b897a:	5d                   	pop    ebp
100b897b:	c2 04 00             	ret    0x4
100b897e:	8b 89 f0 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1f0]
100b8984:	85 c9                	test   ecx,ecx
100b8986:	74 25                	je     0x100b89ad
100b8988:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b898d:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b8993:	03 c1                	add    eax,ecx
100b8995:	50                   	push   eax
100b8996:	56                   	push   esi
100b8997:	e8 44 f8 ff ff       	call   0x100b81e0
100b899c:	d9 5d f8             	fstp   DWORD PTR [ebp-0x8]
100b899f:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
100b89a4:	83 c4 08             	add    esp,0x8
100b89a7:	0f 2f 45 08          	comiss xmm0,DWORD PTR [ebp+0x8]
100b89ab:	76 b1                	jbe    0x100b895e
100b89ad:	d9 45 08             	fld    DWORD PTR [ebp+0x8]
100b89b0:	5f                   	pop    edi
100b89b1:	5e                   	pop    esi
100b89b2:	8b e5                	mov    esp,ebp
100b89b4:	5d                   	pop    ebp
100b89b5:	c2 04 00             	ret    0x4
