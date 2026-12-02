
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ad910 <.text+0xac910>:
100ad910:	55                   	push   ebp
100ad911:	8b ec                	mov    ebp,esp
100ad913:	83 ec 0c             	sub    esp,0xc
100ad916:	56                   	push   esi
100ad917:	8b f1                	mov    esi,ecx
100ad919:	57                   	push   edi
100ad91a:	8b 06                	mov    eax,DWORD PTR [esi]
100ad91c:	ff 50 30             	call   DWORD PTR [eax+0x30]
100ad91f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ad922:	0f 57 c0             	xorps  xmm0,xmm0
100ad925:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
100ad92c:	75 08                	jne    0x100ad936
100ad92e:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100ad935:	10 
100ad936:	f3 0f 11 80 70 01 00 	movss  DWORD PTR [eax+0x170],xmm0
100ad93d:	00 
100ad93e:	83 be 14 01 00 00 00 	cmp    DWORD PTR [esi+0x114],0x0
100ad945:	74 6a                	je     0x100ad9b1
100ad947:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ad94a:	f3 0f 10 0d d8 1d 1a 	movss  xmm1,DWORD PTR ds:0x101a1dd8
100ad951:	10 
100ad952:	83 88 a8 01 00 00 20 	or     DWORD PTR [eax+0x1a8],0x20
100ad959:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100ad95c:	f3 0f 10 99 dc 00 00 	movss  xmm3,DWORD PTR [ecx+0xdc]
100ad963:	00 
100ad964:	f3 0f 10 91 e0 00 00 	movss  xmm2,DWORD PTR [ecx+0xe0]
100ad96b:	00 
100ad96c:	f3 0f 58 99 e8 00 00 	addss  xmm3,DWORD PTR [ecx+0xe8]
100ad973:	00 
100ad974:	f3 0f 10 81 e4 00 00 	movss  xmm0,DWORD PTR [ecx+0xe4]
100ad97b:	00 
100ad97c:	f3 0f 58 91 ec 00 00 	addss  xmm2,DWORD PTR [ecx+0xec]
100ad983:	00 
100ad984:	f3 0f 58 81 f0 00 00 	addss  xmm0,DWORD PTR [ecx+0xf0]
100ad98b:	00 
100ad98c:	f3 0f 59 d9          	mulss  xmm3,xmm1
100ad990:	f3 0f 59 d1          	mulss  xmm2,xmm1
100ad994:	f3 0f 59 c1          	mulss  xmm0,xmm1
100ad998:	0f 14 da             	unpcklps xmm3,xmm2
100ad99b:	66 0f d6 99 78 01 00 	movq   QWORD PTR [ecx+0x178],xmm3
100ad9a2:	00 
100ad9a3:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
100ad9a8:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
100ad9ab:	89 81 80 01 00 00    	mov    DWORD PTR [ecx+0x180],eax
100ad9b1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ad9b4:	c7 80 0c 01 00 00 04 	mov    DWORD PTR [eax+0x10c],0x4
100ad9bb:	00 00 00 
100ad9be:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ad9c1:	c7 80 08 01 00 00 07 	mov    DWORD PTR [eax+0x108],0x7
100ad9c8:	00 00 00 
100ad9cb:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100ad9ce:	8b 41 54             	mov    eax,DWORD PTR [ecx+0x54]
100ad9d1:	89 86 f8 00 00 00    	mov    DWORD PTR [esi+0xf8],eax
100ad9d7:	c7 41 54 00 00 00 00 	mov    DWORD PTR [ecx+0x54],0x0
100ad9de:	83 be ec 00 00 00 00 	cmp    DWORD PTR [esi+0xec],0x0
100ad9e5:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100ad9e8:	f3 0f 2c 82 64 01 00 	cvttss2si eax,DWORD PTR [edx+0x164]
100ad9ef:	00 
100ad9f0:	89 86 08 01 00 00    	mov    DWORD PTR [esi+0x108],eax
100ad9f6:	f3 0f 2c 82 50 01 00 	cvttss2si eax,DWORD PTR [edx+0x150]
100ad9fd:	00 
100ad9fe:	89 86 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],eax
100ada04:	8b 82 4c 01 00 00    	mov    eax,DWORD PTR [edx+0x14c]
100ada0a:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
100ada10:	75 0d                	jne    0x100ada1f
100ada12:	c7 82 10 02 00 00 01 	mov    DWORD PTR [edx+0x210],0x1
100ada19:	00 00 00 
100ada1c:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100ada1f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ada24:	8b 8a b8 00 00 00    	mov    ecx,DWORD PTR [edx+0xb8]
100ada2a:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100ada30:	51                   	push   ecx
100ada31:	ff b2 0c 02 00 00    	push   DWORD PTR [edx+0x20c]
100ada37:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
100ada3d:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
100ada40:	83 c4 08             	add    esp,0x8
100ada43:	c7 46 7c 80 c0 0a 10 	mov    DWORD PTR [esi+0x7c],0x100ac080
100ada4a:	c7 86 80 00 00 00 e0 	mov    DWORD PTR [esi+0x80],0x100ac1e0
100ada51:	c1 0a 10 
100ada54:	f6 87 a4 01 00 00 01 	test   BYTE PTR [edi+0x1a4],0x1
100ada5b:	74 07                	je     0x100ada64
100ada5d:	c7 46 7c 00 00 00 00 	mov    DWORD PTR [esi+0x7c],0x0
100ada64:	8b ce                	mov    ecx,esi
100ada66:	e8 15 f1 ff ff       	call   0x100acb80
100ada6b:	85 c0                	test   eax,eax
100ada6d:	75 12                	jne    0x100ada81
100ada6f:	39 87 4c 01 00 00    	cmp    DWORD PTR [edi+0x14c],eax
100ada75:	74 0a                	je     0x100ada81
100ada77:	81 8f a8 01 00 00 00 	or     DWORD PTR [edi+0x1a8],0x2000000
100ada7e:	00 00 02 
100ada81:	8b 46 64             	mov    eax,DWORD PTR [esi+0x64]
100ada84:	5f                   	pop    edi
100ada85:	5e                   	pop    esi
100ada86:	83 f8 20             	cmp    eax,0x20
100ada89:	7c 13                	jl     0x100ada9e
100ada8b:	68 14 b2 1c 10       	push   0x101cb214
100ada90:	50                   	push   eax
100ada91:	ff 15 f4 2f 22 10    	call   DWORD PTR ds:0x10222ff4
100ada97:	83 c4 08             	add    esp,0x8
100ada9a:	8b e5                	mov    esp,ebp
100ada9c:	5d                   	pop    ebp
100ada9d:	c3                   	ret
100ada9e:	83 f8 e0             	cmp    eax,0xffffffe0
100adaa1:	7f 11                	jg     0x100adab4
100adaa3:	f7 d8                	neg    eax
100adaa5:	68 18 b2 1c 10       	push   0x101cb218
100adaaa:	50                   	push   eax
100adaab:	ff 15 f4 2f 22 10    	call   DWORD PTR ds:0x10222ff4
100adab1:	83 c4 08             	add    esp,0x8
100adab4:	8b e5                	mov    esp,ebp
100adab6:	5d                   	pop    ebp
100adab7:	c3                   	ret
