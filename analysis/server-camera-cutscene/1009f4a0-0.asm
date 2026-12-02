
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009f4a0 <.text+0x9e4a0>:
1009f4a0:	55                   	push   ebp
1009f4a1:	8b ec                	mov    ebp,esp
1009f4a3:	51                   	push   ecx
1009f4a4:	57                   	push   edi
1009f4a5:	8b f9                	mov    edi,ecx
1009f4a7:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009f4aa:	8b 80 9c 01 00 00    	mov    eax,DWORD PTR [eax+0x19c]
1009f4b0:	85 c0                	test   eax,eax
1009f4b2:	0f 84 e6 05 00 00    	je     0x1009fa9e
1009f4b8:	56                   	push   esi
1009f4b9:	8b 70 7c             	mov    esi,DWORD PTR [eax+0x7c]
1009f4bc:	85 f6                	test   esi,esi
1009f4be:	0f 84 d9 05 00 00    	je     0x1009fa9d
1009f4c4:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1009f4ca:	53                   	push   ebx
1009f4cb:	32 db                	xor    bl,bl
1009f4cd:	85 c9                	test   ecx,ecx
1009f4cf:	74 1d                	je     0x1009f4ee
1009f4d1:	8b 01                	mov    eax,DWORD PTR [ecx]
1009f4d3:	ff 50 20             	call   DWORD PTR [eax+0x20]
1009f4d6:	85 c0                	test   eax,eax
1009f4d8:	74 14                	je     0x1009f4ee
1009f4da:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009f4dd:	b9 01 00 00 00       	mov    ecx,0x1
1009f4e2:	0f b6 db             	movzx  ebx,bl
1009f4e5:	39 88 54 02 00 00    	cmp    DWORD PTR [eax+0x254],ecx
1009f4eb:	0f 45 d9             	cmovne ebx,ecx
1009f4ee:	ff 76 04             	push   DWORD PTR [esi+0x4]
1009f4f1:	e8 ea 30 f7 ff       	call   0x100125e0
1009f4f6:	8b c8                	mov    ecx,eax
1009f4f8:	83 c4 04             	add    esp,0x4
1009f4fb:	89 4d fc             	mov    DWORD PTR [ebp-0x4],ecx
1009f4fe:	85 c9                	test   ecx,ecx
1009f500:	0f 84 96 05 00 00    	je     0x1009fa9c
1009f506:	83 b9 ac 05 00 00 00 	cmp    DWORD PTR [ecx+0x5ac],0x0
1009f50d:	0f 84 89 05 00 00    	je     0x1009fa9c
1009f513:	8b b7 f0 03 00 00    	mov    esi,DWORD PTR [edi+0x3f0]
1009f519:	3b b7 ec 03 00 00    	cmp    esi,DWORD PTR [edi+0x3ec]
1009f51f:	0f 8e b0 02 00 00    	jle    0x1009f7d5
1009f525:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009f528:	f6 80 a4 01 00 00 10 	test   BYTE PTR [eax+0x1a4],0x10
1009f52f:	0f 84 4f 01 00 00    	je     0x1009f684
1009f535:	84 db                	test   bl,bl
1009f537:	0f 84 84 01 00 00    	je     0x1009f6c1
1009f53d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009f542:	bb 01 00 00 00       	mov    ebx,0x1
1009f547:	39 98 90 00 00 00    	cmp    DWORD PTR [eax+0x90],ebx
1009f54d:	0f 8c 31 01 00 00    	jl     0x1009f684
1009f553:	53                   	push   ebx
1009f554:	e8 27 a1 07 00       	call   0x10119680
1009f559:	8b f0                	mov    esi,eax
1009f55b:	83 c4 04             	add    esp,0x4
1009f55e:	85 f6                	test   esi,esi
1009f560:	0f 84 0c 01 00 00    	je     0x1009f672
1009f566:	6a 00                	push   0x0
1009f568:	8d 8e 88 03 00 00    	lea    ecx,[esi+0x388]
1009f56e:	c7 86 ac 05 00 00 00 	mov    DWORD PTR [esi+0x5ac],0x0
1009f575:	00 00 00 
1009f578:	e8 c3 81 f7 ff       	call   0x10017740
1009f57d:	83 a6 00 25 00 00 fe 	and    DWORD PTR [esi+0x2500],0xfffffffe
1009f584:	c6 86 c8 03 00 00 00 	mov    BYTE PTR [esi+0x3c8],0x0
1009f58b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009f58e:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
1009f595:	74 0c                	je     0x1009f5a3
1009f597:	6a 01                	push   0x1
1009f599:	8b ce                	mov    ecx,esi
1009f59b:	e8 50 fa 03 00       	call   0x100deff0
1009f5a0:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009f5a3:	f6 80 a4 01 00 00 02 	test   BYTE PTR [eax+0x1a4],0x2
1009f5aa:	74 0a                	je     0x1009f5b6
1009f5ac:	83 a6 00 25 00 00 f7 	and    DWORD PTR [esi+0x2500],0xfffffff7
1009f5b3:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009f5b6:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
1009f5bd:	74 0d                	je     0x1009f5cc
1009f5bf:	c7 86 b4 1e 00 00 00 	mov    DWORD PTR [esi+0x1eb4],0x0
1009f5c6:	00 00 00 
1009f5c9:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009f5cc:	f6 80 a4 01 00 00 40 	test   BYTE PTR [eax+0x1a4],0x40
1009f5d3:	74 07                	je     0x1009f5dc
1009f5d5:	83 a6 00 25 00 00 ef 	and    DWORD PTR [esi+0x2500],0xffffffef
1009f5dc:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009f5df:	81 a0 a8 01 00 00 7f 	and    DWORD PTR [eax+0x1a8],0xffffff7f
1009f5e6:	ff ff ff 
1009f5e9:	ff b6 ac 05 00 00    	push   DWORD PTR [esi+0x5ac]
1009f5ef:	e8 0c a3 07 00       	call   0x10119900
1009f5f4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009f5f7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1009f5fd:	6a 00                	push   0x0
1009f5ff:	ff 35 4c 66 22 10    	push   DWORD PTR ds:0x1022664c
1009f605:	6a 01                	push   0x1
1009f607:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1009f60d:	6a 00                	push   0x0
1009f60f:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1009f615:	6a 00                	push   0x0
1009f617:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1009f61d:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1009f623:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009f626:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1009f62c:	6a 00                	push   0x0
1009f62e:	ff 35 cc 65 22 10    	push   DWORD PTR ds:0x102265cc
1009f634:	6a 01                	push   0x1
1009f636:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1009f63c:	83 c4 28             	add    esp,0x28
1009f63f:	c7 04 24 00 00 48 42 	mov    DWORD PTR [esp],0x42480000
1009f646:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1009f64c:	6a 00                	push   0x0
1009f64e:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1009f654:	6a 00                	push   0x0
1009f656:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1009f65c:	83 c4 0c             	add    esp,0xc
1009f65f:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1009f665:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009f668:	c7 80 74 02 00 00 00 	mov    DWORD PTR [eax+0x274],0x42b40000
1009f66f:	00 b4 42 
1009f672:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009f677:	43                   	inc    ebx
1009f678:	3b 98 90 00 00 00    	cmp    ebx,DWORD PTR [eax+0x90]
1009f67e:	0f 8e cf fe ff ff    	jle    0x1009f553
1009f684:	8b 5d fc             	mov    ebx,DWORD PTR [ebp-0x4]
1009f687:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009f68a:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
1009f690:	85 c9                	test   ecx,ecx
1009f692:	0f 84 04 04 00 00    	je     0x1009fa9c
1009f698:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009f69d:	51                   	push   ecx
1009f69e:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1009f6a5:	6a 03                	push   0x3
1009f6a7:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009f6ad:	53                   	push   ebx
1009f6ae:	03 c1                	add    eax,ecx
1009f6b0:	53                   	push   ebx
1009f6b1:	50                   	push   eax
1009f6b2:	e8 39 29 06 00       	call   0x10101ff0
1009f6b7:	83 c4 14             	add    esp,0x14
1009f6ba:	5b                   	pop    ebx
1009f6bb:	5e                   	pop    esi
1009f6bc:	5f                   	pop    edi
1009f6bd:	8b e5                	mov    esp,ebp
1009f6bf:	5d                   	pop    ebp
1009f6c0:	c3                   	ret
1009f6c1:	8b 5d fc             	mov    ebx,DWORD PTR [ebp-0x4]
1009f6c4:	6a 00                	push   0x0
1009f6c6:	8d 8b 88 03 00 00    	lea    ecx,[ebx+0x388]
1009f6cc:	c7 83 ac 05 00 00 00 	mov    DWORD PTR [ebx+0x5ac],0x0
1009f6d3:	00 00 00 
1009f6d6:	e8 65 80 f7 ff       	call   0x10017740
1009f6db:	83 a3 00 25 00 00 fe 	and    DWORD PTR [ebx+0x2500],0xfffffffe
1009f6e2:	c6 83 c8 03 00 00 00 	mov    BYTE PTR [ebx+0x3c8],0x0
1009f6e9:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009f6ec:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
1009f6f3:	74 0c                	je     0x1009f701
1009f6f5:	6a 01                	push   0x1
1009f6f7:	8b cb                	mov    ecx,ebx
1009f6f9:	e8 f2 f8 03 00       	call   0x100deff0
1009f6fe:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009f701:	f6 80 a4 01 00 00 02 	test   BYTE PTR [eax+0x1a4],0x2
1009f708:	74 0a                	je     0x1009f714
1009f70a:	83 a3 00 25 00 00 f7 	and    DWORD PTR [ebx+0x2500],0xfffffff7
1009f711:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009f714:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
1009f71b:	74 0a                	je     0x1009f727
1009f71d:	c7 83 b4 1e 00 00 00 	mov    DWORD PTR [ebx+0x1eb4],0x0
1009f724:	00 00 00 
1009f727:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1009f72a:	81 a0 a8 01 00 00 7f 	and    DWORD PTR [eax+0x1a8],0xffffff7f
1009f731:	ff ff ff 
1009f734:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009f737:	f6 80 a4 01 00 00 40 	test   BYTE PTR [eax+0x1a4],0x40
1009f73e:	74 07                	je     0x1009f747
1009f740:	83 a3 00 25 00 00 ef 	and    DWORD PTR [ebx+0x2500],0xffffffef
1009f747:	ff b3 ac 05 00 00    	push   DWORD PTR [ebx+0x5ac]
1009f74d:	e8 ae a1 07 00       	call   0x10119900
1009f752:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1009f755:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1009f75b:	6a 00                	push   0x0
1009f75d:	ff 35 4c 66 22 10    	push   DWORD PTR ds:0x1022664c
1009f763:	6a 01                	push   0x1
1009f765:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1009f76b:	6a 00                	push   0x0
1009f76d:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1009f773:	6a 00                	push   0x0
1009f775:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1009f77b:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1009f781:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1009f784:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1009f78a:	6a 00                	push   0x0
1009f78c:	ff 35 cc 65 22 10    	push   DWORD PTR ds:0x102265cc
1009f792:	6a 01                	push   0x1
1009f794:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1009f79a:	83 c4 28             	add    esp,0x28
1009f79d:	c7 04 24 00 00 48 42 	mov    DWORD PTR [esp],0x42480000
1009f7a4:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1009f7aa:	6a 00                	push   0x0
1009f7ac:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1009f7b2:	6a 00                	push   0x0
1009f7b4:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1009f7ba:	83 c4 0c             	add    esp,0xc
1009f7bd:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1009f7c3:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1009f7c6:	c7 80 74 02 00 00 00 	mov    DWORD PTR [eax+0x274],0x42b40000
1009f7cd:	00 b4 42 
1009f7d0:	e9 b2 fe ff ff       	jmp    0x1009f687
1009f7d5:	84 db                	test   bl,bl
1009f7d7:	0f 84 4e 01 00 00    	je     0x1009f92b
1009f7dd:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
1009f7e3:	bb 01 00 00 00       	mov    ebx,0x1
1009f7e8:	39 99 90 00 00 00    	cmp    DWORD PTR [ecx+0x90],ebx
1009f7ee:	0f 8c 21 01 00 00    	jl     0x1009f915
1009f7f4:	53                   	push   ebx
1009f7f5:	e8 86 9e 07 00       	call   0x10119680
1009f7fa:	8b f0                	mov    esi,eax
1009f7fc:	83 c4 04             	add    esp,0x4
1009f7ff:	85 f6                	test   esi,esi
1009f801:	0f 84 e9 00 00 00    	je     0x1009f8f0
1009f807:	83 be ac 05 00 00 00 	cmp    DWORD PTR [esi+0x5ac],0x0
1009f80e:	0f 84 dc 00 00 00    	je     0x1009f8f0
1009f814:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009f817:	0f 57 c9             	xorps  xmm1,xmm1
1009f81a:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
1009f81d:	f3 0f 10 80 68 02 00 	movss  xmm0,DWORD PTR [eax+0x268]
1009f824:	00 
1009f825:	0f 2e c1             	ucomiss xmm0,xmm1
1009f828:	9f                   	lahf
1009f829:	f6 c4 44             	test   ah,0x44
1009f82c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009f831:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009f837:	7b 2b                	jnp    0x1009f864
1009f839:	03 82 b8 00 00 00    	add    eax,DWORD PTR [edx+0xb8]
1009f83f:	b9 d0 7e 1c 10       	mov    ecx,0x101c7ed0
1009f844:	8a 10                	mov    dl,BYTE PTR [eax]
1009f846:	3a 11                	cmp    dl,BYTE PTR [ecx]
1009f848:	75 46                	jne    0x1009f890
1009f84a:	84 d2                	test   dl,dl
1009f84c:	74 3e                	je     0x1009f88c
1009f84e:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1009f851:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1009f854:	75 3a                	jne    0x1009f890
1009f856:	83 c0 02             	add    eax,0x2
1009f859:	83 c1 02             	add    ecx,0x2
1009f85c:	84 d2                	test   dl,dl
1009f85e:	75 e4                	jne    0x1009f844
1009f860:	33 c0                	xor    eax,eax
1009f862:	eb 31                	jmp    0x1009f895
1009f864:	03 82 b8 00 00 00    	add    eax,DWORD PTR [edx+0xb8]
1009f86a:	b9 f0 7e 1c 10       	mov    ecx,0x101c7ef0
1009f86f:	90                   	nop
1009f870:	8a 10                	mov    dl,BYTE PTR [eax]
1009f872:	3a 11                	cmp    dl,BYTE PTR [ecx]
1009f874:	75 1a                	jne    0x1009f890
1009f876:	84 d2                	test   dl,dl
1009f878:	74 12                	je     0x1009f88c
1009f87a:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1009f87d:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1009f880:	75 0e                	jne    0x1009f890
1009f882:	83 c0 02             	add    eax,0x2
1009f885:	83 c1 02             	add    ecx,0x2
1009f888:	84 d2                	test   dl,dl
1009f88a:	75 e4                	jne    0x1009f870
1009f88c:	33 c0                	xor    eax,eax
1009f88e:	eb 05                	jmp    0x1009f895
1009f890:	1b c0                	sbb    eax,eax
1009f892:	83 c8 01             	or     eax,0x1
1009f895:	85 c0                	test   eax,eax
1009f897:	75 24                	jne    0x1009f8bd
1009f899:	83 bf f0 03 00 00 01 	cmp    DWORD PTR [edi+0x3f0],0x1
1009f8a0:	7e 1b                	jle    0x1009f8bd
1009f8a2:	8b 86 ac 05 00 00    	mov    eax,DWORD PTR [esi+0x5ac]
1009f8a8:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1009f8ab:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1009f8b0:	f3 0f 58 05 bc fe 1a 	addss  xmm0,DWORD PTR ds:0x101afebc
1009f8b7:	10 
1009f8b8:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
1009f8bd:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1009f8c3:	85 c9                	test   ecx,ecx
1009f8c5:	74 05                	je     0x1009f8cc
1009f8c7:	8b 01                	mov    eax,DWORD PTR [ecx]
1009f8c9:	ff 50 20             	call   DWORD PTR [eax+0x20]
1009f8cc:	8b 87 f0 03 00 00    	mov    eax,DWORD PTR [edi+0x3f0]
1009f8d2:	8b 8c 87 68 03 00 00 	mov    ecx,DWORD PTR [edi+eax*4+0x368]
1009f8d9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009f8de:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1009f8e4:	51                   	push   ecx
1009f8e5:	8b 8e ac 05 00 00    	mov    ecx,DWORD PTR [esi+0x5ac]
1009f8eb:	e8 d0 27 02 00       	call   0x100c20c0
1009f8f0:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
1009f8f6:	43                   	inc    ebx
1009f8f7:	3b 99 90 00 00 00    	cmp    ebx,DWORD PTR [ecx+0x90]
1009f8fd:	0f 8e f1 fe ff ff    	jle    0x1009f7f4
1009f903:	8b b7 f0 03 00 00    	mov    esi,DWORD PTR [edi+0x3f0]
1009f909:	3b b7 ec 03 00 00    	cmp    esi,DWORD PTR [edi+0x3ec]
1009f90f:	0f 8f 81 01 00 00    	jg     0x1009fa96
1009f915:	8b 84 b7 68 03 00 00 	mov    eax,DWORD PTR [edi+esi*4+0x368]
1009f91c:	03 81 98 00 00 00    	add    eax,DWORD PTR [ecx+0x98]
1009f922:	8b 75 fc             	mov    esi,DWORD PTR [ebp-0x4]
1009f925:	50                   	push   eax
1009f926:	e9 0c 01 00 00       	jmp    0x1009fa37
1009f92b:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1009f92e:	0f 57 c9             	xorps  xmm1,xmm1
1009f931:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
1009f934:	f3 0f 10 80 68 02 00 	movss  xmm0,DWORD PTR [eax+0x268]
1009f93b:	00 
1009f93c:	0f 2e c1             	ucomiss xmm0,xmm1
1009f93f:	9f                   	lahf
1009f940:	f6 c4 44             	test   ah,0x44
1009f943:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009f948:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009f94e:	7b 5e                	jnp    0x1009f9ae
1009f950:	03 82 b8 00 00 00    	add    eax,DWORD PTR [edx+0xb8]
1009f956:	b9 d0 7e 1c 10       	mov    ecx,0x101c7ed0
1009f95b:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
1009f960:	8a 10                	mov    dl,BYTE PTR [eax]
1009f962:	3a 11                	cmp    dl,BYTE PTR [ecx]
1009f964:	75 1a                	jne    0x1009f980
1009f966:	84 d2                	test   dl,dl
1009f968:	74 12                	je     0x1009f97c
1009f96a:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1009f96d:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1009f970:	75 0e                	jne    0x1009f980
1009f972:	83 c0 02             	add    eax,0x2
1009f975:	83 c1 02             	add    ecx,0x2
1009f978:	84 d2                	test   dl,dl
1009f97a:	75 e4                	jne    0x1009f960
1009f97c:	33 c0                	xor    eax,eax
1009f97e:	eb 05                	jmp    0x1009f985
1009f980:	1b c0                	sbb    eax,eax
1009f982:	83 c8 01             	or     eax,0x1
1009f985:	85 c0                	test   eax,eax
1009f987:	75 57                	jne    0x1009f9e0
1009f989:	83 fe 01             	cmp    esi,0x1
1009f98c:	8b 75 fc             	mov    esi,DWORD PTR [ebp-0x4]
1009f98f:	7e 52                	jle    0x1009f9e3
1009f991:	8b 86 ac 05 00 00    	mov    eax,DWORD PTR [esi+0x5ac]
1009f997:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1009f99a:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1009f99f:	f3 0f 58 05 bc fe 1a 	addss  xmm0,DWORD PTR ds:0x101afebc
1009f9a6:	10 
1009f9a7:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
1009f9ac:	eb 35                	jmp    0x1009f9e3
1009f9ae:	03 82 b8 00 00 00    	add    eax,DWORD PTR [edx+0xb8]
1009f9b4:	b9 f0 7e 1c 10       	mov    ecx,0x101c7ef0
1009f9b9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
1009f9c0:	8a 10                	mov    dl,BYTE PTR [eax]
1009f9c2:	3a 11                	cmp    dl,BYTE PTR [ecx]
1009f9c4:	75 ba                	jne    0x1009f980
1009f9c6:	84 d2                	test   dl,dl
1009f9c8:	74 b2                	je     0x1009f97c
1009f9ca:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1009f9cd:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1009f9d0:	75 ae                	jne    0x1009f980
1009f9d2:	83 c0 02             	add    eax,0x2
1009f9d5:	83 c1 02             	add    ecx,0x2
1009f9d8:	84 d2                	test   dl,dl
1009f9da:	75 e4                	jne    0x1009f9c0
1009f9dc:	33 c0                	xor    eax,eax
1009f9de:	eb a5                	jmp    0x1009f985
1009f9e0:	8b 75 fc             	mov    esi,DWORD PTR [ebp-0x4]
1009f9e3:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1009f9e9:	85 c9                	test   ecx,ecx
1009f9eb:	74 05                	je     0x1009f9f2
1009f9ed:	8b 01                	mov    eax,DWORD PTR [ecx]
1009f9ef:	ff 50 20             	call   DWORD PTR [eax+0x20]
1009f9f2:	8b 87 f0 03 00 00    	mov    eax,DWORD PTR [edi+0x3f0]
1009f9f8:	8b 8c 87 68 03 00 00 	mov    ecx,DWORD PTR [edi+eax*4+0x368]
1009f9ff:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009fa04:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1009fa0a:	51                   	push   ecx
1009fa0b:	8b 8e ac 05 00 00    	mov    ecx,DWORD PTR [esi+0x5ac]
1009fa11:	e8 aa 26 02 00       	call   0x100c20c0
1009fa16:	8b 8f f0 03 00 00    	mov    ecx,DWORD PTR [edi+0x3f0]
1009fa1c:	3b 8f ec 03 00 00    	cmp    ecx,DWORD PTR [edi+0x3ec]
1009fa22:	7f 72                	jg     0x1009fa96
1009fa24:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009fa29:	8b 8c 8f 68 03 00 00 	mov    ecx,DWORD PTR [edi+ecx*4+0x368]
1009fa30:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1009fa36:	51                   	push   ecx
1009fa37:	8b 86 ac 05 00 00    	mov    eax,DWORD PTR [esi+0x5ac]
1009fa3d:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1009fa40:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1009fa46:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1009fa4c:	83 c4 04             	add    esp,0x4
1009fa4f:	50                   	push   eax
1009fa50:	e8 8b f9 f6 ff       	call   0x1000f3e0
1009fa55:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1009fa58:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1009fa5d:	83 c4 08             	add    esp,0x8
1009fa60:	0f 57 c9             	xorps  xmm1,xmm1
1009fa63:	0f 2e c1             	ucomiss xmm0,xmm1
1009fa66:	9f                   	lahf
1009fa67:	f6 c4 44             	test   ah,0x44
1009fa6a:	7b 1a                	jnp    0x1009fa86
1009fa6c:	8b 07                	mov    eax,DWORD PTR [edi]
1009fa6e:	51                   	push   ecx
1009fa6f:	8b cf                	mov    ecx,edi
1009fa71:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1009fa76:	ff 50 08             	call   DWORD PTR [eax+0x8]
1009fa79:	ff 87 f0 03 00 00    	inc    DWORD PTR [edi+0x3f0]
1009fa7f:	5b                   	pop    ebx
1009fa80:	5e                   	pop    esi
1009fa81:	5f                   	pop    edi
1009fa82:	8b e5                	mov    esp,ebp
1009fa84:	5d                   	pop    ebp
1009fa85:	c3                   	ret
1009fa86:	68 20 a1 1a 10       	push   0x101aa120
1009fa8b:	6a 01                	push   0x1
1009fa8d:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1009fa93:	83 c4 08             	add    esp,0x8
1009fa96:	ff 87 f0 03 00 00    	inc    DWORD PTR [edi+0x3f0]
1009fa9c:	5b                   	pop    ebx
1009fa9d:	5e                   	pop    esi
1009fa9e:	5f                   	pop    edi
1009fa9f:	8b e5                	mov    esp,ebp
1009faa1:	5d                   	pop    ebp
1009faa2:	c3                   	ret
