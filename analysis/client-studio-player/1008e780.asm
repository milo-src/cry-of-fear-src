
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008e780 <.text+0x8d780>:
1008e780:	55                   	push   ebp
1008e781:	8b ec                	mov    ebp,esp
1008e783:	83 ec 4c             	sub    esp,0x4c
1008e786:	a1 00 06 19 10       	mov    eax,ds:0x10190600
1008e78b:	33 c5                	xor    eax,ebp
1008e78d:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1008e790:	53                   	push   ebx
1008e791:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
1008e794:	56                   	push   esi
1008e795:	57                   	push   edi
1008e796:	8b f9                	mov    edi,ecx
1008e798:	8b 4f 30             	mov    ecx,DWORD PTR [edi+0x30]
1008e79b:	8b 57 44             	mov    edx,DWORD PTR [edi+0x44]
1008e79e:	8b 81 dc 02 00 00    	mov    eax,DWORD PTR [ecx+0x2dc]
1008e7a4:	3b 82 a4 00 00 00    	cmp    eax,DWORD PTR [edx+0xa4]
1008e7aa:	7c 10                	jl     0x1008e7bc
1008e7ac:	c7 81 dc 02 00 00 00 	mov    DWORD PTR [ecx+0x2dc],0x0
1008e7b3:	00 00 00 
1008e7b6:	8b 4f 30             	mov    ecx,DWORD PTR [edi+0x30]
1008e7b9:	8b 57 44             	mov    edx,DWORD PTR [edi+0x44]
1008e7bc:	69 b1 dc 02 00 00 b0 	imul   esi,DWORD PTR [ecx+0x2dc],0xb0
1008e7c3:	00 00 00 
1008e7c6:	8b cf                	mov    ecx,edi
1008e7c8:	8b 07                	mov    eax,DWORD PTR [edi]
1008e7ca:	03 b2 a8 00 00 00    	add    esi,DWORD PTR [edx+0xa8]
1008e7d0:	8b 40 2c             	mov    eax,DWORD PTR [eax+0x2c]
1008e7d3:	03 f2                	add    esi,edx
1008e7d5:	56                   	push   esi
1008e7d6:	ff d0                	call   eax
1008e7d8:	8b 07                	mov    eax,DWORD PTR [edi]
1008e7da:	8b cf                	mov    ecx,edi
1008e7dc:	56                   	push   esi
1008e7dd:	53                   	push   ebx
1008e7de:	dd 5d b4             	fstp   QWORD PTR [ebp-0x4c]
1008e7e1:	ff 50 10             	call   DWORD PTR [eax+0x10]
1008e7e4:	f2 0f 10 45 b4       	movsd  xmm0,QWORD PTR [ebp-0x4c]
1008e7e9:	8b 17                	mov    edx,DWORD PTR [edi]
1008e7eb:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1008e7ef:	51                   	push   ecx
1008e7f0:	8b cf                	mov    ecx,edi
1008e7f2:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1008e7f7:	50                   	push   eax
1008e7f8:	56                   	push   esi
1008e7f9:	68 48 5b 55 10       	push   0x10555b48
1008e7fe:	68 48 55 55 10       	push   0x10555548
1008e803:	ff 52 44             	call   DWORD PTR [edx+0x44]
1008e806:	8b 47 44             	mov    eax,DWORD PTR [edi+0x44]
1008e809:	c7 45 b8 00 00 00 00 	mov    DWORD PTR [ebp-0x48],0x0
1008e810:	8b 88 90 00 00 00    	mov    ecx,DWORD PTR [eax+0x90]
1008e816:	83 c1 20             	add    ecx,0x20
1008e819:	83 b8 8c 00 00 00 00 	cmp    DWORD PTR [eax+0x8c],0x0
1008e820:	0f 8e c6 01 00 00    	jle    0x1008e9ec
1008e826:	33 f6                	xor    esi,esi
1008e828:	c7 45 bc 48 5b 55 10 	mov    DWORD PTR [ebp-0x44],0x10555b48
1008e82f:	ba 4c 55 55 10       	mov    edx,0x1055554c
1008e834:	89 75 c8             	mov    DWORD PTR [ebp-0x38],esi
1008e837:	03 c8                	add    ecx,eax
1008e839:	89 55 c0             	mov    DWORD PTR [ebp-0x40],edx
1008e83c:	89 4d c4             	mov    DWORD PTR [ebp-0x3c],ecx
1008e83f:	90                   	nop
1008e840:	8b 47 5c             	mov    eax,DWORD PTR [edi+0x5c]
1008e843:	33 db                	xor    ebx,ebx
1008e845:	85 c0                	test   eax,eax
1008e847:	7e 70                	jle    0x1008e8b9
1008e849:	33 f6                	xor    esi,esi
1008e84b:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
1008e850:	8d 47 60             	lea    eax,[edi+0x60]
1008e853:	03 c6                	add    eax,esi
1008e855:	50                   	push   eax
1008e856:	8d 41 e0             	lea    eax,[ecx-0x20]
1008e859:	50                   	push   eax
1008e85a:	e8 3d d1 07 00       	call   0x1010b99c
1008e85f:	83 c4 08             	add    esp,0x8
1008e862:	85 c0                	test   eax,eax
1008e864:	74 0e                	je     0x1008e874
1008e866:	8b 4d c4             	mov    ecx,DWORD PTR [ebp-0x3c]
1008e869:	43                   	inc    ebx
1008e86a:	83 c6 20             	add    esi,0x20
1008e86d:	3b 5f 5c             	cmp    ebx,DWORD PTR [edi+0x5c]
1008e870:	7c de                	jl     0x1008e850
1008e872:	eb 4d                	jmp    0x1008e8c1
1008e874:	8b 87 a8 40 00 00    	mov    eax,DWORD PTR [edi+0x40a8]
1008e87a:	8d 34 5b             	lea    esi,[ebx+ebx*2]
1008e87d:	03 45 c8             	add    eax,DWORD PTR [ebp-0x38]
1008e880:	50                   	push   eax
1008e881:	c1 e6 04             	shl    esi,0x4
1008e884:	8d 87 60 10 00 00    	lea    eax,[edi+0x1060]
1008e88a:	03 c6                	add    eax,esi
1008e88c:	50                   	push   eax
1008e88d:	e8 fe 28 00 00       	call   0x10091190
1008e892:	8b 87 ac 40 00 00    	mov    eax,DWORD PTR [edi+0x40ac]
1008e898:	03 45 c8             	add    eax,DWORD PTR [ebp-0x38]
1008e89b:	50                   	push   eax
1008e89c:	8d 87 60 28 00 00    	lea    eax,[edi+0x2860]
1008e8a2:	03 c6                	add    eax,esi
1008e8a4:	50                   	push   eax
1008e8a5:	e8 e6 28 00 00       	call   0x10091190
1008e8aa:	8b 47 5c             	mov    eax,DWORD PTR [edi+0x5c]
1008e8ad:	83 c4 10             	add    esp,0x10
1008e8b0:	8b 75 c8             	mov    esi,DWORD PTR [ebp-0x38]
1008e8b3:	8b 4d c4             	mov    ecx,DWORD PTR [ebp-0x3c]
1008e8b6:	8b 55 c0             	mov    edx,DWORD PTR [ebp-0x40]
1008e8b9:	3b d8                	cmp    ebx,eax
1008e8bb:	0f 8c ff 00 00 00    	jl     0x1008e9c0
1008e8c1:	8d 45 cc             	lea    eax,[ebp-0x34]
1008e8c4:	50                   	push   eax
1008e8c5:	ff 75 bc             	push   DWORD PTR [ebp-0x44]
1008e8c8:	e8 f3 28 00 00       	call   0x100911c0
1008e8cd:	8b 45 c0             	mov    eax,DWORD PTR [ebp-0x40]
1008e8d0:	83 c4 08             	add    esp,0x8
1008e8d3:	8b 5d c4             	mov    ebx,DWORD PTR [ebp-0x3c]
1008e8d6:	f3 0f 10 40 fc       	movss  xmm0,DWORD PTR [eax-0x4]
1008e8db:	f3 0f 11 45 d8       	movss  DWORD PTR [ebp-0x28],xmm0
1008e8e0:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1008e8e4:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
1008e8e9:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [eax+0x4]
1008e8ee:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
1008e8f3:	8b 13                	mov    edx,DWORD PTR [ebx]
1008e8f5:	83 fa ff             	cmp    edx,0xffffffff
1008e8f8:	0f 85 7c 00 00 00    	jne    0x1008e97a
1008e8fe:	ff 15 50 58 54 10    	call   DWORD PTR ds:0x10545850
1008e904:	8b 8f a8 40 00 00    	mov    ecx,DWORD PTR [edi+0x40a8]
1008e90a:	8b 75 c8             	mov    esi,DWORD PTR [ebp-0x38]
1008e90d:	03 ce                	add    ecx,esi
1008e90f:	85 c0                	test   eax,eax
1008e911:	8d 45 cc             	lea    eax,[ebp-0x34]
1008e914:	51                   	push   ecx
1008e915:	50                   	push   eax
1008e916:	74 27                	je     0x1008e93f
1008e918:	ff b7 a0 40 00 00    	push   DWORD PTR [edi+0x40a0]
1008e91e:	e8 ed 25 00 00       	call   0x10090f10
1008e923:	8b 87 ac 40 00 00    	mov    eax,DWORD PTR [edi+0x40ac]
1008e929:	03 c6                	add    eax,esi
1008e92b:	50                   	push   eax
1008e92c:	8b 87 a8 40 00 00    	mov    eax,DWORD PTR [edi+0x40a8]
1008e932:	03 c6                	add    eax,esi
1008e934:	50                   	push   eax
1008e935:	e8 56 28 00 00       	call   0x10091190
1008e93a:	83 c4 14             	add    esp,0x14
1008e93d:	eb 26                	jmp    0x1008e965
1008e93f:	ff b7 a4 40 00 00    	push   DWORD PTR [edi+0x40a4]
1008e945:	e8 c6 25 00 00       	call   0x10090f10
1008e94a:	8b 87 ac 40 00 00    	mov    eax,DWORD PTR [edi+0x40ac]
1008e950:	03 c6                	add    eax,esi
1008e952:	50                   	push   eax
1008e953:	8d 45 cc             	lea    eax,[ebp-0x34]
1008e956:	50                   	push   eax
1008e957:	ff b7 a0 40 00 00    	push   DWORD PTR [edi+0x40a0]
1008e95d:	e8 ae 25 00 00       	call   0x10090f10
1008e962:	83 c4 18             	add    esp,0x18
1008e965:	8b 87 a8 40 00 00    	mov    eax,DWORD PTR [edi+0x40a8]
1008e96b:	8b cf                	mov    ecx,edi
1008e96d:	8b 17                	mov    edx,DWORD PTR [edi]
1008e96f:	03 c6                	add    eax,esi
1008e971:	50                   	push   eax
1008e972:	ff 77 30             	push   DWORD PTR [edi+0x30]
1008e975:	ff 52 30             	call   DWORD PTR [edx+0x30]
1008e978:	eb 40                	jmp    0x1008e9ba
1008e97a:	8b 8f a8 40 00 00    	mov    ecx,DWORD PTR [edi+0x40a8]
1008e980:	8b 75 c8             	mov    esi,DWORD PTR [ebp-0x38]
1008e983:	8d 04 0e             	lea    eax,[esi+ecx*1]
1008e986:	50                   	push   eax
1008e987:	8d 45 cc             	lea    eax,[ebp-0x34]
1008e98a:	50                   	push   eax
1008e98b:	8d 04 52             	lea    eax,[edx+edx*2]
1008e98e:	c1 e0 04             	shl    eax,0x4
1008e991:	03 c1                	add    eax,ecx
1008e993:	50                   	push   eax
1008e994:	e8 77 25 00 00       	call   0x10090f10
1008e999:	8b 8f ac 40 00 00    	mov    ecx,DWORD PTR [edi+0x40ac]
1008e99f:	8d 04 0e             	lea    eax,[esi+ecx*1]
1008e9a2:	50                   	push   eax
1008e9a3:	8d 45 cc             	lea    eax,[ebp-0x34]
1008e9a6:	50                   	push   eax
1008e9a7:	8b 03                	mov    eax,DWORD PTR [ebx]
1008e9a9:	8d 04 40             	lea    eax,[eax+eax*2]
1008e9ac:	c1 e0 04             	shl    eax,0x4
1008e9af:	03 c1                	add    eax,ecx
1008e9b1:	50                   	push   eax
1008e9b2:	e8 59 25 00 00       	call   0x10090f10
1008e9b7:	83 c4 18             	add    esp,0x18
1008e9ba:	8b 55 c0             	mov    edx,DWORD PTR [ebp-0x40]
1008e9bd:	8b 4d c4             	mov    ecx,DWORD PTR [ebp-0x3c]
1008e9c0:	8b 5d b8             	mov    ebx,DWORD PTR [ebp-0x48]
1008e9c3:	83 c2 0c             	add    edx,0xc
1008e9c6:	8b 47 44             	mov    eax,DWORD PTR [edi+0x44]
1008e9c9:	43                   	inc    ebx
1008e9ca:	83 45 bc 10          	add    DWORD PTR [ebp-0x44],0x10
1008e9ce:	83 c6 30             	add    esi,0x30
1008e9d1:	83 c1 70             	add    ecx,0x70
1008e9d4:	89 5d b8             	mov    DWORD PTR [ebp-0x48],ebx
1008e9d7:	89 55 c0             	mov    DWORD PTR [ebp-0x40],edx
1008e9da:	89 75 c8             	mov    DWORD PTR [ebp-0x38],esi
1008e9dd:	89 4d c4             	mov    DWORD PTR [ebp-0x3c],ecx
1008e9e0:	3b 98 8c 00 00 00    	cmp    ebx,DWORD PTR [eax+0x8c]
1008e9e6:	0f 8c 54 fe ff ff    	jl     0x1008e840
1008e9ec:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1008e9ef:	5f                   	pop    edi
1008e9f0:	5e                   	pop    esi
1008e9f1:	33 cd                	xor    ecx,ebp
1008e9f3:	5b                   	pop    ebx
1008e9f4:	e8 c7 58 02 00       	call   0x100b42c0
1008e9f9:	8b e5                	mov    esp,ebp
1008e9fb:	5d                   	pop    ebp
1008e9fc:	c2 04 00             	ret    0x4
