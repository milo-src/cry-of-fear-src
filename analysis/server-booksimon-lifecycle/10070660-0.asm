
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10070660 <.text+0x6f660>:
10070660:	55                   	push   ebp
10070661:	8b ec                	mov    ebp,esp
10070663:	83 ec 1c             	sub    esp,0x1c
10070666:	53                   	push   ebx
10070667:	56                   	push   esi
10070668:	8b f1                	mov    esi,ecx
1007066a:	57                   	push   edi
1007066b:	8b 06                	mov    eax,DWORD PTR [esi]
1007066d:	ff 50 30             	call   DWORD PTR [eax+0x30]
10070670:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10070673:	8b 91 b8 00 00 00    	mov    edx,DWORD PTR [ecx+0xb8]
10070679:	85 d2                	test   edx,edx
1007067b:	74 10                	je     0x1007068d
1007067d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10070682:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10070688:	03 c2                	add    eax,edx
1007068a:	50                   	push   eax
1007068b:	eb 05                	jmp    0x10070692
1007068d:	68 68 af 1a 10       	push   0x101aaf68
10070692:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
10070698:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1007069e:	83 c4 08             	add    esp,0x8
100706a1:	68 80 af 1a 10       	push   0x101aaf80
100706a6:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
100706ac:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
100706af:	f3 0f 2c 45 fc       	cvttss2si eax,DWORD PTR [ebp-0x4]
100706b4:	c7 45 f8 00 00 90 42 	mov    DWORD PTR [ebp-0x8],0x42900000
100706bb:	c7 45 ec 00 00 00 00 	mov    DWORD PTR [ebp-0x14],0x0
100706c2:	66 0f 6e c0          	movd   xmm0,eax
100706c6:	f7 d8                	neg    eax
100706c8:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100706cb:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
100706d0:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
100706d5:	66 0f 6e c0          	movd   xmm0,eax
100706d9:	8d 45 f0             	lea    eax,[ebp-0x10]
100706dc:	50                   	push   eax
100706dd:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100706e0:	8d 45 e4             	lea    eax,[ebp-0x1c]
100706e3:	50                   	push   eax
100706e4:	ff 76 04             	push   DWORD PTR [esi+0x4]
100706e7:	f3 0f 11 45 e4       	movss  DWORD PTR [ebp-0x1c],xmm0
100706ec:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
100706f1:	e8 3a 99 0a 00       	call   0x1011a030
100706f6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100706f9:	83 c4 10             	add    esp,0x10
100706fc:	0f 57 c9             	xorps  xmm1,xmm1
100706ff:	c7 80 0c 01 00 00 03 	mov    DWORD PTR [eax+0x10c],0x3
10070706:	00 00 00 
10070709:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007070c:	c7 80 08 01 00 00 04 	mov    DWORD PTR [eax+0x108],0x4
10070713:	00 00 00 
10070716:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10070719:	c7 86 1c 03 00 00 f7 	mov    DWORD PTR [esi+0x31c],0xf7
10070720:	00 00 00 
10070723:	f3 0f 10 81 64 01 00 	movss  xmm0,DWORD PTR [ecx+0x164]
1007072a:	00 
1007072b:	0f 2e c1             	ucomiss xmm0,xmm1
1007072e:	9f                   	lahf
1007072f:	f6 c4 44             	test   ah,0x44
10070732:	7a 0d                	jp     0x10070741
10070734:	c7 81 64 01 00 00 00 	mov    DWORD PTR [ecx+0x164],0x42c80000
1007073b:	00 c8 42 
1007073e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10070741:	0f 57 c0             	xorps  xmm0,xmm0
10070744:	c7 45 ec 00 00 e0 41 	mov    DWORD PTR [ebp-0x14],0x41e00000
1007074b:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
1007074e:	0f 14 c1             	unpcklps xmm0,xmm1
10070751:	66 0f d6 81 78 01 00 	movq   QWORD PTR [ecx+0x178],xmm0
10070758:	00 
10070759:	89 81 80 01 00 00    	mov    DWORD PTR [ecx+0x180],eax
1007075f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10070762:	c7 86 08 02 00 00 00 	mov    DWORD PTR [esi+0x208],0x3f000000
10070769:	00 00 3f 
1007076c:	c7 86 24 02 00 00 00 	mov    DWORD PTR [esi+0x224],0x0
10070773:	00 00 00 
10070776:	c7 86 04 03 00 00 40 	mov    DWORD PTR [esi+0x304],0x340
1007077d:	03 00 00 
10070780:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
10070787:	00 
10070788:	0f 2e c1             	ucomiss xmm0,xmm1
1007078b:	9f                   	lahf
1007078c:	f6 c4 44             	test   ah,0x44
1007078f:	0f 8a 12 01 00 00    	jp     0x100708a7
10070795:	83 3d 14 2f 22 10 00 	cmp    DWORD PTR ds:0x10222f14,0x0
1007079c:	c6 05 24 2f 22 10 01 	mov    BYTE PTR ds:0x10222f24,0x1
100707a3:	c7 05 20 2f 22 10 01 	mov    DWORD PTR ds:0x10222f20,0x1
100707aa:	00 00 00 
100707ad:	74 32                	je     0x100707e1
100707af:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100707b5:	8b 01                	mov    eax,DWORD PTR [ecx]
100707b7:	ff 50 20             	call   DWORD PTR [eax+0x20]
100707ba:	85 c0                	test   eax,eax
100707bc:	74 23                	je     0x100707e1
100707be:	6a 00                	push   0x0
100707c0:	6a 00                	push   0x0
100707c2:	ff 35 d8 66 22 10    	push   DWORD PTR ds:0x102266d8
100707c8:	6a 02                	push   0x2
100707ca:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100707d0:	6a 01                	push   0x1
100707d2:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100707d8:	83 c4 14             	add    esp,0x14
100707db:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100707e1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100707e6:	bf 01 00 00 00       	mov    edi,0x1
100707eb:	39 b8 90 00 00 00    	cmp    DWORD PTR [eax+0x90],edi
100707f1:	0f 8c b0 00 00 00    	jl     0x100708a7
100707f7:	57                   	push   edi
100707f8:	e8 83 8e 0a 00       	call   0x10119680
100707fd:	8b d8                	mov    ebx,eax
100707ff:	83 c4 04             	add    esp,0x4
10070802:	85 db                	test   ebx,ebx
10070804:	0f 84 8b 00 00 00    	je     0x10070895
1007080a:	6a 00                	push   0x0
1007080c:	68 ff 00 00 00       	push   0xff
10070811:	83 ec 08             	sub    esp,0x8
10070814:	c7 45 e4 00 00 00 00 	mov    DWORD PTR [ebp-0x1c],0x0
1007081b:	8d 45 e4             	lea    eax,[ebp-0x1c]
1007081e:	c7 45 e8 00 00 00 00 	mov    DWORD PTR [ebp-0x18],0x0
10070825:	c7 45 ec 00 00 00 00 	mov    DWORD PTR [ebp-0x14],0x0
1007082c:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10070833:	00 
10070834:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1007083b:	50                   	push   eax
1007083c:	53                   	push   ebx
1007083d:	e8 be 93 0a 00       	call   0x10119c00
10070842:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10070845:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007084b:	6a 00                	push   0x0
1007084d:	ff 35 7c 66 22 10    	push   DWORD PTR ds:0x1022667c
10070853:	6a 01                	push   0x1
10070855:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1007085b:	6a 00                	push   0x0
1007085d:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10070863:	6a 00                	push   0x0
10070865:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1007086b:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10070871:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10070876:	83 c4 2c             	add    esp,0x2c
10070879:	b9 d0 96 1b 10       	mov    ecx,0x101b96d0
1007087e:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10070884:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007088b:	6a 01                	push   0x1
1007088d:	51                   	push   ecx
1007088e:	8b cb                	mov    ecx,ebx
10070890:	e8 2b 9d 07 00       	call   0x100ea5c0
10070895:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007089a:	47                   	inc    edi
1007089b:	3b b8 90 00 00 00    	cmp    edi,DWORD PTR [eax+0x90]
100708a1:	0f 8e 50 ff ff ff    	jle    0x100707f7
100708a7:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100708aa:	c7 86 6c 03 00 00 3c 	mov    DWORD PTR [esi+0x36c],0x3c
100708b1:	00 00 00 
100708b4:	8b 81 54 02 00 00    	mov    eax,DWORD PTR [ecx+0x254]
100708ba:	89 86 84 03 00 00    	mov    DWORD PTR [esi+0x384],eax
100708c0:	f3 0f 10 81 68 01 00 	movss  xmm0,DWORD PTR [ecx+0x168]
100708c7:	00 
100708c8:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
100708cf:	9f                   	lahf
100708d0:	f6 c4 44             	test   ah,0x44
100708d3:	7b 34                	jnp    0x10070909
100708d5:	83 b9 4c 02 00 00 00 	cmp    DWORD PTR [ecx+0x24c],0x0
100708dc:	75 0a                	jne    0x100708e8
100708de:	c7 81 4c 02 00 00 32 	mov    DWORD PTR [ecx+0x24c],0x32
100708e5:	00 00 00 
100708e8:	6a 00                	push   0x0
100708ea:	6a 02                	push   0x2
100708ec:	8b ce                	mov    ecx,esi
100708ee:	e8 4d e2 f9 ff       	call   0x1000eb40
100708f3:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
100708f9:	83 f8 03             	cmp    eax,0x3
100708fc:	0f 87 b8 00 00 00    	ja     0x100709ba
10070902:	ff 24 85 0c 0c 07 10 	jmp    DWORD PTR [eax*4+0x10070c0c]
10070909:	6a 00                	push   0x0
1007090b:	6a 02                	push   0x2
1007090d:	8b ce                	mov    ecx,esi
1007090f:	c7 86 84 03 00 00 00 	mov    DWORD PTR [esi+0x384],0x0
10070916:	00 00 00 
10070919:	e8 22 e2 f9 ff       	call   0x1000eb40
1007091e:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
10070924:	83 f8 03             	cmp    eax,0x3
10070927:	0f 87 8d 00 00 00    	ja     0x100709ba
1007092d:	ff 24 85 1c 0c 07 10 	jmp    DWORD PTR [eax*4+0x10070c1c]
10070934:	6a 01                	push   0x1
10070936:	6a 00                	push   0x0
10070938:	8b ce                	mov    ecx,esi
1007093a:	e8 01 e2 f9 ff       	call   0x1000eb40
1007093f:	6a 00                	push   0x0
10070941:	6a 01                	push   0x1
10070943:	8b ce                	mov    ecx,esi
10070945:	e8 f6 e1 f9 ff       	call   0x1000eb40
1007094a:	c7 86 7c 03 00 00 05 	mov    DWORD PTR [esi+0x37c],0x5
10070951:	00 00 00 
10070954:	eb 64                	jmp    0x100709ba
10070956:	6a 02                	push   0x2
10070958:	6a 00                	push   0x0
1007095a:	8b ce                	mov    ecx,esi
1007095c:	e8 df e1 f9 ff       	call   0x1000eb40
10070961:	6a 01                	push   0x1
10070963:	6a 01                	push   0x1
10070965:	8b ce                	mov    ecx,esi
10070967:	e8 d4 e1 f9 ff       	call   0x1000eb40
1007096c:	c7 86 7c 03 00 00 1e 	mov    DWORD PTR [esi+0x37c],0x1e
10070973:	00 00 00 
10070976:	eb 42                	jmp    0x100709ba
10070978:	6a 03                	push   0x3
1007097a:	6a 00                	push   0x0
1007097c:	8b ce                	mov    ecx,esi
1007097e:	e8 bd e1 f9 ff       	call   0x1000eb40
10070983:	6a 00                	push   0x0
10070985:	6a 01                	push   0x1
10070987:	8b ce                	mov    ecx,esi
10070989:	e8 b2 e1 f9 ff       	call   0x1000eb40
1007098e:	c7 86 7c 03 00 00 0f 	mov    DWORD PTR [esi+0x37c],0xf
10070995:	00 00 00 
10070998:	eb 20                	jmp    0x100709ba
1007099a:	6a 04                	push   0x4
1007099c:	6a 00                	push   0x0
1007099e:	8b ce                	mov    ecx,esi
100709a0:	e8 9b e1 f9 ff       	call   0x1000eb40
100709a5:	6a 00                	push   0x0
100709a7:	6a 01                	push   0x1
100709a9:	8b ce                	mov    ecx,esi
100709ab:	e8 90 e1 f9 ff       	call   0x1000eb40
100709b0:	c7 86 7c 03 00 00 ff 	mov    DWORD PTR [esi+0x37c],0xffffffff
100709b7:	ff ff ff 
100709ba:	8b 06                	mov    eax,DWORD PTR [esi]
100709bc:	8b ce                	mov    ecx,esi
100709be:	c7 86 88 03 00 00 00 	mov    DWORD PTR [esi+0x388],0x0
100709c5:	00 00 00 
100709c8:	ff 90 3c 01 00 00    	call   DWORD PTR [eax+0x13c]
100709ce:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100709d1:	0f 57 c9             	xorps  xmm1,xmm1
100709d4:	f3 0f 10 81 68 01 00 	movss  xmm0,DWORD PTR [ecx+0x168]
100709db:	00 
100709dc:	0f 2e c1             	ucomiss xmm0,xmm1
100709df:	9f                   	lahf
100709e0:	f6 c4 44             	test   ah,0x44
100709e3:	7a 11                	jp     0x100709f6
100709e5:	c7 86 6c 03 00 00 2c 	mov    DWORD PTR [esi+0x36c],0x12c
100709ec:	01 00 00 
100709ef:	b8 2c 01 00 00       	mov    eax,0x12c
100709f4:	eb 06                	jmp    0x100709fc
100709f6:	8b 86 6c 03 00 00    	mov    eax,DWORD PTR [esi+0x36c]
100709fc:	66 0f 6e c0          	movd   xmm0,eax
10070a00:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10070a03:	f3 0f 11 81 64 01 00 	movss  DWORD PTR [ecx+0x164],xmm0
10070a0a:	00 
10070a0b:	66 0f 6e 86 6c 03 00 	movd   xmm0,DWORD PTR [esi+0x36c]
10070a12:	00 
10070a13:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10070a16:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10070a19:	f3 0f 11 80 b4 01 00 	movss  DWORD PTR [eax+0x1b4],xmm0
10070a20:	00 
10070a21:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10070a24:	f3 0f 10 81 68 01 00 	movss  xmm0,DWORD PTR [ecx+0x168]
10070a2b:	00 
10070a2c:	0f 2e c1             	ucomiss xmm0,xmm1
10070a2f:	9f                   	lahf
10070a30:	f6 c4 44             	test   ah,0x44
10070a33:	7b 13                	jnp    0x10070a48
10070a35:	83 be 80 03 00 00 00 	cmp    DWORD PTR [esi+0x380],0x0
10070a3c:	75 0a                	jne    0x10070a48
10070a3e:	81 89 18 01 00 00 80 	or     DWORD PTR [ecx+0x118],0x80
10070a45:	00 00 00 
10070a48:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
10070a4e:	32 db                	xor    bl,bl
10070a50:	85 c9                	test   ecx,ecx
10070a52:	0f 84 ab 01 00 00    	je     0x10070c03
10070a58:	8b 01                	mov    eax,DWORD PTR [ecx]
10070a5a:	ff 50 20             	call   DWORD PTR [eax+0x20]
10070a5d:	85 c0                	test   eax,eax
10070a5f:	74 40                	je     0x10070aa1
10070a61:	6a 01                	push   0x1
10070a63:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
10070a69:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
10070a6f:	ba 01 00 00 00       	mov    edx,0x1
10070a74:	83 c4 04             	add    esp,0x4
10070a77:	8b b9 94 00 00 00    	mov    edi,DWORD PTR [ecx+0x94]
10070a7d:	3b fa                	cmp    edi,edx
10070a7f:	7e 20                	jle    0x10070aa1
10070a81:	83 38 00             	cmp    DWORD PTR [eax],0x0
10070a84:	75 0d                	jne    0x10070a93
10070a86:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
10070a89:	85 c9                	test   ecx,ecx
10070a8b:	74 06                	je     0x10070a93
10070a8d:	80 79 0a 00          	cmp    BYTE PTR [ecx+0xa],0x0
10070a91:	75 0c                	jne    0x10070a9f
10070a93:	42                   	inc    edx
10070a94:	05 2c 03 00 00       	add    eax,0x32c
10070a99:	3b d7                	cmp    edx,edi
10070a9b:	7c e4                	jl     0x10070a81
10070a9d:	eb 02                	jmp    0x10070aa1
10070a9f:	b3 01                	mov    bl,0x1
10070aa1:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
10070aa7:	85 c9                	test   ecx,ecx
10070aa9:	0f 84 54 01 00 00    	je     0x10070c03
10070aaf:	8b 01                	mov    eax,DWORD PTR [ecx]
10070ab1:	ff 50 20             	call   DWORD PTR [eax+0x20]
10070ab4:	85 c0                	test   eax,eax
10070ab6:	0f 84 47 01 00 00    	je     0x10070c03
10070abc:	84 db                	test   bl,bl
10070abe:	0f 85 3f 01 00 00    	jne    0x10070c03
10070ac4:	c6 46 0a 01          	mov    BYTE PTR [esi+0xa],0x1
10070ac8:	bb 01 00 00 00       	mov    ebx,0x1
10070acd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10070ad2:	39 98 90 00 00 00    	cmp    DWORD PTR [eax+0x90],ebx
10070ad8:	0f 8c 25 01 00 00    	jl     0x10070c03
10070ade:	66 90                	xchg   ax,ax
10070ae0:	53                   	push   ebx
10070ae1:	e8 9a 8b 0a 00       	call   0x10119680
10070ae6:	8b f8                	mov    edi,eax
10070ae8:	83 c4 04             	add    esp,0x4
10070aeb:	85 ff                	test   edi,edi
10070aed:	0f 84 fe 00 00 00    	je     0x10070bf1
10070af3:	8b 17                	mov    edx,DWORD PTR [edi]
10070af5:	8b cf                	mov    ecx,edi
10070af7:	ff 92 d0 00 00 00    	call   DWORD PTR [edx+0xd0]
10070afd:	85 c0                	test   eax,eax
10070aff:	0f 84 ec 00 00 00    	je     0x10070bf1
10070b05:	ff 77 04             	push   DWORD PTR [edi+0x4]
10070b08:	e8 d3 1a fa ff       	call   0x100125e0
10070b0d:	8b f8                	mov    edi,eax
10070b0f:	83 c4 04             	add    esp,0x4
10070b12:	85 ff                	test   edi,edi
10070b14:	0f 84 d7 00 00 00    	je     0x10070bf1
10070b1a:	c6 87 f4 05 00 00 01 	mov    BYTE PTR [edi+0x5f4],0x1
10070b21:	ba dc 96 1b 10       	mov    edx,0x101b96dc
10070b26:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
10070b2c:	2b 91 98 00 00 00    	sub    edx,DWORD PTR [ecx+0x98]
10070b32:	b9 04 97 1b 10       	mov    ecx,0x101b9704
10070b37:	89 97 f8 05 00 00    	mov    DWORD PTR [edi+0x5f8],edx
10070b3d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10070b42:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10070b48:	89 8f fc 05 00 00    	mov    DWORD PTR [edi+0x5fc],ecx
10070b4e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10070b51:	f3 0f 2c 80 b4 01 00 	cvttss2si eax,DWORD PTR [eax+0x1b4]
10070b58:	00 
10070b59:	89 87 00 06 00 00    	mov    DWORD PTR [edi+0x600],eax
10070b5f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10070b62:	f3 0f 2c 80 64 01 00 	cvttss2si eax,DWORD PTR [eax+0x164]
10070b69:	00 
10070b6a:	89 87 04 06 00 00    	mov    DWORD PTR [edi+0x604],eax
10070b70:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10070b73:	8b 80 d0 01 00 00    	mov    eax,DWORD PTR [eax+0x1d0]
10070b79:	89 87 08 06 00 00    	mov    DWORD PTR [edi+0x608],eax
10070b7f:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10070b82:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10070b88:	6a 00                	push   0x0
10070b8a:	ff 35 20 66 22 10    	push   DWORD PTR ds:0x10226620
10070b90:	6a 01                	push   0x1
10070b92:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10070b98:	6a 01                	push   0x1
10070b9a:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10070ba0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10070ba5:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10070bab:	03 87 f8 05 00 00    	add    eax,DWORD PTR [edi+0x5f8]
10070bb1:	50                   	push   eax
10070bb2:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10070bb8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10070bbd:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10070bc3:	03 87 fc 05 00 00    	add    eax,DWORD PTR [edi+0x5fc]
10070bc9:	50                   	push   eax
10070bca:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10070bd0:	ff b7 04 06 00 00    	push   DWORD PTR [edi+0x604]
10070bd6:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10070bdc:	ff b7 00 06 00 00    	push   DWORD PTR [edi+0x600]
10070be2:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10070be8:	83 c4 24             	add    esp,0x24
10070beb:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10070bf1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10070bf6:	43                   	inc    ebx
10070bf7:	3b 98 90 00 00 00    	cmp    ebx,DWORD PTR [eax+0x90]
10070bfd:	0f 8e dd fe ff ff    	jle    0x10070ae0
10070c03:	5f                   	pop    edi
10070c04:	5e                   	pop    esi
10070c05:	5b                   	pop    ebx
10070c06:	8b e5                	mov    esp,ebp
10070c08:	5d                   	pop    ebp
10070c09:	c3                   	ret
