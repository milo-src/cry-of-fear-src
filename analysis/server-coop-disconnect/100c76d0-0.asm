
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c76d0 <.text+0xc66d0>:
100c76d0:	55                   	push   ebp
100c76d1:	8b ec                	mov    ebp,esp
100c76d3:	51                   	push   ecx
100c76d4:	57                   	push   edi
100c76d5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100c76d8:	85 ff                	test   edi,edi
100c76da:	0f 84 e0 02 00 00    	je     0x100c79c0
100c76e0:	8b 7f 7c             	mov    edi,DWORD PTR [edi+0x7c]
100c76e3:	89 7d fc             	mov    DWORD PTR [ebp-0x4],edi
100c76e6:	85 ff                	test   edi,edi
100c76e8:	0f 84 d2 02 00 00    	je     0x100c79c0
100c76ee:	53                   	push   ebx
100c76ef:	8d 9f a0 26 00 00    	lea    ebx,[edi+0x26a0]
100c76f5:	56                   	push   esi
100c76f6:	8b cb                	mov    ecx,ebx
100c76f8:	e8 83 00 f5 ff       	call   0x10017780
100c76fd:	85 c0                	test   eax,eax
100c76ff:	74 40                	je     0x100c7741
100c7701:	8b cb                	mov    ecx,ebx
100c7703:	e8 98 00 f5 ff       	call   0x100177a0
100c7708:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100c770b:	50                   	push   eax
100c770c:	e8 cf ae f4 ff       	call   0x100125e0
100c7711:	8b f0                	mov    esi,eax
100c7713:	83 c4 04             	add    esp,0x4
100c7716:	85 f6                	test   esi,esi
100c7718:	74 27                	je     0x100c7741
100c771a:	6a 00                	push   0x0
100c771c:	8d 8e a0 26 00 00    	lea    ecx,[esi+0x26a0]
100c7722:	e8 19 00 f5 ff       	call   0x10017740
100c7727:	6a 00                	push   0x0
100c7729:	8d 8e 98 26 00 00    	lea    ecx,[esi+0x2698]
100c772f:	e8 0c 00 f5 ff       	call   0x10017740
100c7734:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100c7739:	8b 00                	mov    eax,DWORD PTR [eax]
100c773b:	89 86 ac 26 00 00    	mov    DWORD PTR [esi+0x26ac],eax
100c7741:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100c7746:	be 01 00 00 00       	mov    esi,0x1
100c774b:	32 db                	xor    bl,bl
100c774d:	39 b0 90 00 00 00    	cmp    DWORD PTR [eax+0x90],esi
100c7753:	7c 4b                	jl     0x100c77a0
100c7755:	8b fe                	mov    edi,esi
100c7757:	56                   	push   esi
100c7758:	e8 23 1f 05 00       	call   0x10119680
100c775d:	8b d0                	mov    edx,eax
100c775f:	83 c4 04             	add    esp,0x4
100c7762:	85 d2                	test   edx,edx
100c7764:	74 29                	je     0x100c778f
100c7766:	8b 4a 04             	mov    ecx,DWORD PTR [edx+0x4]
100c7769:	0f 57 c9             	xorps  xmm1,xmm1
100c776c:	f3 0f 10 81 64 02 00 	movss  xmm0,DWORD PTR [ecx+0x264]
100c7773:	00 
100c7774:	0f 2e c1             	ucomiss xmm0,xmm1
100c7777:	9f                   	lahf
100c7778:	f6 c4 44             	test   ah,0x44
100c777b:	7a 12                	jp     0x100c778f
100c777d:	8b 02                	mov    eax,DWORD PTR [edx]
100c777f:	8b ca                	mov    ecx,edx
100c7781:	ff 90 bc 00 00 00    	call   DWORD PTR [eax+0xbc]
100c7787:	85 c0                	test   eax,eax
100c7789:	0f b6 db             	movzx  ebx,bl
100c778c:	0f 45 df             	cmovne ebx,edi
100c778f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100c7794:	46                   	inc    esi
100c7795:	3b b0 90 00 00 00    	cmp    esi,DWORD PTR [eax+0x90]
100c779b:	7e ba                	jle    0x100c7757
100c779d:	8b 7d fc             	mov    edi,DWORD PTR [ebp-0x4]
100c77a0:	c6 45 0b 00          	mov    BYTE PTR [ebp+0xb],0x0
100c77a4:	84 db                	test   bl,bl
100c77a6:	0f 85 2f 01 00 00    	jne    0x100c78db
100c77ac:	68 14 a4 1c 10       	push   0x101ca414
100c77b1:	6a 00                	push   0x0
100c77b3:	e8 a8 0c 05 00       	call   0x10118460
100c77b8:	8b f0                	mov    esi,eax
100c77ba:	83 c4 08             	add    esp,0x8
100c77bd:	85 f6                	test   esi,esi
100c77bf:	74 18                	je     0x100c77d9
100c77c1:	c6 45 0b 01          	mov    BYTE PTR [ebp+0xb],0x1
100c77c5:	68 14 a4 1c 10       	push   0x101ca414
100c77ca:	56                   	push   esi
100c77cb:	e8 90 0c 05 00       	call   0x10118460
100c77d0:	8b f0                	mov    esi,eax
100c77d2:	83 c4 08             	add    esp,0x8
100c77d5:	85 f6                	test   esi,esi
100c77d7:	75 ec                	jne    0x100c77c5
100c77d9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100c77de:	bb 01 00 00 00       	mov    ebx,0x1
100c77e3:	39 98 90 00 00 00    	cmp    DWORD PTR [eax+0x90],ebx
100c77e9:	0f 8c ec 00 00 00    	jl     0x100c78db
100c77ef:	90                   	nop
100c77f0:	53                   	push   ebx
100c77f1:	e8 8a 1e 05 00       	call   0x10119680
100c77f6:	8b f8                	mov    edi,eax
100c77f8:	83 c4 04             	add    esp,0x4
100c77fb:	85 ff                	test   edi,edi
100c77fd:	0f 84 c3 00 00 00    	je     0x100c78c6
100c7803:	80 7d 0b 00          	cmp    BYTE PTR [ebp+0xb],0x0
100c7807:	74 6d                	je     0x100c7876
100c7809:	51                   	push   ecx
100c780a:	8b cf                	mov    ecx,edi
100c780c:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100c7813:	e8 e8 2d 02 00       	call   0x100ea600
100c7818:	85 f6                	test   esi,esi
100c781a:	74 5a                	je     0x100c7876
100c781c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100c781f:	83 b8 50 02 00 00 00 	cmp    DWORD PTR [eax+0x250],0x0
100c7826:	75 4e                	jne    0x100c7876
100c7828:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
100c782e:	85 c9                	test   ecx,ecx
100c7830:	0f 84 90 00 00 00    	je     0x100c78c6
100c7836:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100c783b:	51                   	push   ecx
100c783c:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100c7843:	6a 03                	push   0x3
100c7845:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100c784b:	56                   	push   esi
100c784c:	03 c1                	add    eax,ecx
100c784e:	56                   	push   esi
100c784f:	50                   	push   eax
100c7850:	e8 9b a7 03 00       	call   0x10101ff0
100c7855:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100c7858:	c7 80 50 02 00 00 01 	mov    DWORD PTR [eax+0x250],0x1
100c785f:	00 00 00 
100c7862:	ff 76 04             	push   DWORD PTR [esi+0x4]
100c7865:	e8 96 8b fc ff       	call   0x10090400
100c786a:	83 c4 18             	add    esp,0x18
100c786d:	c6 80 dd 00 00 00 00 	mov    BYTE PTR [eax+0xdd],0x0
100c7874:	eb 50                	jmp    0x100c78c6
100c7876:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100c787b:	6a 00                	push   0x0
100c787d:	6a 04                	push   0x4
100c787f:	68 28 a4 1c 10       	push   0x101ca428
100c7884:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100c7888:	f3 0f 58 05 24 97 1a 	addss  xmm0,DWORD PTR ds:0x101a9724
100c788f:	10 
100c7890:	c6 87 28 1f 00 00 00 	mov    BYTE PTR [edi+0x1f28],0x0
100c7897:	c6 87 e8 04 00 00 01 	mov    BYTE PTR [edi+0x4e8],0x1
100c789e:	57                   	push   edi
100c789f:	f3 0f 11 87 24 1f 00 	movss  DWORD PTR [edi+0x1f24],xmm0
100c78a6:	00 
100c78a7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100c78ac:	8b 00                	mov    eax,DWORD PTR [eax]
100c78ae:	89 87 ec 04 00 00    	mov    DWORD PTR [edi+0x4ec],eax
100c78b4:	c7 87 f0 04 00 00 05 	mov    DWORD PTR [edi+0x4f0],0x5
100c78bb:	00 00 00 
100c78be:	e8 4d 1f 05 00       	call   0x10119810
100c78c3:	83 c4 10             	add    esp,0x10
100c78c6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100c78cb:	43                   	inc    ebx
100c78cc:	3b 98 90 00 00 00    	cmp    ebx,DWORD PTR [eax+0x90]
100c78d2:	0f 8e 18 ff ff ff    	jle    0x100c77f0
100c78d8:	8b 7d fc             	mov    edi,DWORD PTR [ebp-0x4]
100c78db:	6a 00                	push   0x0
100c78dd:	8d 8f a0 26 00 00    	lea    ecx,[edi+0x26a0]
100c78e3:	e8 58 fe f4 ff       	call   0x10017740
100c78e8:	6a 00                	push   0x0
100c78ea:	8d 8f 98 26 00 00    	lea    ecx,[edi+0x2698]
100c78f0:	e8 4b fe f4 ff       	call   0x10017740
100c78f5:	51                   	push   ecx
100c78f6:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100c78fd:	6a 03                	push   0x3
100c78ff:	57                   	push   edi
100c7900:	57                   	push   edi
100c7901:	68 24 63 1d 10       	push   0x101d6324
100c7906:	e8 e5 a6 03 00       	call   0x10101ff0
100c790b:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
100c790e:	83 c4 14             	add    esp,0x14
100c7911:	83 3d e8 2e 22 10 00 	cmp    DWORD PTR ds:0x10222ee8,0x0
100c7918:	8b b6 0c 02 00 00    	mov    esi,DWORD PTR [esi+0x20c]
100c791e:	74 4b                	je     0x100c796b
100c7920:	68 cc 84 1a 10       	push   0x101a84cc
100c7925:	56                   	push   esi
100c7926:	ff 15 f0 30 22 10    	call   DWORD PTR ds:0x102230f0
100c792c:	83 c4 04             	add    esp,0x4
100c792f:	50                   	push   eax
100c7930:	ff 15 f4 30 22 10    	call   DWORD PTR ds:0x102230f4
100c7936:	56                   	push   esi
100c7937:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100c793a:	ff 15 84 31 22 10    	call   DWORD PTR ds:0x10223184
100c7940:	56                   	push   esi
100c7941:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100c7944:	ff 15 0c 31 22 10    	call   DWORD PTR ds:0x1022310c
100c794a:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100c794d:	83 c4 10             	add    esp,0x10
100c7950:	8b d8                	mov    ebx,eax
100c7952:	be 38 63 1d 10       	mov    esi,0x101d6338
100c7957:	8b 91 d4 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d4]
100c795d:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
100c7963:	03 91 98 00 00 00    	add    edx,DWORD PTR [ecx+0x98]
100c7969:	eb 39                	jmp    0x100c79a4
100c796b:	56                   	push   esi
100c796c:	ff 15 0c 31 22 10    	call   DWORD PTR ds:0x1022310c
100c7972:	56                   	push   esi
100c7973:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100c7976:	ff 15 84 31 22 10    	call   DWORD PTR ds:0x10223184
100c797c:	56                   	push   esi
100c797d:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100c7980:	ff 15 0c 31 22 10    	call   DWORD PTR ds:0x1022310c
100c7986:	8b d8                	mov    ebx,eax
100c7988:	83 c4 0c             	add    esp,0xc
100c798b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100c798e:	be 58 63 1d 10       	mov    esi,0x101d6358
100c7993:	8b 90 d4 01 00 00    	mov    edx,DWORD PTR [eax+0x1d4]
100c7999:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100c799e:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
100c79a4:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100c79a7:	ff 75 fc             	push   DWORD PTR [ebp-0x4]
100c79aa:	53                   	push   ebx
100c79ab:	52                   	push   edx
100c79ac:	56                   	push   esi
100c79ad:	e8 4e 18 05 00       	call   0x10119200
100c79b2:	83 c4 14             	add    esp,0x14
100c79b5:	8b cf                	mov    ecx,edi
100c79b7:	6a 01                	push   0x1
100c79b9:	e8 e2 91 02 00       	call   0x100f0ba0
100c79be:	5e                   	pop    esi
100c79bf:	5b                   	pop    ebx
100c79c0:	5f                   	pop    edi
100c79c1:	8b e5                	mov    esp,ebp
100c79c3:	5d                   	pop    ebp
100c79c4:	c2 04 00             	ret    0x4
