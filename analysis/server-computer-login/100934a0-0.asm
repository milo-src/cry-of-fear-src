
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100934a0 <.text+0x924a0>:
100934a0:	55                   	push   ebp
100934a1:	8b ec                	mov    ebp,esp
100934a3:	83 ec 24             	sub    esp,0x24
100934a6:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
100934ab:	33 c5                	xor    eax,ebp
100934ad:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100934b0:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
100934b3:	53                   	push   ebx
100934b4:	8b d9                	mov    ebx,ecx
100934b6:	56                   	push   esi
100934b7:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100934ba:	57                   	push   edi
100934bb:	89 5d e4             	mov    DWORD PTR [ebp-0x1c],ebx
100934be:	8d 93 dc 00 00 00    	lea    edx,[ebx+0xdc]
100934c4:	8a 08                	mov    cl,BYTE PTR [eax]
100934c6:	3a 0a                	cmp    cl,BYTE PTR [edx]
100934c8:	75 1f                	jne    0x100934e9
100934ca:	84 c9                	test   cl,cl
100934cc:	74 12                	je     0x100934e0
100934ce:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
100934d1:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
100934d4:	75 13                	jne    0x100934e9
100934d6:	83 c0 02             	add    eax,0x2
100934d9:	83 c2 02             	add    edx,0x2
100934dc:	84 c9                	test   cl,cl
100934de:	75 e4                	jne    0x100934c4
100934e0:	c7 45 e8 00 00 00 00 	mov    DWORD PTR [ebp-0x18],0x0
100934e7:	eb 08                	jmp    0x100934f1
100934e9:	1b d2                	sbb    edx,edx
100934eb:	83 ca 01             	or     edx,0x1
100934ee:	89 55 e8             	mov    DWORD PTR [ebp-0x18],edx
100934f1:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
100934f4:	8d 8b 1c 01 00 00    	lea    ecx,[ebx+0x11c]
100934fa:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
10093500:	8a 10                	mov    dl,BYTE PTR [eax]
10093502:	3a 11                	cmp    dl,BYTE PTR [ecx]
10093504:	75 1a                	jne    0x10093520
10093506:	84 d2                	test   dl,dl
10093508:	74 12                	je     0x1009351c
1009350a:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1009350d:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10093510:	75 0e                	jne    0x10093520
10093512:	83 c0 02             	add    eax,0x2
10093515:	83 c1 02             	add    ecx,0x2
10093518:	84 d2                	test   dl,dl
1009351a:	75 e4                	jne    0x10093500
1009351c:	33 ff                	xor    edi,edi
1009351e:	eb 05                	jmp    0x10093525
10093520:	1b ff                	sbb    edi,edi
10093522:	83 cf 01             	or     edi,0x1
10093525:	83 7d e8 00          	cmp    DWORD PTR [ebp-0x18],0x0
10093529:	0f 85 e9 02 00 00    	jne    0x10093818
1009352f:	85 ff                	test   edi,edi
10093531:	0f 85 e1 02 00 00    	jne    0x10093818
10093537:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1009353a:	39 b8 48 02 00 00    	cmp    DWORD PTR [eax+0x248],edi
10093540:	0f 85 9a 03 00 00    	jne    0x100938e0
10093546:	c7 80 48 02 00 00 01 	mov    DWORD PTR [eax+0x248],0x1
1009354d:	00 00 00 
10093550:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10093553:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
10093559:	85 c9                	test   ecx,ecx
1009355b:	74 1e                	je     0x1009357b
1009355d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10093562:	51                   	push   ecx
10093563:	89 3c 24             	mov    DWORD PTR [esp],edi
10093566:	6a 03                	push   0x3
10093568:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009356e:	53                   	push   ebx
1009356f:	03 c1                	add    eax,ecx
10093571:	56                   	push   esi
10093572:	50                   	push   eax
10093573:	e8 78 ea 06 00       	call   0x10101ff0
10093578:	83 c4 14             	add    esp,0x14
1009357b:	8b 06                	mov    eax,DWORD PTR [esi]
1009357d:	8b ce                	mov    ecx,esi
1009357f:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
10093585:	85 c0                	test   eax,eax
10093587:	0f 84 61 02 00 00    	je     0x100937ee
1009358d:	ff 76 04             	push   DWORD PTR [esi+0x4]
10093590:	e8 4b f0 f7 ff       	call   0x100125e0
10093595:	8b f8                	mov    edi,eax
10093597:	83 c4 04             	add    esp,0x4
1009359a:	89 7d e8             	mov    DWORD PTR [ebp-0x18],edi
1009359d:	85 ff                	test   edi,edi
1009359f:	0f 84 49 02 00 00    	je     0x100937ee
100935a5:	ff b7 68 23 00 00    	push   DWORD PTR [edi+0x2368]
100935ab:	8d 45 ec             	lea    eax,[ebp-0x14]
100935ae:	ff b7 64 23 00 00    	push   DWORD PTR [edi+0x2364]
100935b4:	ff b7 60 23 00 00    	push   DWORD PTR [edi+0x2360]
100935ba:	ff b7 5c 23 00 00    	push   DWORD PTR [edi+0x235c]
100935c0:	68 74 64 1c 10       	push   0x101c6474
100935c5:	50                   	push   eax
100935c6:	e8 95 bb f8 ff       	call   0x1001f160
100935cb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100935ce:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100935d4:	6a 00                	push   0x0
100935d6:	ff 35 ec 65 22 10    	push   DWORD PTR ds:0x102265ec
100935dc:	6a 01                	push   0x1
100935de:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100935e4:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100935e7:	ff b0 48 02 00 00    	push   DWORD PTR [eax+0x248]
100935ed:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100935f3:	6a 00                	push   0x0
100935f5:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100935fb:	6a 00                	push   0x0
100935fd:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10093603:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10093606:	f3 0f 2c 80 58 02 00 	cvttss2si eax,DWORD PTR [eax+0x258]
1009360d:	00 
1009360e:	50                   	push   eax
1009360f:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10093615:	8d 45 ec             	lea    eax,[ebp-0x14]
10093618:	50                   	push   eax
10093619:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1009361f:	83 c4 3c             	add    esp,0x3c
10093622:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10093628:	ba 01 00 00 00       	mov    edx,0x1
1009362d:	8d b7 e8 07 00 00    	lea    esi,[edi+0x7e8]
10093633:	89 55 e0             	mov    DWORD PTR [ebp-0x20],edx
10093636:	8b ce                	mov    ecx,esi
10093638:	8d 79 01             	lea    edi,[ecx+0x1]
1009363b:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
10093640:	8a 01                	mov    al,BYTE PTR [ecx]
10093642:	41                   	inc    ecx
10093643:	84 c0                	test   al,al
10093645:	75 f9                	jne    0x10093640
10093647:	2b cf                	sub    ecx,edi
10093649:	83 f9 01             	cmp    ecx,0x1
1009364c:	72 17                	jb     0x10093665
1009364e:	42                   	inc    edx
1009364f:	81 c6 20 01 00 00    	add    esi,0x120
10093655:	89 55 e0             	mov    DWORD PTR [ebp-0x20],edx
10093658:	83 fa 10             	cmp    edx,0x10
1009365b:	7e d9                	jle    0x10093636
1009365d:	8b 7d e8             	mov    edi,DWORD PTR [ebp-0x18]
10093660:	e9 7f 01 00 00       	jmp    0x100937e4
10093665:	8b 5d e8             	mov    ebx,DWORD PTR [ebp-0x18]
10093668:	8d 14 d2             	lea    edx,[edx+edx*8]
1009366b:	a1 f4 8c 1a 10       	mov    eax,ds:0x101a8cf4
10093670:	c1 e2 05             	shl    edx,0x5
10093673:	8d 0c 1a             	lea    ecx,[edx+ebx*1]
10093676:	89 55 dc             	mov    DWORD PTR [ebp-0x24],edx
10093679:	8d b3 c8 06 00 00    	lea    esi,[ebx+0x6c8]
1009367f:	03 f2                	add    esi,edx
10093681:	8d bb 88 06 00 00    	lea    edi,[ebx+0x688]
10093687:	03 fa                	add    edi,edx
10093689:	89 06                	mov    DWORD PTR [esi],eax
1009368b:	0f b7 05 f8 8c 1a 10 	movzx  eax,WORD PTR ds:0x101a8cf8
10093692:	66 89 46 04          	mov    WORD PTR [esi+0x4],ax
10093696:	a1 f4 8c 1a 10       	mov    eax,ds:0x101a8cf4
1009369b:	89 07                	mov    DWORD PTR [edi],eax
1009369d:	0f b7 05 f8 8c 1a 10 	movzx  eax,WORD PTR ds:0x101a8cf8
100936a4:	66 89 47 04          	mov    WORD PTR [edi+0x4],ax
100936a8:	a1 f4 8c 1a 10       	mov    eax,ds:0x101a8cf4
100936ad:	89 81 08 07 00 00    	mov    DWORD PTR [ecx+0x708],eax
100936b3:	0f b7 05 f8 8c 1a 10 	movzx  eax,WORD PTR ds:0x101a8cf8
100936ba:	66 89 81 0c 07 00 00 	mov    WORD PTR [ecx+0x70c],ax
100936c1:	8d 0c 1a             	lea    ecx,[edx+ebx*1]
100936c4:	a1 f4 8c 1a 10       	mov    eax,ds:0x101a8cf4
100936c9:	81 c3 78 07 00 00    	add    ebx,0x778
100936cf:	89 81 38 07 00 00    	mov    DWORD PTR [ecx+0x738],eax
100936d5:	03 da                	add    ebx,edx
100936d7:	0f b7 05 f8 8c 1a 10 	movzx  eax,WORD PTR ds:0x101a8cf8
100936de:	66 89 81 3c 07 00 00 	mov    WORD PTR [ecx+0x73c],ax
100936e5:	a1 f4 8c 1a 10       	mov    eax,ds:0x101a8cf4
100936ea:	89 03                	mov    DWORD PTR [ebx],eax
100936ec:	0f b7 05 f8 8c 1a 10 	movzx  eax,WORD PTR ds:0x101a8cf8
100936f3:	66 89 43 04          	mov    WORD PTR [ebx+0x4],ax
100936f7:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
100936fa:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100936fd:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10093703:	6a 00                	push   0x0
10093705:	ff 35 48 66 22 10    	push   DWORD PTR ds:0x10226648
1009370b:	6a 01                	push   0x1
1009370d:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10093713:	ff 75 e0             	push   DWORD PTR [ebp-0x20]
10093716:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1009371c:	6a 01                	push   0x1
1009371e:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10093724:	8d 45 ec             	lea    eax,[ebp-0x14]
10093727:	50                   	push   eax
10093728:	e8 31 7e 0d 00       	call   0x1016b55e
1009372d:	50                   	push   eax
1009372e:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10093734:	6a 01                	push   0x1
10093736:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1009373c:	56                   	push   esi
1009373d:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10093743:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
10093746:	8b 75 dc             	mov    esi,DWORD PTR [ebp-0x24]
10093749:	05 d8 06 00 00       	add    eax,0x6d8
1009374e:	03 c6                	add    eax,esi
10093750:	50                   	push   eax
10093751:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10093757:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
1009375a:	05 e8 06 00 00       	add    eax,0x6e8
1009375f:	03 c6                	add    eax,esi
10093761:	50                   	push   eax
10093762:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10093768:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
1009376b:	05 f8 06 00 00       	add    eax,0x6f8
10093770:	03 c6                	add    eax,esi
10093772:	50                   	push   eax
10093773:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10093779:	57                   	push   edi
1009377a:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10093780:	8b 7d e8             	mov    edi,DWORD PTR [ebp-0x18]
10093783:	8d 87 98 06 00 00    	lea    eax,[edi+0x698]
10093789:	03 c6                	add    eax,esi
1009378b:	50                   	push   eax
1009378c:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10093792:	8d 87 a8 06 00 00    	lea    eax,[edi+0x6a8]
10093798:	03 c6                	add    eax,esi
1009379a:	50                   	push   eax
1009379b:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100937a1:	83 c4 40             	add    esp,0x40
100937a4:	8d 87 b8 06 00 00    	lea    eax,[edi+0x6b8]
100937aa:	03 c6                	add    eax,esi
100937ac:	50                   	push   eax
100937ad:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100937b3:	8d 87 08 07 00 00    	lea    eax,[edi+0x708]
100937b9:	03 c6                	add    eax,esi
100937bb:	50                   	push   eax
100937bc:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100937c2:	8d 87 38 07 00 00    	lea    eax,[edi+0x738]
100937c8:	03 c6                	add    eax,esi
100937ca:	50                   	push   eax
100937cb:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100937d1:	53                   	push   ebx
100937d2:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100937d8:	83 c4 10             	add    esp,0x10
100937db:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100937e1:	8b 5d e4             	mov    ebx,DWORD PTR [ebp-0x1c]
100937e4:	c7 87 a0 1e 00 00 01 	mov    DWORD PTR [edi+0x1ea0],0x1
100937eb:	00 00 00 
100937ee:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100937f1:	0f 57 c9             	xorps  xmm1,xmm1
100937f4:	f3 0f 10 81 58 02 00 	movss  xmm0,DWORD PTR [ecx+0x258]
100937fb:	00 
100937fc:	0f 2e c1             	ucomiss xmm0,xmm1
100937ff:	9f                   	lahf
10093800:	f6 c4 44             	test   ah,0x44
10093803:	0f 8a d7 00 00 00    	jp     0x100938e0
10093809:	c7 81 58 02 00 00 00 	mov    DWORD PTR [ecx+0x258],0x3f800000
10093810:	00 80 3f 
10093813:	e9 c8 00 00 00       	jmp    0x100938e0
10093818:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1009381b:	8b ce                	mov    ecx,esi
1009381d:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
10093824:	00 00 00 
10093827:	8b 06                	mov    eax,DWORD PTR [esi]
10093829:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1009382f:	85 c0                	test   eax,eax
10093831:	0f 84 a9 00 00 00    	je     0x100938e0
10093837:	ff 76 04             	push   DWORD PTR [esi+0x4]
1009383a:	e8 a1 ed f7 ff       	call   0x100125e0
1009383f:	83 c4 04             	add    esp,0x4
10093842:	89 45 e4             	mov    DWORD PTR [ebp-0x1c],eax
10093845:	85 c0                	test   eax,eax
10093847:	0f 84 93 00 00 00    	je     0x100938e0
1009384d:	ff b0 68 23 00 00    	push   DWORD PTR [eax+0x2368]
10093853:	ff b0 64 23 00 00    	push   DWORD PTR [eax+0x2364]
10093859:	ff b0 60 23 00 00    	push   DWORD PTR [eax+0x2360]
1009385f:	ff b0 5c 23 00 00    	push   DWORD PTR [eax+0x235c]
10093865:	8d 45 ec             	lea    eax,[ebp-0x14]
10093868:	68 74 64 1c 10       	push   0x101c6474
1009386d:	50                   	push   eax
1009386e:	e8 ed b8 f8 ff       	call   0x1001f160
10093873:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10093876:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1009387c:	6a 00                	push   0x0
1009387e:	ff 35 ec 65 22 10    	push   DWORD PTR ds:0x102265ec
10093884:	6a 01                	push   0x1
10093886:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1009388c:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1009388f:	ff b0 48 02 00 00    	push   DWORD PTR [eax+0x248]
10093895:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1009389b:	33 c0                	xor    eax,eax
1009389d:	39 45 e8             	cmp    DWORD PTR [ebp-0x18],eax
100938a0:	0f 95 c0             	setne  al
100938a3:	50                   	push   eax
100938a4:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100938aa:	33 c0                	xor    eax,eax
100938ac:	85 ff                	test   edi,edi
100938ae:	0f 95 c0             	setne  al
100938b1:	50                   	push   eax
100938b2:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100938b8:	6a 00                	push   0x0
100938ba:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100938c0:	8d 45 ec             	lea    eax,[ebp-0x14]
100938c3:	50                   	push   eax
100938c4:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100938ca:	83 c4 3c             	add    esp,0x3c
100938cd:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100938d3:	8b 45 e4             	mov    eax,DWORD PTR [ebp-0x1c]
100938d6:	c7 80 a0 1e 00 00 01 	mov    DWORD PTR [eax+0x1ea0],0x1
100938dd:	00 00 00 
100938e0:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100938e3:	33 c0                	xor    eax,eax
100938e5:	5f                   	pop    edi
100938e6:	5e                   	pop    esi
100938e7:	5b                   	pop    ebx
100938e8:	39 81 48 02 00 00    	cmp    DWORD PTR [ecx+0x248],eax
100938ee:	0f 95 c0             	setne  al
100938f1:	40                   	inc    eax
100938f2:	89 81 14 01 00 00    	mov    DWORD PTR [ecx+0x114],eax
100938f8:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100938fb:	33 cd                	xor    ecx,ebp
100938fd:	e8 b1 a2 0a 00       	call   0x1013dbb3
10093902:	8b e5                	mov    esp,ebp
10093904:	5d                   	pop    ebp
10093905:	c2 0c 00             	ret    0xc
