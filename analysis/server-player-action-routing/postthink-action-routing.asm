
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ec74d <.text+0xeb74d>:
100ec74d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ec750:	83 b8 c4 01 00 00 02 	cmp    DWORD PTR [eax+0x1c4],0x2
100ec757:	0f 8e 28 02 00 00    	jle    0x100ec985
100ec75d:	68 e4 9a 1a 10       	push   0x101a9ae4
100ec762:	8b cf                	mov    ecx,edi
100ec764:	e8 17 5c ff ff       	call   0x100e2380
100ec769:	85 c0                	test   eax,eax
100ec76b:	75 0e                	jne    0x100ec77b
100ec76d:	50                   	push   eax
100ec76e:	50                   	push   eax
100ec76f:	68 e4 9a 1a 10       	push   0x101a9ae4
100ec774:	8b cf                	mov    ecx,edi
100ec776:	e8 05 43 ff ff       	call   0x100e0a80
100ec77b:	8b b7 2c 25 00 00    	mov    esi,DWORD PTR [edi+0x252c]
100ec781:	85 f6                	test   esi,esi
100ec783:	74 5a                	je     0x100ec7df
100ec785:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ec788:	ba e4 9a 1a 10       	mov    edx,0x101a9ae4
100ec78d:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
100ec793:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100ec799:	f7 d9                	neg    ecx
100ec79b:	1b c9                	sbb    ecx,ecx
100ec79d:	23 c8                	and    ecx,eax
100ec79f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ec7a4:	8b 09                	mov    ecx,DWORD PTR [ecx]
100ec7a6:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100ec7ac:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
100ec7b0:	8a 01                	mov    al,BYTE PTR [ecx]
100ec7b2:	3a 02                	cmp    al,BYTE PTR [edx]
100ec7b4:	75 1a                	jne    0x100ec7d0
100ec7b6:	84 c0                	test   al,al
100ec7b8:	74 12                	je     0x100ec7cc
100ec7ba:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100ec7bd:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100ec7c0:	75 0e                	jne    0x100ec7d0
100ec7c2:	83 c1 02             	add    ecx,0x2
100ec7c5:	83 c2 02             	add    edx,0x2
100ec7c8:	84 c0                	test   al,al
100ec7ca:	75 e4                	jne    0x100ec7b0
100ec7cc:	33 c0                	xor    eax,eax
100ec7ce:	eb 05                	jmp    0x100ec7d5
100ec7d0:	1b c0                	sbb    eax,eax
100ec7d2:	83 c8 01             	or     eax,0x1
100ec7d5:	85 c0                	test   eax,eax
100ec7d7:	74 06                	je     0x100ec7df
100ec7d9:	89 b7 3c 25 00 00    	mov    DWORD PTR [edi+0x253c],esi
100ec7df:	68 e4 9a 1a 10       	push   0x101a9ae4
100ec7e4:	8b cf                	mov    ecx,edi
100ec7e6:	e8 95 5b ff ff       	call   0x100e2380
100ec7eb:	85 c0                	test   eax,eax
100ec7ed:	0f 84 05 01 00 00    	je     0x100ec8f8
100ec7f3:	85 f6                	test   esi,esi
100ec7f5:	74 56                	je     0x100ec84d
100ec7f7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ec7fa:	ba e4 9a 1a 10       	mov    edx,0x101a9ae4
100ec7ff:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
100ec805:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100ec80b:	f7 d9                	neg    ecx
100ec80d:	1b c9                	sbb    ecx,ecx
100ec80f:	23 c8                	and    ecx,eax
100ec811:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ec816:	8b 09                	mov    ecx,DWORD PTR [ecx]
100ec818:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100ec81e:	66 90                	xchg   ax,ax
100ec820:	8a 01                	mov    al,BYTE PTR [ecx]
100ec822:	3a 02                	cmp    al,BYTE PTR [edx]
100ec824:	75 1a                	jne    0x100ec840
100ec826:	84 c0                	test   al,al
100ec828:	74 12                	je     0x100ec83c
100ec82a:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100ec82d:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100ec830:	75 0e                	jne    0x100ec840
100ec832:	83 c1 02             	add    ecx,0x2
100ec835:	83 c2 02             	add    edx,0x2
100ec838:	84 c0                	test   al,al
100ec83a:	75 e4                	jne    0x100ec820
100ec83c:	33 c0                	xor    eax,eax
100ec83e:	eb 05                	jmp    0x100ec845
100ec840:	1b c0                	sbb    eax,eax
100ec842:	83 c8 01             	or     eax,0x1
100ec845:	85 c0                	test   eax,eax
100ec847:	0f 84 ab 00 00 00    	je     0x100ec8f8
100ec84d:	33 f6                	xor    esi,esi
100ec84f:	8d 8f 14 25 00 00    	lea    ecx,[edi+0x2514]
100ec855:	33 d2                	xor    edx,edx
100ec857:	89 4c 24 18          	mov    DWORD PTR [esp+0x18],ecx
100ec85b:	89 54 24 08          	mov    DWORD PTR [esp+0x8],edx
100ec85f:	90                   	nop
100ec860:	8b c6                	mov    eax,esi
100ec862:	8b 31                	mov    esi,DWORD PTR [ecx]
100ec864:	85 f6                	test   esi,esi
100ec866:	74 5b                	je     0x100ec8c3
100ec868:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
100ec86f:	00 
100ec870:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ec873:	b9 e4 9a 1a 10       	mov    ecx,0x101a9ae4
100ec878:	8b 15 88 31 22 10    	mov    edx,DWORD PTR ds:0x10223188
100ec87e:	8b 00                	mov    eax,DWORD PTR [eax]
100ec880:	03 82 98 00 00 00    	add    eax,DWORD PTR [edx+0x98]
100ec886:	8a 10                	mov    dl,BYTE PTR [eax]
100ec888:	3a 11                	cmp    dl,BYTE PTR [ecx]
100ec88a:	75 1a                	jne    0x100ec8a6
100ec88c:	84 d2                	test   dl,dl
100ec88e:	74 12                	je     0x100ec8a2
100ec890:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100ec893:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100ec896:	75 0e                	jne    0x100ec8a6
100ec898:	83 c0 02             	add    eax,0x2
100ec89b:	83 c1 02             	add    ecx,0x2
100ec89e:	84 d2                	test   dl,dl
100ec8a0:	75 e4                	jne    0x100ec886
100ec8a2:	33 c0                	xor    eax,eax
100ec8a4:	eb 05                	jmp    0x100ec8ab
100ec8a6:	1b c0                	sbb    eax,eax
100ec8a8:	83 c8 01             	or     eax,0x1
100ec8ab:	85 c0                	test   eax,eax
100ec8ad:	74 2f                	je     0x100ec8de
100ec8af:	8b b6 64 01 00 00    	mov    esi,DWORD PTR [esi+0x164]
100ec8b5:	85 f6                	test   esi,esi
100ec8b7:	75 b7                	jne    0x100ec870
100ec8b9:	8b 4c 24 18          	mov    ecx,DWORD PTR [esp+0x18]
100ec8bd:	8b 54 24 08          	mov    edx,DWORD PTR [esp+0x8]
100ec8c1:	eb 06                	jmp    0x100ec8c9
100ec8c3:	8b f0                	mov    esi,eax
100ec8c5:	85 c0                	test   eax,eax
100ec8c7:	75 15                	jne    0x100ec8de
100ec8c9:	42                   	inc    edx
100ec8ca:	83 c1 04             	add    ecx,0x4
100ec8cd:	89 54 24 08          	mov    DWORD PTR [esp+0x8],edx
100ec8d1:	89 4c 24 18          	mov    DWORD PTR [esp+0x18],ecx
100ec8d5:	83 fa 06             	cmp    edx,0x6
100ec8d8:	7c 86                	jl     0x100ec860
100ec8da:	85 f6                	test   esi,esi
100ec8dc:	74 1a                	je     0x100ec8f8
100ec8de:	8b 06                	mov    eax,DWORD PTR [esi]
100ec8e0:	8b ce                	mov    ecx,esi
100ec8e2:	ff 90 44 01 00 00    	call   DWORD PTR [eax+0x144]
100ec8e8:	8b 06                	mov    eax,DWORD PTR [esi]
100ec8ea:	8b ce                	mov    ecx,esi
100ec8ec:	ff 90 50 01 00 00    	call   DWORD PTR [eax+0x150]
100ec8f2:	89 b7 2c 25 00 00    	mov    DWORD PTR [edi+0x252c],esi
100ec8f8:	8b 87 2c 25 00 00    	mov    eax,DWORD PTR [edi+0x252c]
100ec8fe:	85 c0                	test   eax,eax
100ec900:	0f 84 19 0d 00 00    	je     0x100ed61f
100ec906:	8b 70 04             	mov    esi,DWORD PTR [eax+0x4]
100ec909:	ba e4 9a 1a 10       	mov    edx,0x101a9ae4
100ec90e:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100ec914:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100ec91a:	f7 d9                	neg    ecx
100ec91c:	1b c9                	sbb    ecx,ecx
100ec91e:	23 c8                	and    ecx,eax
100ec920:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ec925:	8b 09                	mov    ecx,DWORD PTR [ecx]
100ec927:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100ec92d:	0f 1f 00             	nop    DWORD PTR [eax]
100ec930:	8a 01                	mov    al,BYTE PTR [ecx]
100ec932:	3a 02                	cmp    al,BYTE PTR [edx]
100ec934:	75 1a                	jne    0x100ec950
100ec936:	84 c0                	test   al,al
100ec938:	74 12                	je     0x100ec94c
100ec93a:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100ec93d:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100ec940:	75 0e                	jne    0x100ec950
100ec942:	83 c1 02             	add    ecx,0x2
100ec945:	83 c2 02             	add    edx,0x2
100ec948:	84 c0                	test   al,al
100ec94a:	75 e4                	jne    0x100ec930
100ec94c:	33 c0                	xor    eax,eax
100ec94e:	eb 05                	jmp    0x100ec955
100ec950:	1b c0                	sbb    eax,eax
100ec952:	83 c8 01             	or     eax,0x1
100ec955:	85 c0                	test   eax,eax
100ec957:	0f 85 c2 0c 00 00    	jne    0x100ed61f
100ec95d:	f3 0f 10 86 68 01 00 	movss  xmm0,DWORD PTR [esi+0x168]
100ec964:	00 
100ec965:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
100ec96c:	9f                   	lahf
100ec96d:	f6 c4 44             	test   ah,0x44
100ec970:	0f 8b a9 0c 00 00    	jnp    0x100ed61f
100ec976:	c7 86 68 01 00 00 00 	mov    DWORD PTR [esi+0x168],0x3f800000
100ec97d:	00 80 3f 
100ec980:	e9 9a 0c 00 00       	jmp    0x100ed61f
100ec985:	8b b7 2c 25 00 00    	mov    esi,DWORD PTR [edi+0x252c]
100ec98b:	85 f6                	test   esi,esi
100ec98d:	74 67                	je     0x100ec9f6
100ec98f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ec992:	ba e4 9a 1a 10       	mov    edx,0x101a9ae4
100ec997:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
100ec99d:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100ec9a3:	f7 d9                	neg    ecx
100ec9a5:	1b c9                	sbb    ecx,ecx
100ec9a7:	23 c8                	and    ecx,eax
100ec9a9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ec9ae:	8b 09                	mov    ecx,DWORD PTR [ecx]
100ec9b0:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100ec9b6:	8a 01                	mov    al,BYTE PTR [ecx]
100ec9b8:	3a 02                	cmp    al,BYTE PTR [edx]
100ec9ba:	75 1a                	jne    0x100ec9d6
100ec9bc:	84 c0                	test   al,al
100ec9be:	74 12                	je     0x100ec9d2
100ec9c0:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100ec9c3:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100ec9c6:	75 0e                	jne    0x100ec9d6
100ec9c8:	83 c1 02             	add    ecx,0x2
100ec9cb:	83 c2 02             	add    edx,0x2
100ec9ce:	84 c0                	test   al,al
100ec9d0:	75 e4                	jne    0x100ec9b6
100ec9d2:	33 c0                	xor    eax,eax
100ec9d4:	eb 05                	jmp    0x100ec9db
100ec9d6:	1b c0                	sbb    eax,eax
100ec9d8:	83 c8 01             	or     eax,0x1
100ec9db:	85 c0                	test   eax,eax
100ec9dd:	0f 85 45 04 00 00    	jne    0x100ece28
100ec9e3:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ec9e6:	0f 57 c0             	xorps  xmm0,xmm0
100ec9e9:	0f 2f 80 60 02 00 00 	comiss xmm0,DWORD PTR [eax+0x260]
100ec9f0:	0f 82 32 04 00 00    	jb     0x100ece28
100ec9f6:	f7 80 84 01 00 00 00 	test   DWORD PTR [eax+0x184],0x800
100ec9fd:	08 00 00 
100eca00:	0f 84 22 04 00 00    	je     0x100ece28
100eca06:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100eca0b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100eca0f:	0f 2f 87 c4 04 00 00 	comiss xmm0,DWORD PTR [edi+0x4c4]
100eca16:	0f 86 0c 04 00 00    	jbe    0x100ece28
100eca1c:	68 e4 9a 1a 10       	push   0x101a9ae4
100eca21:	8b cf                	mov    ecx,edi
100eca23:	e8 58 59 ff ff       	call   0x100e2380
100eca28:	85 c0                	test   eax,eax
100eca2a:	75 1a                	jne    0x100eca46
100eca2c:	50                   	push   eax
100eca2d:	50                   	push   eax
100eca2e:	68 e4 9a 1a 10       	push   0x101a9ae4
100eca33:	8b cf                	mov    ecx,edi
100eca35:	e8 46 40 ff ff       	call   0x100e0a80
100eca3a:	8b b7 2c 25 00 00    	mov    esi,DWORD PTR [edi+0x252c]
100eca40:	89 74 24 08          	mov    DWORD PTR [esp+0x8],esi
100eca44:	eb 0a                	jmp    0x100eca50
100eca46:	8b 87 2c 25 00 00    	mov    eax,DWORD PTR [edi+0x252c]
100eca4c:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
100eca50:	85 f6                	test   esi,esi
100eca52:	74 55                	je     0x100ecaa9
100eca54:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100eca57:	ba e4 9a 1a 10       	mov    edx,0x101a9ae4
100eca5c:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
100eca62:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100eca68:	f7 d9                	neg    ecx
100eca6a:	1b c9                	sbb    ecx,ecx
100eca6c:	23 c8                	and    ecx,eax
100eca6e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100eca73:	8b 09                	mov    ecx,DWORD PTR [ecx]
100eca75:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100eca7b:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
100eca80:	8a 01                	mov    al,BYTE PTR [ecx]
100eca82:	3a 02                	cmp    al,BYTE PTR [edx]
100eca84:	75 1a                	jne    0x100ecaa0
100eca86:	84 c0                	test   al,al
100eca88:	74 12                	je     0x100eca9c
100eca8a:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100eca8d:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100eca90:	75 0e                	jne    0x100ecaa0
100eca92:	83 c1 02             	add    ecx,0x2
100eca95:	83 c2 02             	add    edx,0x2
100eca98:	84 c0                	test   al,al
100eca9a:	75 e4                	jne    0x100eca80
100eca9c:	33 c0                	xor    eax,eax
100eca9e:	eb 05                	jmp    0x100ecaa5
100ecaa0:	1b c0                	sbb    eax,eax
100ecaa2:	83 c8 01             	or     eax,0x1
100ecaa5:	85 c0                	test   eax,eax
100ecaa7:	75 02                	jne    0x100ecaab
100ecaa9:	33 f6                	xor    esi,esi
100ecaab:	68 e4 9a 1a 10       	push   0x101a9ae4
100ecab0:	8b cf                	mov    ecx,edi
100ecab2:	89 b7 3c 25 00 00    	mov    DWORD PTR [edi+0x253c],esi
100ecab8:	e8 c3 58 ff ff       	call   0x100e2380
100ecabd:	85 c0                	test   eax,eax
100ecabf:	0f 84 03 01 00 00    	je     0x100ecbc8
100ecac5:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
100ecac9:	85 c0                	test   eax,eax
100ecacb:	74 54                	je     0x100ecb21
100ecacd:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100ecad0:	ba e4 9a 1a 10       	mov    edx,0x101a9ae4
100ecad5:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
100ecadb:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100ecae1:	f7 d9                	neg    ecx
100ecae3:	1b c9                	sbb    ecx,ecx
100ecae5:	23 c8                	and    ecx,eax
100ecae7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ecaec:	8b 09                	mov    ecx,DWORD PTR [ecx]
100ecaee:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100ecaf4:	8a 01                	mov    al,BYTE PTR [ecx]
100ecaf6:	3a 02                	cmp    al,BYTE PTR [edx]
100ecaf8:	75 1a                	jne    0x100ecb14
100ecafa:	84 c0                	test   al,al
100ecafc:	74 12                	je     0x100ecb10
100ecafe:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100ecb01:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100ecb04:	75 0e                	jne    0x100ecb14
100ecb06:	83 c1 02             	add    ecx,0x2
100ecb09:	83 c2 02             	add    edx,0x2
100ecb0c:	84 c0                	test   al,al
100ecb0e:	75 e4                	jne    0x100ecaf4
100ecb10:	33 c0                	xor    eax,eax
100ecb12:	eb 05                	jmp    0x100ecb19
100ecb14:	1b c0                	sbb    eax,eax
100ecb16:	83 c8 01             	or     eax,0x1
100ecb19:	85 c0                	test   eax,eax
100ecb1b:	0f 84 a7 00 00 00    	je     0x100ecbc8
100ecb21:	33 f6                	xor    esi,esi
100ecb23:	8d 8f 14 25 00 00    	lea    ecx,[edi+0x2514]
100ecb29:	33 d2                	xor    edx,edx
100ecb2b:	89 4c 24 18          	mov    DWORD PTR [esp+0x18],ecx
100ecb2f:	89 54 24 08          	mov    DWORD PTR [esp+0x8],edx
100ecb33:	8b c6                	mov    eax,esi
100ecb35:	8b 31                	mov    esi,DWORD PTR [ecx]
100ecb37:	85 f6                	test   esi,esi
100ecb39:	74 58                	je     0x100ecb93
100ecb3b:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
100ecb40:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ecb43:	b9 e4 9a 1a 10       	mov    ecx,0x101a9ae4
100ecb48:	8b 15 88 31 22 10    	mov    edx,DWORD PTR ds:0x10223188
100ecb4e:	8b 00                	mov    eax,DWORD PTR [eax]
100ecb50:	03 82 98 00 00 00    	add    eax,DWORD PTR [edx+0x98]
100ecb56:	8a 10                	mov    dl,BYTE PTR [eax]
100ecb58:	3a 11                	cmp    dl,BYTE PTR [ecx]
100ecb5a:	75 1a                	jne    0x100ecb76
100ecb5c:	84 d2                	test   dl,dl
100ecb5e:	74 12                	je     0x100ecb72
100ecb60:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100ecb63:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100ecb66:	75 0e                	jne    0x100ecb76
100ecb68:	83 c0 02             	add    eax,0x2
100ecb6b:	83 c1 02             	add    ecx,0x2
100ecb6e:	84 d2                	test   dl,dl
100ecb70:	75 e4                	jne    0x100ecb56
100ecb72:	33 c0                	xor    eax,eax
100ecb74:	eb 05                	jmp    0x100ecb7b
100ecb76:	1b c0                	sbb    eax,eax
100ecb78:	83 c8 01             	or     eax,0x1
100ecb7b:	85 c0                	test   eax,eax
100ecb7d:	74 2f                	je     0x100ecbae
100ecb7f:	8b b6 64 01 00 00    	mov    esi,DWORD PTR [esi+0x164]
100ecb85:	85 f6                	test   esi,esi
100ecb87:	75 b7                	jne    0x100ecb40
100ecb89:	8b 4c 24 18          	mov    ecx,DWORD PTR [esp+0x18]
100ecb8d:	8b 54 24 08          	mov    edx,DWORD PTR [esp+0x8]
100ecb91:	eb 06                	jmp    0x100ecb99
100ecb93:	8b f0                	mov    esi,eax
100ecb95:	85 c0                	test   eax,eax
100ecb97:	75 15                	jne    0x100ecbae
100ecb99:	42                   	inc    edx
100ecb9a:	83 c1 04             	add    ecx,0x4
100ecb9d:	89 54 24 08          	mov    DWORD PTR [esp+0x8],edx
100ecba1:	89 4c 24 18          	mov    DWORD PTR [esp+0x18],ecx
100ecba5:	83 fa 06             	cmp    edx,0x6
100ecba8:	7c 89                	jl     0x100ecb33
100ecbaa:	85 f6                	test   esi,esi
100ecbac:	74 1a                	je     0x100ecbc8
100ecbae:	8b 06                	mov    eax,DWORD PTR [esi]
100ecbb0:	8b ce                	mov    ecx,esi
100ecbb2:	ff 90 44 01 00 00    	call   DWORD PTR [eax+0x144]
100ecbb8:	8b 06                	mov    eax,DWORD PTR [esi]
100ecbba:	8b ce                	mov    ecx,esi
100ecbbc:	ff 90 50 01 00 00    	call   DWORD PTR [eax+0x150]
100ecbc2:	89 b7 2c 25 00 00    	mov    DWORD PTR [edi+0x252c],esi
100ecbc8:	8b 87 2c 25 00 00    	mov    eax,DWORD PTR [edi+0x252c]
100ecbce:	85 c0                	test   eax,eax
100ecbd0:	0f 84 52 02 00 00    	je     0x100ece28
100ecbd6:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100ecbd9:	ba e4 9a 1a 10       	mov    edx,0x101a9ae4
100ecbde:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
100ecbe4:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100ecbea:	f7 d9                	neg    ecx
100ecbec:	1b c9                	sbb    ecx,ecx
100ecbee:	23 c8                	and    ecx,eax
100ecbf0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ecbf5:	8b 09                	mov    ecx,DWORD PTR [ecx]
100ecbf7:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100ecbfd:	0f 1f 00             	nop    DWORD PTR [eax]
100ecc00:	8a 01                	mov    al,BYTE PTR [ecx]
100ecc02:	3a 02                	cmp    al,BYTE PTR [edx]
100ecc04:	75 1a                	jne    0x100ecc20
100ecc06:	84 c0                	test   al,al
100ecc08:	74 12                	je     0x100ecc1c
100ecc0a:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100ecc0d:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100ecc10:	75 0e                	jne    0x100ecc20
100ecc12:	83 c1 02             	add    ecx,0x2
100ecc15:	83 c2 02             	add    edx,0x2
100ecc18:	84 c0                	test   al,al
100ecc1a:	75 e4                	jne    0x100ecc00
100ecc1c:	33 c0                	xor    eax,eax
100ecc1e:	eb 05                	jmp    0x100ecc25
100ecc20:	1b c0                	sbb    eax,eax
100ecc22:	83 c8 01             	or     eax,0x1
100ecc25:	85 c0                	test   eax,eax
100ecc27:	0f 85 fb 01 00 00    	jne    0x100ece28
100ecc2d:	8b 07                	mov    eax,DWORD PTR [edi]
100ecc2f:	51                   	push   ecx
100ecc30:	8b cf                	mov    ecx,edi
100ecc32:	c7 04 24 8d 97 6e 3e 	mov    DWORD PTR [esp],0x3e6e978d
100ecc39:	ff 50 08             	call   DWORD PTR [eax+0x8]
100ecc3c:	c7 47 78 f0 7a 0e 10 	mov    DWORD PTR [edi+0x78],0x100e7af0
100ecc43:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ecc48:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100ecc4c:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100ecc53:	10 
100ecc54:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ecc57:	83 c0 74             	add    eax,0x74
100ecc5a:	50                   	push   eax
100ecc5b:	f3 0f 11 87 c4 04 00 	movss  DWORD PTR [edi+0x4c4],xmm0
100ecc62:	00 
100ecc63:	e8 b8 c6 02 00       	call   0x10119320
100ecc68:	8b 07                	mov    eax,DWORD PTR [edi]
100ecc6a:	8d 4c 24 10          	lea    ecx,[esp+0x10]
100ecc6e:	83 c4 04             	add    esp,0x4
100ecc71:	51                   	push   ecx
100ecc72:	8b cf                	mov    ecx,edi
100ecc74:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
100ecc7a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ecc7f:	f3 0f 10 1d 28 97 1a 	movss  xmm3,DWORD PTR ds:0x101a9728
100ecc86:	10 
100ecc87:	f3 0f 10 48 2c       	movss  xmm1,DWORD PTR [eax+0x2c]
100ecc8c:	f3 0f 10 50 30       	movss  xmm2,DWORD PTR [eax+0x30]
100ecc91:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
100ecc96:	8d 44 24 38          	lea    eax,[esp+0x38]
100ecc9a:	f3 0f 59 c3          	mulss  xmm0,xmm3
100ecc9e:	50                   	push   eax
100ecc9f:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ecca2:	f3 0f 59 cb          	mulss  xmm1,xmm3
100ecca6:	f3 0f 58 44 24 10    	addss  xmm0,DWORD PTR [esp+0x10]
100eccac:	f3 0f 59 d3          	mulss  xmm2,xmm3
100eccb0:	f3 0f 58 4c 24 14    	addss  xmm1,DWORD PTR [esp+0x14]
100eccb6:	f3 0f 58 54 24 18    	addss  xmm2,DWORD PTR [esp+0x18]
100eccbc:	f3 0f 11 44 24 20    	movss  DWORD PTR [esp+0x20],xmm0
100eccc2:	f3 0f 11 4c 24 24    	movss  DWORD PTR [esp+0x24],xmm1
100eccc8:	f3 0f 11 54 24 28    	movss  DWORD PTR [esp+0x28],xmm2
100eccce:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100eccd4:	8d 44 24 24          	lea    eax,[esp+0x24]
100eccd8:	6a 00                	push   0x0
100eccda:	50                   	push   eax
100eccdb:	8d 44 24 1c          	lea    eax,[esp+0x1c]
100eccdf:	50                   	push   eax
100ecce0:	e8 1b db 02 00       	call   0x1011a800
100ecce5:	83 c4 08             	add    esp,0x8
100ecce8:	8b cf                	mov    ecx,edi
100eccea:	c7 44 24 08 00 00 40 	mov    DWORD PTR [esp+0x8],0x40400000
100eccf1:	40 
100eccf2:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
100eccf9:	3f 
100eccfa:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100ecd01:	e8 aa c4 00 00       	call   0x100f91b0
100ecd06:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ecd09:	6a 64                	push   0x64
100ecd0b:	6a 00                	push   0x0
100ecd0d:	83 ec 08             	sub    esp,0x8
100ecd10:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100ecd17:	3f 
100ecd18:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100ecd1f:	68 30 8b 1a 10       	push   0x101a8b30
100ecd24:	6a 00                	push   0x0
100ecd26:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ecd2c:	e8 bf fc 00 00       	call   0x100fc9f0
100ecd31:	8b b7 2c 25 00 00    	mov    esi,DWORD PTR [edi+0x252c]
100ecd37:	83 c4 1c             	add    esp,0x1c
100ecd3a:	85 f6                	test   esi,esi
100ecd3c:	0f 84 e6 00 00 00    	je     0x100ece28
100ecd42:	8b 76 04             	mov    esi,DWORD PTR [esi+0x4]
100ecd45:	ba e4 9a 1a 10       	mov    edx,0x101a9ae4
100ecd4a:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100ecd51:	10 
100ecd52:	0f 2f 44 24 48       	comiss xmm0,DWORD PTR [esp+0x48]
100ecd57:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100ecd5d:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100ecd63:	76 61                	jbe    0x100ecdc6
100ecd65:	f7 d9                	neg    ecx
100ecd67:	1b c9                	sbb    ecx,ecx
100ecd69:	23 c8                	and    ecx,eax
100ecd6b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ecd70:	8b 09                	mov    ecx,DWORD PTR [ecx]
100ecd72:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100ecd78:	8a 01                	mov    al,BYTE PTR [ecx]
100ecd7a:	3a 02                	cmp    al,BYTE PTR [edx]
100ecd7c:	75 1a                	jne    0x100ecd98
100ecd7e:	84 c0                	test   al,al
100ecd80:	74 12                	je     0x100ecd94
100ecd82:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100ecd85:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100ecd88:	75 0e                	jne    0x100ecd98
100ecd8a:	83 c1 02             	add    ecx,0x2
100ecd8d:	83 c2 02             	add    edx,0x2
100ecd90:	84 c0                	test   al,al
100ecd92:	75 e4                	jne    0x100ecd78
100ecd94:	33 c0                	xor    eax,eax
100ecd96:	eb 05                	jmp    0x100ecd9d
100ecd98:	1b c0                	sbb    eax,eax
100ecd9a:	83 c8 01             	or     eax,0x1
100ecd9d:	85 c0                	test   eax,eax
100ecd9f:	0f 85 83 00 00 00    	jne    0x100ece28
100ecda5:	f3 0f 10 86 68 01 00 	movss  xmm0,DWORD PTR [esi+0x168]
100ecdac:	00 
100ecdad:	0f 2e 05 b8 1e 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1eb8
100ecdb4:	9f                   	lahf
100ecdb5:	f6 c4 44             	test   ah,0x44
100ecdb8:	7b 6e                	jnp    0x100ece28
100ecdba:	c7 86 68 01 00 00 00 	mov    DWORD PTR [esi+0x168],0x41200000
100ecdc1:	00 20 41 
100ecdc4:	eb 62                	jmp    0x100ece28
100ecdc6:	f7 d9                	neg    ecx
100ecdc8:	1b c9                	sbb    ecx,ecx
100ecdca:	23 c8                	and    ecx,eax
100ecdcc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ecdd1:	8b 09                	mov    ecx,DWORD PTR [ecx]
100ecdd3:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100ecdd9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
100ecde0:	8a 01                	mov    al,BYTE PTR [ecx]
100ecde2:	3a 02                	cmp    al,BYTE PTR [edx]
100ecde4:	75 1a                	jne    0x100ece00
100ecde6:	84 c0                	test   al,al
100ecde8:	74 12                	je     0x100ecdfc
100ecdea:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100ecded:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100ecdf0:	75 0e                	jne    0x100ece00
100ecdf2:	83 c1 02             	add    ecx,0x2
100ecdf5:	83 c2 02             	add    edx,0x2
100ecdf8:	84 c0                	test   al,al
100ecdfa:	75 e4                	jne    0x100ecde0
100ecdfc:	33 c0                	xor    eax,eax
100ecdfe:	eb 05                	jmp    0x100ece05
100ece00:	1b c0                	sbb    eax,eax
100ece02:	83 c8 01             	or     eax,0x1
100ece05:	85 c0                	test   eax,eax
100ece07:	75 1f                	jne    0x100ece28
100ece09:	f3 0f 10 86 68 01 00 	movss  xmm0,DWORD PTR [esi+0x168]
100ece10:	00 
100ece11:	0f 2e 05 24 97 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a9724
100ece18:	9f                   	lahf
100ece19:	f6 c4 44             	test   ah,0x44
100ece1c:	7b 0a                	jnp    0x100ece28
100ece1e:	c7 86 68 01 00 00 00 	mov    DWORD PTR [esi+0x168],0x41300000
100ece25:	00 30 41 
100ece28:	8b cf                	mov    ecx,edi
100ece2a:	e8 01 57 ff ff       	call   0x100e2530
100ece2f:	85 c0                	test   eax,eax
100ece31:	0f 85 6e 02 00 00    	jne    0x100ed0a5
100ece37:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ece3a:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
100ece41:	00 04 00 
100ece44:	0f 84 5b 02 00 00    	je     0x100ed0a5
100ece4a:	80 bf 0c 05 00 00 00 	cmp    BYTE PTR [edi+0x50c],0x0
100ece51:	0f 85 4e 02 00 00    	jne    0x100ed0a5
100ece57:	f3 0f 10 05 34 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f34
100ece5e:	10 
100ece5f:	0f 2f 87 c4 22 00 00 	comiss xmm0,DWORD PTR [edi+0x22c4]
100ece66:	0f 86 39 02 00 00    	jbe    0x100ed0a5
100ece6c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ece71:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100ece75:	0f 2f 87 08 03 00 00 	comiss xmm0,DWORD PTR [edi+0x308]
100ece7c:	0f 86 23 02 00 00    	jbe    0x100ed0a5
100ece82:	68 e4 9a 1a 10       	push   0x101a9ae4
100ece87:	8b cf                	mov    ecx,edi
100ece89:	e8 f2 54 ff ff       	call   0x100e2380
100ece8e:	85 c0                	test   eax,eax
100ece90:	75 0e                	jne    0x100ecea0
100ece92:	50                   	push   eax
100ece93:	50                   	push   eax
100ece94:	68 e4 9a 1a 10       	push   0x101a9ae4
100ece99:	8b cf                	mov    ecx,edi
100ece9b:	e8 e0 3b ff ff       	call   0x100e0a80
100ecea0:	8b b7 2c 25 00 00    	mov    esi,DWORD PTR [edi+0x252c]
100ecea6:	85 f6                	test   esi,esi
100ecea8:	74 56                	je     0x100ecf00
100eceaa:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ecead:	ba e4 9a 1a 10       	mov    edx,0x101a9ae4
100eceb2:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
100eceb8:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100ecebe:	f7 d9                	neg    ecx
100ecec0:	1b c9                	sbb    ecx,ecx
100ecec2:	23 c8                	and    ecx,eax
100ecec4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ecec9:	8b 09                	mov    ecx,DWORD PTR [ecx]
100ececb:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100eced1:	8a 01                	mov    al,BYTE PTR [ecx]
100eced3:	3a 02                	cmp    al,BYTE PTR [edx]
100eced5:	75 1a                	jne    0x100ecef1
100eced7:	84 c0                	test   al,al
100eced9:	74 12                	je     0x100eceed
100ecedb:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100ecede:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100ecee1:	75 0e                	jne    0x100ecef1
100ecee3:	83 c1 02             	add    ecx,0x2
100ecee6:	83 c2 02             	add    edx,0x2
100ecee9:	84 c0                	test   al,al
100eceeb:	75 e4                	jne    0x100eced1
100eceed:	33 c0                	xor    eax,eax
100eceef:	eb 05                	jmp    0x100ecef6
100ecef1:	1b c0                	sbb    eax,eax
100ecef3:	83 c8 01             	or     eax,0x1
100ecef6:	85 c0                	test   eax,eax
100ecef8:	74 06                	je     0x100ecf00
100ecefa:	89 b7 3c 25 00 00    	mov    DWORD PTR [edi+0x253c],esi
100ecf00:	68 e4 9a 1a 10       	push   0x101a9ae4
100ecf05:	8b cf                	mov    ecx,edi
100ecf07:	e8 74 54 ff ff       	call   0x100e2380
100ecf0c:	85 c0                	test   eax,eax
100ecf0e:	0f 84 04 01 00 00    	je     0x100ed018
100ecf14:	85 f6                	test   esi,esi
100ecf16:	74 55                	je     0x100ecf6d
100ecf18:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ecf1b:	ba e4 9a 1a 10       	mov    edx,0x101a9ae4
100ecf20:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
100ecf26:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100ecf2c:	f7 d9                	neg    ecx
100ecf2e:	1b c9                	sbb    ecx,ecx
100ecf30:	23 c8                	and    ecx,eax
100ecf32:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ecf37:	8b 09                	mov    ecx,DWORD PTR [ecx]
100ecf39:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100ecf3f:	90                   	nop
100ecf40:	8a 01                	mov    al,BYTE PTR [ecx]
100ecf42:	3a 02                	cmp    al,BYTE PTR [edx]
100ecf44:	75 1a                	jne    0x100ecf60
100ecf46:	84 c0                	test   al,al
100ecf48:	74 12                	je     0x100ecf5c
100ecf4a:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100ecf4d:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100ecf50:	75 0e                	jne    0x100ecf60
100ecf52:	83 c1 02             	add    ecx,0x2
100ecf55:	83 c2 02             	add    edx,0x2
100ecf58:	84 c0                	test   al,al
100ecf5a:	75 e4                	jne    0x100ecf40
100ecf5c:	33 c0                	xor    eax,eax
100ecf5e:	eb 05                	jmp    0x100ecf65
100ecf60:	1b c0                	sbb    eax,eax
100ecf62:	83 c8 01             	or     eax,0x1
100ecf65:	85 c0                	test   eax,eax
100ecf67:	0f 84 ab 00 00 00    	je     0x100ed018
100ecf6d:	33 f6                	xor    esi,esi
100ecf6f:	8d 8f 14 25 00 00    	lea    ecx,[edi+0x2514]
100ecf75:	33 d2                	xor    edx,edx
100ecf77:	89 4c 24 18          	mov    DWORD PTR [esp+0x18],ecx
100ecf7b:	89 54 24 08          	mov    DWORD PTR [esp+0x8],edx
100ecf7f:	90                   	nop
100ecf80:	8b c6                	mov    eax,esi
100ecf82:	8b 31                	mov    esi,DWORD PTR [ecx]
100ecf84:	85 f6                	test   esi,esi
100ecf86:	74 5b                	je     0x100ecfe3
100ecf88:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
100ecf8f:	00 
100ecf90:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ecf93:	b9 e4 9a 1a 10       	mov    ecx,0x101a9ae4
100ecf98:	8b 15 88 31 22 10    	mov    edx,DWORD PTR ds:0x10223188
100ecf9e:	8b 00                	mov    eax,DWORD PTR [eax]
100ecfa0:	03 82 98 00 00 00    	add    eax,DWORD PTR [edx+0x98]
100ecfa6:	8a 10                	mov    dl,BYTE PTR [eax]
100ecfa8:	3a 11                	cmp    dl,BYTE PTR [ecx]
100ecfaa:	75 1a                	jne    0x100ecfc6
100ecfac:	84 d2                	test   dl,dl
100ecfae:	74 12                	je     0x100ecfc2
100ecfb0:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100ecfb3:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100ecfb6:	75 0e                	jne    0x100ecfc6
100ecfb8:	83 c0 02             	add    eax,0x2
100ecfbb:	83 c1 02             	add    ecx,0x2
100ecfbe:	84 d2                	test   dl,dl
100ecfc0:	75 e4                	jne    0x100ecfa6
100ecfc2:	33 c0                	xor    eax,eax
100ecfc4:	eb 05                	jmp    0x100ecfcb
100ecfc6:	1b c0                	sbb    eax,eax
100ecfc8:	83 c8 01             	or     eax,0x1
100ecfcb:	85 c0                	test   eax,eax
100ecfcd:	74 2f                	je     0x100ecffe
100ecfcf:	8b b6 64 01 00 00    	mov    esi,DWORD PTR [esi+0x164]
100ecfd5:	85 f6                	test   esi,esi
100ecfd7:	75 b7                	jne    0x100ecf90
100ecfd9:	8b 4c 24 18          	mov    ecx,DWORD PTR [esp+0x18]
100ecfdd:	8b 54 24 08          	mov    edx,DWORD PTR [esp+0x8]
100ecfe1:	eb 06                	jmp    0x100ecfe9
100ecfe3:	8b f0                	mov    esi,eax
100ecfe5:	85 c0                	test   eax,eax
100ecfe7:	75 15                	jne    0x100ecffe
100ecfe9:	42                   	inc    edx
100ecfea:	83 c1 04             	add    ecx,0x4
100ecfed:	89 54 24 08          	mov    DWORD PTR [esp+0x8],edx
100ecff1:	89 4c 24 18          	mov    DWORD PTR [esp+0x18],ecx
100ecff5:	83 fa 06             	cmp    edx,0x6
100ecff8:	7c 86                	jl     0x100ecf80
100ecffa:	85 f6                	test   esi,esi
100ecffc:	74 1a                	je     0x100ed018
100ecffe:	8b 06                	mov    eax,DWORD PTR [esi]
100ed000:	8b ce                	mov    ecx,esi
100ed002:	ff 90 44 01 00 00    	call   DWORD PTR [eax+0x144]
100ed008:	8b 06                	mov    eax,DWORD PTR [esi]
100ed00a:	8b ce                	mov    ecx,esi
100ed00c:	ff 90 50 01 00 00    	call   DWORD PTR [eax+0x150]
100ed012:	89 b7 2c 25 00 00    	mov    DWORD PTR [edi+0x252c],esi
100ed018:	8b 87 2c 25 00 00    	mov    eax,DWORD PTR [edi+0x252c]
100ed01e:	85 c0                	test   eax,eax
100ed020:	0f 84 f9 05 00 00    	je     0x100ed61f
100ed026:	8b 70 04             	mov    esi,DWORD PTR [eax+0x4]
100ed029:	ba e4 9a 1a 10       	mov    edx,0x101a9ae4
100ed02e:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100ed034:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100ed03a:	f7 d9                	neg    ecx
100ed03c:	1b c9                	sbb    ecx,ecx
100ed03e:	23 c8                	and    ecx,eax
100ed040:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ed045:	8b 09                	mov    ecx,DWORD PTR [ecx]
100ed047:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100ed04d:	0f 1f 00             	nop    DWORD PTR [eax]
100ed050:	8a 01                	mov    al,BYTE PTR [ecx]
100ed052:	3a 02                	cmp    al,BYTE PTR [edx]
100ed054:	75 1a                	jne    0x100ed070
100ed056:	84 c0                	test   al,al
100ed058:	74 12                	je     0x100ed06c
100ed05a:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100ed05d:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100ed060:	75 0e                	jne    0x100ed070
100ed062:	83 c1 02             	add    ecx,0x2
100ed065:	83 c2 02             	add    edx,0x2
100ed068:	84 c0                	test   al,al
100ed06a:	75 e4                	jne    0x100ed050
100ed06c:	33 c0                	xor    eax,eax
100ed06e:	eb 05                	jmp    0x100ed075
100ed070:	1b c0                	sbb    eax,eax
100ed072:	83 c8 01             	or     eax,0x1
100ed075:	85 c0                	test   eax,eax
100ed077:	0f 85 a2 05 00 00    	jne    0x100ed61f
100ed07d:	f3 0f 10 86 68 01 00 	movss  xmm0,DWORD PTR [esi+0x168]
100ed084:	00 
100ed085:	0f 2e 05 80 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1380
100ed08c:	9f                   	lahf
100ed08d:	f6 c4 44             	test   ah,0x44
100ed090:	0f 8b 89 05 00 00    	jnp    0x100ed61f
100ed096:	c7 86 68 01 00 00 00 	mov    DWORD PTR [esi+0x168],0x40000000
100ed09d:	00 00 40 
100ed0a0:	e9 7a 05 00 00       	jmp    0x100ed61f
100ed0a5:	8b cf                	mov    ecx,edi
100ed0a7:	e8 84 54 ff ff       	call   0x100e2530
100ed0ac:	85 c0                	test   eax,eax
100ed0ae:	0f 85 61 04 00 00    	jne    0x100ed515
100ed0b4:	39 87 3c 25 00 00    	cmp    DWORD PTR [edi+0x253c],eax
100ed0ba:	0f 85 55 04 00 00    	jne    0x100ed515
100ed0c0:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ed0c3:	0f 57 c0             	xorps  xmm0,xmm0
100ed0c6:	0f 2f 80 60 02 00 00 	comiss xmm0,DWORD PTR [eax+0x260]
100ed0cd:	0f 82 42 04 00 00    	jb     0x100ed515
100ed0d3:	f7 80 84 01 00 00 00 	test   DWORD PTR [eax+0x184],0x800
100ed0da:	08 00 00 
100ed0dd:	0f 84 3c 05 00 00    	je     0x100ed61f
100ed0e3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ed0e8:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100ed0ec:	0f 2f 87 c4 04 00 00 	comiss xmm0,DWORD PTR [edi+0x4c4]
100ed0f3:	0f 86 26 05 00 00    	jbe    0x100ed61f
100ed0f9:	68 e4 9a 1a 10       	push   0x101a9ae4
100ed0fe:	8b cf                	mov    ecx,edi
100ed100:	e8 7b 52 ff ff       	call   0x100e2380
100ed105:	85 c0                	test   eax,eax
100ed107:	75 0e                	jne    0x100ed117
100ed109:	50                   	push   eax
100ed10a:	50                   	push   eax
100ed10b:	68 e4 9a 1a 10       	push   0x101a9ae4
100ed110:	8b cf                	mov    ecx,edi
100ed112:	e8 69 39 ff ff       	call   0x100e0a80
100ed117:	8b b7 2c 25 00 00    	mov    esi,DWORD PTR [edi+0x252c]
100ed11d:	85 f6                	test   esi,esi
100ed11f:	74 56                	je     0x100ed177
100ed121:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ed124:	ba e4 9a 1a 10       	mov    edx,0x101a9ae4
100ed129:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
100ed12f:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100ed135:	f7 d9                	neg    ecx
100ed137:	1b c9                	sbb    ecx,ecx
100ed139:	23 c8                	and    ecx,eax
100ed13b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ed140:	8b 09                	mov    ecx,DWORD PTR [ecx]
100ed142:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100ed148:	8a 01                	mov    al,BYTE PTR [ecx]
100ed14a:	3a 02                	cmp    al,BYTE PTR [edx]
100ed14c:	75 1a                	jne    0x100ed168
100ed14e:	84 c0                	test   al,al
100ed150:	74 12                	je     0x100ed164
100ed152:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100ed155:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100ed158:	75 0e                	jne    0x100ed168
100ed15a:	83 c1 02             	add    ecx,0x2
100ed15d:	83 c2 02             	add    edx,0x2
100ed160:	84 c0                	test   al,al
100ed162:	75 e4                	jne    0x100ed148
100ed164:	33 c0                	xor    eax,eax
100ed166:	eb 05                	jmp    0x100ed16d
100ed168:	1b c0                	sbb    eax,eax
100ed16a:	83 c8 01             	or     eax,0x1
100ed16d:	85 c0                	test   eax,eax
100ed16f:	74 06                	je     0x100ed177
100ed171:	89 b7 3c 25 00 00    	mov    DWORD PTR [edi+0x253c],esi
100ed177:	68 e4 9a 1a 10       	push   0x101a9ae4
100ed17c:	8b cf                	mov    ecx,edi
100ed17e:	e8 fd 51 ff ff       	call   0x100e2380
100ed183:	85 c0                	test   eax,eax
100ed185:	0f 84 fe 00 00 00    	je     0x100ed289
100ed18b:	85 f6                	test   esi,esi
100ed18d:	74 54                	je     0x100ed1e3
100ed18f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ed192:	ba e4 9a 1a 10       	mov    edx,0x101a9ae4
100ed197:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
100ed19d:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100ed1a3:	f7 d9                	neg    ecx
100ed1a5:	1b c9                	sbb    ecx,ecx
100ed1a7:	23 c8                	and    ecx,eax
100ed1a9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ed1ae:	8b 09                	mov    ecx,DWORD PTR [ecx]
100ed1b0:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100ed1b6:	8a 01                	mov    al,BYTE PTR [ecx]
100ed1b8:	3a 02                	cmp    al,BYTE PTR [edx]
100ed1ba:	75 1a                	jne    0x100ed1d6
100ed1bc:	84 c0                	test   al,al
100ed1be:	74 12                	je     0x100ed1d2
100ed1c0:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100ed1c3:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100ed1c6:	75 0e                	jne    0x100ed1d6
100ed1c8:	83 c1 02             	add    ecx,0x2
100ed1cb:	83 c2 02             	add    edx,0x2
100ed1ce:	84 c0                	test   al,al
100ed1d0:	75 e4                	jne    0x100ed1b6
100ed1d2:	33 c0                	xor    eax,eax
100ed1d4:	eb 05                	jmp    0x100ed1db
100ed1d6:	1b c0                	sbb    eax,eax
100ed1d8:	83 c8 01             	or     eax,0x1
100ed1db:	85 c0                	test   eax,eax
100ed1dd:	0f 84 a6 00 00 00    	je     0x100ed289
100ed1e3:	33 f6                	xor    esi,esi
100ed1e5:	8d 8f 14 25 00 00    	lea    ecx,[edi+0x2514]
100ed1eb:	33 d2                	xor    edx,edx
100ed1ed:	89 4c 24 18          	mov    DWORD PTR [esp+0x18],ecx
100ed1f1:	89 54 24 08          	mov    DWORD PTR [esp+0x8],edx
100ed1f5:	8b c6                	mov    eax,esi
100ed1f7:	8b 31                	mov    esi,DWORD PTR [ecx]
100ed1f9:	85 f6                	test   esi,esi
100ed1fb:	0f 84 53 00 00 00    	je     0x100ed254
100ed201:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ed204:	b9 e4 9a 1a 10       	mov    ecx,0x101a9ae4
100ed209:	8b 15 88 31 22 10    	mov    edx,DWORD PTR ds:0x10223188
100ed20f:	8b 00                	mov    eax,DWORD PTR [eax]
100ed211:	03 82 98 00 00 00    	add    eax,DWORD PTR [edx+0x98]
100ed217:	8a 10                	mov    dl,BYTE PTR [eax]
100ed219:	3a 11                	cmp    dl,BYTE PTR [ecx]
100ed21b:	75 1a                	jne    0x100ed237
100ed21d:	84 d2                	test   dl,dl
100ed21f:	74 12                	je     0x100ed233
100ed221:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100ed224:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100ed227:	75 0e                	jne    0x100ed237
100ed229:	83 c0 02             	add    eax,0x2
100ed22c:	83 c1 02             	add    ecx,0x2
100ed22f:	84 d2                	test   dl,dl
100ed231:	75 e4                	jne    0x100ed217
100ed233:	33 c0                	xor    eax,eax
100ed235:	eb 05                	jmp    0x100ed23c
100ed237:	1b c0                	sbb    eax,eax
100ed239:	83 c8 01             	or     eax,0x1
100ed23c:	85 c0                	test   eax,eax
100ed23e:	74 2f                	je     0x100ed26f
100ed240:	8b b6 64 01 00 00    	mov    esi,DWORD PTR [esi+0x164]
100ed246:	85 f6                	test   esi,esi
100ed248:	75 b7                	jne    0x100ed201
100ed24a:	8b 4c 24 18          	mov    ecx,DWORD PTR [esp+0x18]
100ed24e:	8b 54 24 08          	mov    edx,DWORD PTR [esp+0x8]
100ed252:	eb 06                	jmp    0x100ed25a
100ed254:	8b f0                	mov    esi,eax
100ed256:	85 c0                	test   eax,eax
100ed258:	75 15                	jne    0x100ed26f
100ed25a:	42                   	inc    edx
100ed25b:	83 c1 04             	add    ecx,0x4
100ed25e:	89 54 24 08          	mov    DWORD PTR [esp+0x8],edx
100ed262:	89 4c 24 18          	mov    DWORD PTR [esp+0x18],ecx
100ed266:	83 fa 06             	cmp    edx,0x6
100ed269:	7c 8a                	jl     0x100ed1f5
100ed26b:	85 f6                	test   esi,esi
100ed26d:	74 1a                	je     0x100ed289
100ed26f:	8b 06                	mov    eax,DWORD PTR [esi]
100ed271:	8b ce                	mov    ecx,esi
100ed273:	ff 90 44 01 00 00    	call   DWORD PTR [eax+0x144]
100ed279:	8b 06                	mov    eax,DWORD PTR [esi]
100ed27b:	8b ce                	mov    ecx,esi
100ed27d:	ff 90 50 01 00 00    	call   DWORD PTR [eax+0x150]
100ed283:	89 b7 2c 25 00 00    	mov    DWORD PTR [edi+0x252c],esi
100ed289:	8b 87 2c 25 00 00    	mov    eax,DWORD PTR [edi+0x252c]
100ed28f:	85 c0                	test   eax,eax
100ed291:	0f 84 88 03 00 00    	je     0x100ed61f
100ed297:	8b 70 04             	mov    esi,DWORD PTR [eax+0x4]
100ed29a:	ba e4 9a 1a 10       	mov    edx,0x101a9ae4
100ed29f:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100ed2a5:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100ed2ab:	f7 d9                	neg    ecx
100ed2ad:	1b c9                	sbb    ecx,ecx
100ed2af:	23 c8                	and    ecx,eax
100ed2b1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ed2b6:	8b 09                	mov    ecx,DWORD PTR [ecx]
100ed2b8:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100ed2be:	66 90                	xchg   ax,ax
100ed2c0:	8a 01                	mov    al,BYTE PTR [ecx]
100ed2c2:	3a 02                	cmp    al,BYTE PTR [edx]
100ed2c4:	75 1a                	jne    0x100ed2e0
100ed2c6:	84 c0                	test   al,al
100ed2c8:	74 12                	je     0x100ed2dc
100ed2ca:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100ed2cd:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100ed2d0:	75 0e                	jne    0x100ed2e0
100ed2d2:	83 c1 02             	add    ecx,0x2
100ed2d5:	83 c2 02             	add    edx,0x2
100ed2d8:	84 c0                	test   al,al
100ed2da:	75 e4                	jne    0x100ed2c0
100ed2dc:	33 c0                	xor    eax,eax
100ed2de:	eb 05                	jmp    0x100ed2e5
100ed2e0:	1b c0                	sbb    eax,eax
100ed2e2:	83 c8 01             	or     eax,0x1
100ed2e5:	85 c0                	test   eax,eax
100ed2e7:	0f 85 32 03 00 00    	jne    0x100ed61f
100ed2ed:	f3 0f 10 86 68 01 00 	movss  xmm0,DWORD PTR [esi+0x168]
100ed2f4:	00 
100ed2f5:	0f 2e 05 80 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1380
100ed2fc:	9f                   	lahf
100ed2fd:	f6 c4 44             	test   ah,0x44
100ed300:	0f 8b 19 03 00 00    	jnp    0x100ed61f
100ed306:	8b 07                	mov    eax,DWORD PTR [edi]
100ed308:	51                   	push   ecx
100ed309:	8b cf                	mov    ecx,edi
100ed30b:	c7 04 24 8d 97 6e 3e 	mov    DWORD PTR [esp],0x3e6e978d
100ed312:	ff 50 08             	call   DWORD PTR [eax+0x8]
100ed315:	c7 47 78 f0 7a 0e 10 	mov    DWORD PTR [edi+0x78],0x100e7af0
100ed31c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ed321:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100ed325:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100ed32c:	10 
100ed32d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ed330:	83 c0 74             	add    eax,0x74
100ed333:	50                   	push   eax
100ed334:	f3 0f 11 87 c4 04 00 	movss  DWORD PTR [edi+0x4c4],xmm0
100ed33b:	00 
100ed33c:	e8 df bf 02 00       	call   0x10119320
100ed341:	8b 07                	mov    eax,DWORD PTR [edi]
100ed343:	8d 4c 24 10          	lea    ecx,[esp+0x10]
100ed347:	83 c4 04             	add    esp,0x4
100ed34a:	51                   	push   ecx
100ed34b:	8b cf                	mov    ecx,edi
100ed34d:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
100ed353:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ed358:	f3 0f 10 1d 28 97 1a 	movss  xmm3,DWORD PTR ds:0x101a9728
100ed35f:	10 
100ed360:	f3 0f 10 48 2c       	movss  xmm1,DWORD PTR [eax+0x2c]
100ed365:	f3 0f 10 50 30       	movss  xmm2,DWORD PTR [eax+0x30]
100ed36a:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
100ed36f:	8d 44 24 38          	lea    eax,[esp+0x38]
100ed373:	f3 0f 59 c3          	mulss  xmm0,xmm3
100ed377:	50                   	push   eax
100ed378:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ed37b:	f3 0f 59 cb          	mulss  xmm1,xmm3
100ed37f:	f3 0f 58 44 24 10    	addss  xmm0,DWORD PTR [esp+0x10]
100ed385:	f3 0f 59 d3          	mulss  xmm2,xmm3
100ed389:	f3 0f 58 4c 24 14    	addss  xmm1,DWORD PTR [esp+0x14]
100ed38f:	f3 0f 58 54 24 18    	addss  xmm2,DWORD PTR [esp+0x18]
100ed395:	f3 0f 11 44 24 20    	movss  DWORD PTR [esp+0x20],xmm0
100ed39b:	f3 0f 11 4c 24 24    	movss  DWORD PTR [esp+0x24],xmm1
100ed3a1:	f3 0f 11 54 24 28    	movss  DWORD PTR [esp+0x28],xmm2
100ed3a7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ed3ad:	8d 44 24 24          	lea    eax,[esp+0x24]
100ed3b1:	6a 00                	push   0x0
100ed3b3:	50                   	push   eax
100ed3b4:	8d 44 24 1c          	lea    eax,[esp+0x1c]
100ed3b8:	50                   	push   eax
100ed3b9:	e8 42 d4 02 00       	call   0x1011a800
100ed3be:	83 c4 08             	add    esp,0x8
100ed3c1:	8b cf                	mov    ecx,edi
100ed3c3:	c7 44 24 08 00 00 40 	mov    DWORD PTR [esp+0x8],0x40400000
100ed3ca:	40 
100ed3cb:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
100ed3d2:	3f 
100ed3d3:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100ed3da:	e8 d1 bd 00 00       	call   0x100f91b0
100ed3df:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ed3e2:	6a 64                	push   0x64
100ed3e4:	6a 00                	push   0x0
100ed3e6:	83 ec 08             	sub    esp,0x8
100ed3e9:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100ed3f0:	3f 
100ed3f1:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100ed3f8:	68 30 8b 1a 10       	push   0x101a8b30
100ed3fd:	6a 00                	push   0x0
100ed3ff:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ed405:	e8 e6 f5 00 00       	call   0x100fc9f0
100ed40a:	8b b7 2c 25 00 00    	mov    esi,DWORD PTR [edi+0x252c]
100ed410:	83 c4 1c             	add    esp,0x1c
100ed413:	85 f6                	test   esi,esi
100ed415:	0f 84 04 02 00 00    	je     0x100ed61f
100ed41b:	8b 76 04             	mov    esi,DWORD PTR [esi+0x4]
100ed41e:	ba e4 9a 1a 10       	mov    edx,0x101a9ae4
100ed423:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100ed42a:	10 
100ed42b:	0f 2f 44 24 48       	comiss xmm0,DWORD PTR [esp+0x48]
100ed430:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100ed436:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100ed43c:	0f 86 68 00 00 00    	jbe    0x100ed4aa
100ed442:	f7 d9                	neg    ecx
100ed444:	1b c9                	sbb    ecx,ecx
100ed446:	23 c8                	and    ecx,eax
100ed448:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ed44d:	8b 09                	mov    ecx,DWORD PTR [ecx]
100ed44f:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100ed455:	8a 01                	mov    al,BYTE PTR [ecx]
100ed457:	3a 02                	cmp    al,BYTE PTR [edx]
100ed459:	75 1a                	jne    0x100ed475
100ed45b:	84 c0                	test   al,al
100ed45d:	74 12                	je     0x100ed471
100ed45f:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100ed462:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100ed465:	75 0e                	jne    0x100ed475
100ed467:	83 c1 02             	add    ecx,0x2
100ed46a:	83 c2 02             	add    edx,0x2
100ed46d:	84 c0                	test   al,al
100ed46f:	75 e4                	jne    0x100ed455
100ed471:	33 c0                	xor    eax,eax
100ed473:	eb 05                	jmp    0x100ed47a
100ed475:	1b c0                	sbb    eax,eax
100ed477:	83 c8 01             	or     eax,0x1
100ed47a:	85 c0                	test   eax,eax
100ed47c:	0f 85 9d 01 00 00    	jne    0x100ed61f
100ed482:	f3 0f 10 86 68 01 00 	movss  xmm0,DWORD PTR [esi+0x168]
100ed489:	00 
100ed48a:	0f 2e 05 b8 1e 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1eb8
100ed491:	9f                   	lahf
100ed492:	f6 c4 44             	test   ah,0x44
100ed495:	0f 8b 84 01 00 00    	jnp    0x100ed61f
100ed49b:	c7 86 68 01 00 00 00 	mov    DWORD PTR [esi+0x168],0x41200000
100ed4a2:	00 20 41 
100ed4a5:	e9 75 01 00 00       	jmp    0x100ed61f
100ed4aa:	f7 d9                	neg    ecx
100ed4ac:	1b c9                	sbb    ecx,ecx
100ed4ae:	23 c8                	and    ecx,eax
100ed4b0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ed4b5:	8b 09                	mov    ecx,DWORD PTR [ecx]
100ed4b7:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100ed4bd:	0f 1f 00             	nop    DWORD PTR [eax]
100ed4c0:	8a 01                	mov    al,BYTE PTR [ecx]
100ed4c2:	3a 02                	cmp    al,BYTE PTR [edx]
100ed4c4:	75 1a                	jne    0x100ed4e0
100ed4c6:	84 c0                	test   al,al
100ed4c8:	74 12                	je     0x100ed4dc
100ed4ca:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100ed4cd:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100ed4d0:	75 0e                	jne    0x100ed4e0
100ed4d2:	83 c1 02             	add    ecx,0x2
100ed4d5:	83 c2 02             	add    edx,0x2
100ed4d8:	84 c0                	test   al,al
100ed4da:	75 e4                	jne    0x100ed4c0
100ed4dc:	33 c0                	xor    eax,eax
100ed4de:	eb 05                	jmp    0x100ed4e5
100ed4e0:	1b c0                	sbb    eax,eax
100ed4e2:	83 c8 01             	or     eax,0x1
100ed4e5:	85 c0                	test   eax,eax
100ed4e7:	0f 85 32 01 00 00    	jne    0x100ed61f
100ed4ed:	f3 0f 10 86 68 01 00 	movss  xmm0,DWORD PTR [esi+0x168]
100ed4f4:	00 
100ed4f5:	0f 2e 05 24 97 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a9724
100ed4fc:	9f                   	lahf
100ed4fd:	f6 c4 44             	test   ah,0x44
100ed500:	0f 8b 19 01 00 00    	jnp    0x100ed61f
100ed506:	c7 86 68 01 00 00 00 	mov    DWORD PTR [esi+0x168],0x41300000
100ed50d:	00 30 41 
100ed510:	e9 0a 01 00 00       	jmp    0x100ed61f
100ed515:	8b b7 2c 25 00 00    	mov    esi,DWORD PTR [edi+0x252c]
100ed51b:	85 f6                	test   esi,esi
100ed51d:	0f 84 fc 00 00 00    	je     0x100ed61f
100ed523:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ed526:	ba e4 9a 1a 10       	mov    edx,0x101a9ae4
100ed52b:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
100ed531:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100ed537:	f7 d9                	neg    ecx
100ed539:	1b c9                	sbb    ecx,ecx
100ed53b:	23 c8                	and    ecx,eax
100ed53d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ed542:	8b 09                	mov    ecx,DWORD PTR [ecx]
100ed544:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100ed54a:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
100ed550:	8a 01                	mov    al,BYTE PTR [ecx]
100ed552:	3a 02                	cmp    al,BYTE PTR [edx]
100ed554:	75 1a                	jne    0x100ed570
100ed556:	84 c0                	test   al,al
100ed558:	74 12                	je     0x100ed56c
100ed55a:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100ed55d:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100ed560:	75 0e                	jne    0x100ed570
100ed562:	83 c1 02             	add    ecx,0x2
100ed565:	83 c2 02             	add    edx,0x2
100ed568:	84 c0                	test   al,al
100ed56a:	75 e4                	jne    0x100ed550
100ed56c:	33 c0                	xor    eax,eax
100ed56e:	eb 05                	jmp    0x100ed575
100ed570:	1b c0                	sbb    eax,eax
100ed572:	83 c8 01             	or     eax,0x1
100ed575:	85 c0                	test   eax,eax
100ed577:	0f 85 a2 00 00 00    	jne    0x100ed61f
100ed57d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ed580:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
100ed587:	00 
100ed588:	0f 2e 05 ec 1e 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1eec
100ed58f:	9f                   	lahf
100ed590:	f6 c4 44             	test   ah,0x44
100ed593:	0f 8b 86 00 00 00    	jnp    0x100ed61f
100ed599:	0f 2e 05 a0 1e 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1ea0
100ed5a0:	9f                   	lahf
100ed5a1:	f6 c4 44             	test   ah,0x44
100ed5a4:	7b 11                	jnp    0x100ed5b7
100ed5a6:	0f 2e 05 24 97 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a9724
100ed5ad:	9f                   	lahf
100ed5ae:	f6 c4 44             	test   ah,0x44
100ed5b1:	0f 8b 68 00 00 00    	jnp    0x100ed61f
100ed5b7:	8b 06                	mov    eax,DWORD PTR [esi]
100ed5b9:	8b ce                	mov    ecx,esi
100ed5bb:	ff 90 4c 01 00 00    	call   DWORD PTR [eax+0x14c]
100ed5c1:	8b b7 3c 25 00 00    	mov    esi,DWORD PTR [edi+0x253c]
100ed5c7:	c7 87 2c 25 00 00 00 	mov    DWORD PTR [edi+0x252c],0x0
100ed5ce:	00 00 00 
100ed5d1:	85 f6                	test   esi,esi
100ed5d3:	74 4a                	je     0x100ed61f
100ed5d5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ed5d8:	8b cf                	mov    ecx,edi
100ed5da:	8b 10                	mov    edx,DWORD PTR [eax]
100ed5dc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ed5e1:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
100ed5e7:	52                   	push   edx
100ed5e8:	e8 93 4d ff ff       	call   0x100e2380
100ed5ed:	85 c0                	test   eax,eax
100ed5ef:	74 2e                	je     0x100ed61f
100ed5f1:	8b 06                	mov    eax,DWORD PTR [esi]
100ed5f3:	8b ce                	mov    ecx,esi
100ed5f5:	ff 90 44 01 00 00    	call   DWORD PTR [eax+0x144]
100ed5fb:	8b 8f 3c 25 00 00    	mov    ecx,DWORD PTR [edi+0x253c]
100ed601:	8b 01                	mov    eax,DWORD PTR [ecx]
100ed603:	ff 90 50 01 00 00    	call   DWORD PTR [eax+0x150]
100ed609:	8b 87 3c 25 00 00    	mov    eax,DWORD PTR [edi+0x253c]
100ed60f:	c7 87 3c 25 00 00 00 	mov    DWORD PTR [edi+0x253c],0x0
100ed616:	00 00 00 
100ed619:	89 87 2c 25 00 00    	mov    DWORD PTR [edi+0x252c],eax
