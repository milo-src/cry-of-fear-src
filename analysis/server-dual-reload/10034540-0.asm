
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10034540 <.text+0x33540>:
10034540:	55                   	push   ebp
10034541:	8b ec                	mov    ebp,esp
10034543:	81 ec 08 01 00 00    	sub    esp,0x108
10034549:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
1003454e:	33 c5                	xor    eax,ebp
10034550:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10034553:	56                   	push   esi
10034554:	8d 85 f8 fe ff ff    	lea    eax,[ebp-0x108]
1003455a:	8b f1                	mov    esi,ecx
1003455c:	50                   	push   eax
1003455d:	e8 de b9 0a 00       	call   0x100dff40
10034562:	8d 85 f8 fe ff ff    	lea    eax,[ebp-0x108]
10034568:	68 88 df 1a 10       	push   0x101adf88
1003456d:	50                   	push   eax
1003456e:	e8 7d b0 10 00       	call   0x1013f5f0
10034573:	83 c4 0c             	add    esp,0xc
10034576:	85 c0                	test   eax,eax
10034578:	0f 84 c1 05 00 00    	je     0x10034b3f
1003457e:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10034584:	83 f8 01             	cmp    eax,0x1
10034587:	0f 84 b2 05 00 00    	je     0x10034b3f
1003458d:	83 f8 02             	cmp    eax,0x2
10034590:	0f 8f a9 05 00 00    	jg     0x10034b3f
10034596:	a1 d0 19 21 10       	mov    eax,ds:0x102119d0
1003459b:	83 f8 01             	cmp    eax,0x1
1003459e:	0f 84 9b 05 00 00    	je     0x10034b3f
100345a4:	83 f8 02             	cmp    eax,0x2
100345a7:	0f 8f 92 05 00 00    	jg     0x10034b3f
100345ad:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100345b2:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
100345b9:	00 
100345ba:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
100345be:	0f 2f c1             	comiss xmm0,xmm1
100345c1:	0f 87 78 05 00 00    	ja     0x10034b3f
100345c7:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
100345ce:	00 
100345cf:	0f 2f c1             	comiss xmm0,xmm1
100345d2:	0f 87 67 05 00 00    	ja     0x10034b3f
100345d8:	ff b6 04 02 00 00    	push   DWORD PTR [esi+0x204]
100345de:	e8 3d e8 ff ff       	call   0x10032e20
100345e3:	83 c4 04             	add    esp,0x4
100345e6:	84 c0                	test   al,al
100345e8:	74 16                	je     0x10034600
100345ea:	ff b6 00 02 00 00    	push   DWORD PTR [esi+0x200]
100345f0:	e8 2b e8 ff ff       	call   0x10032e20
100345f5:	83 c4 04             	add    esp,0x4
100345f8:	84 c0                	test   al,al
100345fa:	0f 85 3f 05 00 00    	jne    0x10034b3f
10034600:	8b 86 00 02 00 00    	mov    eax,DWORD PTR [esi+0x200]
10034606:	83 f8 03             	cmp    eax,0x3
10034609:	0f 84 81 01 00 00    	je     0x10034790
1003460f:	83 f8 07             	cmp    eax,0x7
10034612:	0f 84 b9 00 00 00    	je     0x100346d1
10034618:	83 f8 13             	cmp    eax,0x13
1003461b:	0f 85 82 02 00 00    	jne    0x100348a3
10034621:	68 64 df 1a 10       	push   0x101adf64
10034626:	e8 35 b8 0a 00       	call   0x100dfe60
1003462b:	83 c4 04             	add    esp,0x4
1003462e:	8d 0c 85 40 25 00 00 	lea    ecx,[eax*4+0x2540]
10034635:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003463b:	83 3c 01 00          	cmp    DWORD PTR [ecx+eax*1],0x0
1003463f:	0f 8e fa 04 00 00    	jle    0x10034b3f
10034645:	83 be 04 02 00 00 06 	cmp    DWORD PTR [esi+0x204],0x6
1003464c:	0f 85 ed 04 00 00    	jne    0x10034b3f
10034652:	68 64 df 1a 10       	push   0x101adf64
10034657:	e8 04 b8 0a 00       	call   0x100dfe60
1003465c:	ba 08 00 00 00       	mov    edx,0x8
10034661:	83 c4 04             	add    esp,0x4
10034664:	8d 0c 85 40 25 00 00 	lea    ecx,[eax*4+0x2540]
1003466b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10034671:	2b 90 e0 05 00 00    	sub    edx,DWORD PTR [eax+0x5e0]
10034677:	3b 14 08             	cmp    edx,DWORD PTR [eax+ecx*1]
1003467a:	7c 1d                	jl     0x10034699
1003467c:	68 64 df 1a 10       	push   0x101adf64
10034681:	e8 da b7 0a 00       	call   0x100dfe60
10034686:	83 c4 04             	add    esp,0x4
10034689:	8d 0c 85 40 25 00 00 	lea    ecx,[eax*4+0x2540]
10034690:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10034696:	8b 14 01             	mov    edx,DWORD PTR [ecx+eax*1]
10034699:	85 d2                	test   edx,edx
1003469b:	0f 84 9e 04 00 00    	je     0x10034b3f
100346a1:	8b 06                	mov    eax,DWORD PTR [esi]
100346a3:	8b ce                	mov    ecx,esi
100346a5:	6a 00                	push   0x0
100346a7:	6a 01                	push   0x1
100346a9:	6a 03                	push   0x3
100346ab:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100346b1:	6a 64                	push   0x64
100346b3:	6a 00                	push   0x0
100346b5:	83 ec 08             	sub    esp,0x8
100346b8:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
100346bf:	00 
100346c0:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100346c7:	68 c8 df 1a 10       	push   0x101adfc8
100346cc:	e9 79 01 00 00       	jmp    0x1003484a
100346d1:	68 40 df 1a 10       	push   0x101adf40
100346d6:	e8 85 b7 0a 00       	call   0x100dfe60
100346db:	83 c4 04             	add    esp,0x4
100346de:	8d 0c 85 40 25 00 00 	lea    ecx,[eax*4+0x2540]
100346e5:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100346eb:	83 3c 01 00          	cmp    DWORD PTR [ecx+eax*1],0x0
100346ef:	0f 8e 4a 04 00 00    	jle    0x10034b3f
100346f5:	83 be 04 02 00 00 06 	cmp    DWORD PTR [esi+0x204],0x6
100346fc:	0f 85 3d 04 00 00    	jne    0x10034b3f
10034702:	68 40 df 1a 10       	push   0x101adf40
10034707:	e8 54 b7 0a 00       	call   0x100dfe60
1003470c:	8b 96 60 01 00 00    	mov    edx,DWORD PTR [esi+0x160]
10034712:	b9 08 00 00 00       	mov    ecx,0x8
10034717:	83 c4 04             	add    esp,0x4
1003471a:	8d 04 85 40 25 00 00 	lea    eax,[eax*4+0x2540]
10034721:	2b 8a e0 05 00 00    	sub    ecx,DWORD PTR [edx+0x5e0]
10034727:	3b 0c 02             	cmp    ecx,DWORD PTR [edx+eax*1]
1003472a:	7c 1d                	jl     0x10034749
1003472c:	68 40 df 1a 10       	push   0x101adf40
10034731:	e8 2a b7 0a 00       	call   0x100dfe60
10034736:	8b 96 60 01 00 00    	mov    edx,DWORD PTR [esi+0x160]
1003473c:	83 c4 04             	add    esp,0x4
1003473f:	8d 04 85 40 25 00 00 	lea    eax,[eax*4+0x2540]
10034746:	8b 0c 02             	mov    ecx,DWORD PTR [edx+eax*1]
10034749:	85 c9                	test   ecx,ecx
1003474b:	0f 84 ee 03 00 00    	je     0x10034b3f
10034751:	83 ba e0 05 00 00 00 	cmp    DWORD PTR [edx+0x5e0],0x0
10034758:	8b ce                	mov    ecx,esi
1003475a:	8b 06                	mov    eax,DWORD PTR [esi]
1003475c:	6a 00                	push   0x0
1003475e:	6a 01                	push   0x1
10034760:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
10034766:	74 04                	je     0x1003476c
10034768:	6a 08                	push   0x8
1003476a:	eb 02                	jmp    0x1003476e
1003476c:	6a 09                	push   0x9
1003476e:	ff d0                	call   eax
10034770:	6a 64                	push   0x64
10034772:	6a 00                	push   0x0
10034774:	83 ec 08             	sub    esp,0x8
10034777:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1003477e:	00 
1003477f:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10034786:	68 e8 df 1a 10       	push   0x101adfe8
1003478b:	e9 ba 00 00 00       	jmp    0x1003484a
10034790:	68 18 df 1a 10       	push   0x101adf18
10034795:	e8 c6 b6 0a 00       	call   0x100dfe60
1003479a:	83 c4 04             	add    esp,0x4
1003479d:	8d 0c 85 40 25 00 00 	lea    ecx,[eax*4+0x2540]
100347a4:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100347aa:	83 3c 01 00          	cmp    DWORD PTR [ecx+eax*1],0x0
100347ae:	0f 8e 8b 03 00 00    	jle    0x10034b3f
100347b4:	83 be 04 02 00 00 06 	cmp    DWORD PTR [esi+0x204],0x6
100347bb:	0f 85 7e 03 00 00    	jne    0x10034b3f
100347c1:	68 18 df 1a 10       	push   0x101adf18
100347c6:	e8 95 b6 0a 00       	call   0x100dfe60
100347cb:	8b 96 60 01 00 00    	mov    edx,DWORD PTR [esi+0x160]
100347d1:	b9 0f 00 00 00       	mov    ecx,0xf
100347d6:	83 c4 04             	add    esp,0x4
100347d9:	8d 04 85 40 25 00 00 	lea    eax,[eax*4+0x2540]
100347e0:	2b 8a e0 05 00 00    	sub    ecx,DWORD PTR [edx+0x5e0]
100347e6:	3b 0c 02             	cmp    ecx,DWORD PTR [edx+eax*1]
100347e9:	7c 1d                	jl     0x10034808
100347eb:	68 18 df 1a 10       	push   0x101adf18
100347f0:	e8 6b b6 0a 00       	call   0x100dfe60
100347f5:	8b 96 60 01 00 00    	mov    edx,DWORD PTR [esi+0x160]
100347fb:	83 c4 04             	add    esp,0x4
100347fe:	8d 04 85 40 25 00 00 	lea    eax,[eax*4+0x2540]
10034805:	8b 0c 02             	mov    ecx,DWORD PTR [edx+eax*1]
10034808:	85 c9                	test   ecx,ecx
1003480a:	0f 84 2f 03 00 00    	je     0x10034b3f
10034810:	83 ba e0 05 00 00 00 	cmp    DWORD PTR [edx+0x5e0],0x0
10034817:	8b ce                	mov    ecx,esi
10034819:	8b 06                	mov    eax,DWORD PTR [esi]
1003481b:	6a 00                	push   0x0
1003481d:	6a 01                	push   0x1
1003481f:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
10034825:	74 04                	je     0x1003482b
10034827:	6a 08                	push   0x8
10034829:	eb 02                	jmp    0x1003482d
1003482b:	6a 09                	push   0x9
1003482d:	ff d0                	call   eax
1003482f:	6a 64                	push   0x64
10034831:	6a 00                	push   0x0
10034833:	83 ec 08             	sub    esp,0x8
10034836:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1003483d:	00 
1003483e:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10034845:	68 a8 df 1a 10       	push   0x101adfa8
1003484a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10034850:	6a 00                	push   0x0
10034852:	c7 80 e0 05 00 00 00 	mov    DWORD PTR [eax+0x5e0],0x0
10034859:	00 00 00 
1003485c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10034861:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10034865:	f3 0f 58 05 80 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1380
1003486c:	10 
1003486d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10034870:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10034877:	00 
10034878:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1003487f:	00 
10034880:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10034886:	e8 65 81 0c 00       	call   0x100fc9f0
1003488b:	8b 06                	mov    eax,DWORD PTR [esi]
1003488d:	83 c4 18             	add    esp,0x18
10034890:	8b ce                	mov    ecx,esi
10034892:	c7 46 78 e0 4d 03 10 	mov    DWORD PTR [esi+0x78],0x10034de0
10034899:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100348a0:	ff 50 08             	call   DWORD PTR [eax+0x8]
100348a3:	8b 86 04 02 00 00    	mov    eax,DWORD PTR [esi+0x204]
100348a9:	83 f8 03             	cmp    eax,0x3
100348ac:	0f 84 78 01 00 00    	je     0x10034a2a
100348b2:	83 f8 07             	cmp    eax,0x7
100348b5:	0f 84 b6 00 00 00    	je     0x10034971
100348bb:	83 f8 13             	cmp    eax,0x13
100348be:	0f 85 7b 02 00 00    	jne    0x10034b3f
100348c4:	68 64 df 1a 10       	push   0x101adf64
100348c9:	e8 92 b5 0a 00       	call   0x100dfe60
100348ce:	83 c4 04             	add    esp,0x4
100348d1:	8d 0c 85 40 25 00 00 	lea    ecx,[eax*4+0x2540]
100348d8:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100348de:	83 3c 01 00          	cmp    DWORD PTR [ecx+eax*1],0x0
100348e2:	0f 8e 57 02 00 00    	jle    0x10034b3f
100348e8:	83 be 00 02 00 00 06 	cmp    DWORD PTR [esi+0x200],0x6
100348ef:	0f 85 4a 02 00 00    	jne    0x10034b3f
100348f5:	68 64 df 1a 10       	push   0x101adf64
100348fa:	e8 61 b5 0a 00       	call   0x100dfe60
100348ff:	8b 96 60 01 00 00    	mov    edx,DWORD PTR [esi+0x160]
10034905:	b9 08 00 00 00       	mov    ecx,0x8
1003490a:	83 c4 04             	add    esp,0x4
1003490d:	8d 04 85 40 25 00 00 	lea    eax,[eax*4+0x2540]
10034914:	2b 8a dc 05 00 00    	sub    ecx,DWORD PTR [edx+0x5dc]
1003491a:	3b 0c 02             	cmp    ecx,DWORD PTR [edx+eax*1]
1003491d:	7c 1d                	jl     0x1003493c
1003491f:	68 64 df 1a 10       	push   0x101adf64
10034924:	e8 37 b5 0a 00       	call   0x100dfe60
10034929:	8b 96 60 01 00 00    	mov    edx,DWORD PTR [esi+0x160]
1003492f:	83 c4 04             	add    esp,0x4
10034932:	8d 04 85 40 25 00 00 	lea    eax,[eax*4+0x2540]
10034939:	8b 0c 02             	mov    ecx,DWORD PTR [edx+eax*1]
1003493c:	85 c9                	test   ecx,ecx
1003493e:	0f 84 fb 01 00 00    	je     0x10034b3f
10034944:	6a 03                	push   0x3
10034946:	52                   	push   edx
10034947:	b9 c0 18 21 10       	mov    ecx,0x102118c0
1003494c:	e8 bf 45 00 00       	call   0x10038f10
10034951:	6a 64                	push   0x64
10034953:	6a 00                	push   0x0
10034955:	83 ec 08             	sub    esp,0x8
10034958:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1003495f:	00 
10034960:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10034967:	68 c8 df 1a 10       	push   0x101adfc8
1003496c:	e9 6d 01 00 00       	jmp    0x10034ade
10034971:	68 40 df 1a 10       	push   0x101adf40
10034976:	e8 e5 b4 0a 00       	call   0x100dfe60
1003497b:	83 c4 04             	add    esp,0x4
1003497e:	8d 0c 85 40 25 00 00 	lea    ecx,[eax*4+0x2540]
10034985:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003498b:	83 3c 01 00          	cmp    DWORD PTR [ecx+eax*1],0x0
1003498f:	0f 8e aa 01 00 00    	jle    0x10034b3f
10034995:	83 be 00 02 00 00 06 	cmp    DWORD PTR [esi+0x200],0x6
1003499c:	0f 85 9d 01 00 00    	jne    0x10034b3f
100349a2:	68 40 df 1a 10       	push   0x101adf40
100349a7:	e8 b4 b4 0a 00       	call   0x100dfe60
100349ac:	8b 96 60 01 00 00    	mov    edx,DWORD PTR [esi+0x160]
100349b2:	b9 08 00 00 00       	mov    ecx,0x8
100349b7:	83 c4 04             	add    esp,0x4
100349ba:	8d 04 85 40 25 00 00 	lea    eax,[eax*4+0x2540]
100349c1:	2b 8a dc 05 00 00    	sub    ecx,DWORD PTR [edx+0x5dc]
100349c7:	3b 0c 02             	cmp    ecx,DWORD PTR [edx+eax*1]
100349ca:	7c 1d                	jl     0x100349e9
100349cc:	68 40 df 1a 10       	push   0x101adf40
100349d1:	e8 8a b4 0a 00       	call   0x100dfe60
100349d6:	8b 96 60 01 00 00    	mov    edx,DWORD PTR [esi+0x160]
100349dc:	83 c4 04             	add    esp,0x4
100349df:	8d 04 85 40 25 00 00 	lea    eax,[eax*4+0x2540]
100349e6:	8b 0c 02             	mov    ecx,DWORD PTR [edx+eax*1]
100349e9:	85 c9                	test   ecx,ecx
100349eb:	0f 84 4e 01 00 00    	je     0x10034b3f
100349f1:	8b 82 dc 05 00 00    	mov    eax,DWORD PTR [edx+0x5dc]
100349f7:	b9 c0 18 21 10       	mov    ecx,0x102118c0
100349fc:	f7 d8                	neg    eax
100349fe:	1b c0                	sbb    eax,eax
10034a00:	83 c0 09             	add    eax,0x9
10034a03:	50                   	push   eax
10034a04:	52                   	push   edx
10034a05:	e8 06 45 00 00       	call   0x10038f10
10034a0a:	6a 64                	push   0x64
10034a0c:	6a 00                	push   0x0
10034a0e:	83 ec 08             	sub    esp,0x8
10034a11:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10034a18:	00 
10034a19:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10034a20:	68 e8 df 1a 10       	push   0x101adfe8
10034a25:	e9 b4 00 00 00       	jmp    0x10034ade
10034a2a:	68 18 df 1a 10       	push   0x101adf18
10034a2f:	e8 2c b4 0a 00       	call   0x100dfe60
10034a34:	83 c4 04             	add    esp,0x4
10034a37:	8d 0c 85 40 25 00 00 	lea    ecx,[eax*4+0x2540]
10034a3e:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10034a44:	83 3c 01 00          	cmp    DWORD PTR [ecx+eax*1],0x0
10034a48:	0f 8e f1 00 00 00    	jle    0x10034b3f
10034a4e:	83 be 00 02 00 00 06 	cmp    DWORD PTR [esi+0x200],0x6
10034a55:	0f 85 e4 00 00 00    	jne    0x10034b3f
10034a5b:	68 18 df 1a 10       	push   0x101adf18
10034a60:	e8 fb b3 0a 00       	call   0x100dfe60
10034a65:	8b 96 60 01 00 00    	mov    edx,DWORD PTR [esi+0x160]
10034a6b:	b9 0f 00 00 00       	mov    ecx,0xf
10034a70:	83 c4 04             	add    esp,0x4
10034a73:	8d 04 85 40 25 00 00 	lea    eax,[eax*4+0x2540]
10034a7a:	2b 8a dc 05 00 00    	sub    ecx,DWORD PTR [edx+0x5dc]
10034a80:	3b 0c 02             	cmp    ecx,DWORD PTR [edx+eax*1]
10034a83:	7c 1d                	jl     0x10034aa2
10034a85:	68 18 df 1a 10       	push   0x101adf18
10034a8a:	e8 d1 b3 0a 00       	call   0x100dfe60
10034a8f:	8b 96 60 01 00 00    	mov    edx,DWORD PTR [esi+0x160]
10034a95:	83 c4 04             	add    esp,0x4
10034a98:	8d 04 85 40 25 00 00 	lea    eax,[eax*4+0x2540]
10034a9f:	8b 0c 02             	mov    ecx,DWORD PTR [edx+eax*1]
10034aa2:	85 c9                	test   ecx,ecx
10034aa4:	0f 84 95 00 00 00    	je     0x10034b3f
10034aaa:	8b 82 dc 05 00 00    	mov    eax,DWORD PTR [edx+0x5dc]
10034ab0:	b9 c0 18 21 10       	mov    ecx,0x102118c0
10034ab5:	f7 d8                	neg    eax
10034ab7:	1b c0                	sbb    eax,eax
10034ab9:	83 c0 09             	add    eax,0x9
10034abc:	50                   	push   eax
10034abd:	52                   	push   edx
10034abe:	e8 4d 44 00 00       	call   0x10038f10
10034ac3:	6a 64                	push   0x64
10034ac5:	6a 00                	push   0x0
10034ac7:	83 ec 08             	sub    esp,0x8
10034aca:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10034ad1:	00 
10034ad2:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10034ad9:	68 a8 df 1a 10       	push   0x101adfa8
10034ade:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10034ae4:	6a 00                	push   0x0
10034ae6:	c7 80 dc 05 00 00 00 	mov    DWORD PTR [eax+0x5dc],0x0
10034aed:	00 00 00 
10034af0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10034af5:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10034af9:	f3 0f 58 05 80 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1380
10034b00:	10 
10034b01:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10034b08:	00 
10034b09:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10034b10:	00 
10034b11:	f3 0f 11 05 bc 19 21 	movss  DWORD PTR ds:0x102119bc,xmm0
10034b18:	10 
10034b19:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10034b1c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10034b22:	e8 c9 7e 0c 00       	call   0x100fc9f0
10034b27:	8b 06                	mov    eax,DWORD PTR [esi]
10034b29:	83 c4 18             	add    esp,0x18
10034b2c:	8b ce                	mov    ecx,esi
10034b2e:	c7 46 78 50 4b 03 10 	mov    DWORD PTR [esi+0x78],0x10034b50
10034b35:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10034b3c:	ff 50 08             	call   DWORD PTR [eax+0x8]
10034b3f:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
10034b42:	33 cd                	xor    ecx,ebp
10034b44:	5e                   	pop    esi
10034b45:	e8 69 90 10 00       	call   0x1013dbb3
10034b4a:	8b e5                	mov    esp,ebp
10034b4c:	5d                   	pop    ebp
10034b4d:	c3                   	ret
