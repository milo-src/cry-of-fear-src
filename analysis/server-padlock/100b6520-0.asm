
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b6520 <.text+0xb5520>:
100b6520:	55                   	push   ebp
100b6521:	8b ec                	mov    ebp,esp
100b6523:	56                   	push   esi
100b6524:	57                   	push   edi
100b6525:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100b6528:	8b f1                	mov    esi,ecx
100b652a:	85 ff                	test   edi,edi
100b652c:	0f 84 ab 01 00 00    	je     0x100b66dd
100b6532:	8b 07                	mov    eax,DWORD PTR [edi]
100b6534:	8b cf                	mov    ecx,edi
100b6536:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100b653c:	85 c0                	test   eax,eax
100b653e:	0f 84 99 01 00 00    	je     0x100b66dd
100b6544:	8b 06                	mov    eax,DWORD PTR [esi]
100b6546:	8b ce                	mov    ecx,esi
100b6548:	ff 50 5c             	call   DWORD PTR [eax+0x5c]
100b654b:	83 f8 02             	cmp    eax,0x2
100b654e:	0f 84 89 01 00 00    	je     0x100b66dd
100b6554:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b6557:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
100b655d:	85 c9                	test   ecx,ecx
100b655f:	0f 84 78 01 00 00    	je     0x100b66dd
100b6565:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b656a:	53                   	push   ebx
100b656b:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b6571:	03 c1                	add    eax,ecx
100b6573:	50                   	push   eax
100b6574:	6a 00                	push   0x0
100b6576:	e8 15 20 06 00       	call   0x10118590
100b657b:	ff 77 04             	push   DWORD PTR [edi+0x4]
100b657e:	8b d8                	mov    ebx,eax
100b6580:	e8 5b c0 f5 ff       	call   0x100125e0
100b6585:	8b f8                	mov    edi,eax
100b6587:	83 c4 0c             	add    esp,0xc
100b658a:	85 ff                	test   edi,edi
100b658c:	0f 84 4a 01 00 00    	je     0x100b66dc
100b6592:	85 db                	test   ebx,ebx
100b6594:	0f 84 42 01 00 00    	je     0x100b66dc
100b659a:	56                   	push   esi
100b659b:	8d 8f 50 23 00 00    	lea    ecx,[edi+0x2350]
100b65a1:	e8 9a 11 f6 ff       	call   0x10017740
100b65a6:	6a 00                	push   0x0
100b65a8:	8b cf                	mov    ecx,edi
100b65aa:	e8 41 8a 02 00       	call   0x100deff0
100b65af:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100b65b2:	83 8f 00 25 00 00 08 	or     DWORD PTR [edi+0x2500],0x8
100b65b9:	51                   	push   ecx
100b65ba:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100b65c1:	8b ce                	mov    ecx,esi
100b65c3:	81 88 a8 01 00 00 80 	or     DWORD PTR [eax+0x1a8],0x80
100b65ca:	00 00 00 
100b65cd:	6a 00                	push   0x0
100b65cf:	e8 9c 85 f5 ff       	call   0x1000eb70
100b65d4:	51                   	push   ecx
100b65d5:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100b65dc:	dd d8                	fstp   st(0)
100b65de:	6a 01                	push   0x1
100b65e0:	8b ce                	mov    ecx,esi
100b65e2:	e8 89 85 f5 ff       	call   0x1000eb70
100b65e7:	51                   	push   ecx
100b65e8:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100b65ef:	dd d8                	fstp   st(0)
100b65f1:	6a 02                	push   0x2
100b65f3:	8b ce                	mov    ecx,esi
100b65f5:	e8 76 85 f5 ff       	call   0x1000eb70
100b65fa:	51                   	push   ecx
100b65fb:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100b6602:	dd d8                	fstp   st(0)
100b6604:	6a 03                	push   0x3
100b6606:	8b ce                	mov    ecx,esi
100b6608:	e8 63 85 f5 ff       	call   0x1000eb70
100b660d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b6610:	dd d8                	fstp   st(0)
100b6612:	c7 80 54 02 00 00 00 	mov    DWORD PTR [eax+0x254],0x0
100b6619:	00 00 00 
100b661c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b661f:	c7 80 50 02 00 00 00 	mov    DWORD PTR [eax+0x250],0x0
100b6626:	00 00 00 
100b6629:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b662c:	c7 80 4c 02 00 00 00 	mov    DWORD PTR [eax+0x24c],0x0
100b6633:	00 00 00 
100b6636:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b6639:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
100b6640:	00 00 00 
100b6643:	66 0f 6e 87 5c 23 00 	movd   xmm0,DWORD PTR [edi+0x235c]
100b664a:	00 
100b664b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b664e:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100b6651:	f3 0f 11 80 58 02 00 	movss  DWORD PTR [eax+0x258],xmm0
100b6658:	00 
100b6659:	66 0f 6e 87 60 23 00 	movd   xmm0,DWORD PTR [edi+0x2360]
100b6660:	00 
100b6661:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b6664:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100b6667:	f3 0f 11 80 5c 02 00 	movss  DWORD PTR [eax+0x25c],xmm0
100b666e:	00 
100b666f:	66 0f 6e 87 64 23 00 	movd   xmm0,DWORD PTR [edi+0x2364]
100b6676:	00 
100b6677:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b667a:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100b667d:	f3 0f 11 80 60 02 00 	movss  DWORD PTR [eax+0x260],xmm0
100b6684:	00 
100b6685:	66 0f 6e 87 68 23 00 	movd   xmm0,DWORD PTR [edi+0x2368]
100b668c:	00 
100b668d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b6690:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100b6693:	f3 0f 11 80 64 02 00 	movss  DWORD PTR [eax+0x264],xmm0
100b669a:	00 
100b669b:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100b669e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100b66a4:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100b66a7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100b66ad:	e8 ce 0a 06 00       	call   0x10117180
100b66b2:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100b66b5:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100b66bb:	6a 00                	push   0x0
100b66bd:	ff 35 d0 65 22 10    	push   DWORD PTR ds:0x102265d0
100b66c3:	6a 01                	push   0x1
100b66c5:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100b66cb:	6a 01                	push   0x1
100b66cd:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100b66d3:	83 c4 1c             	add    esp,0x1c
100b66d6:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100b66dc:	5b                   	pop    ebx
100b66dd:	5f                   	pop    edi
100b66de:	5e                   	pop    esi
100b66df:	5d                   	pop    ebp
100b66e0:	c2 10 00             	ret    0x10
