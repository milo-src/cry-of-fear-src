
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100334f0 <.text+0x324f0>:
100334f0:	55                   	push   ebp
100334f1:	8b ec                	mov    ebp,esp
100334f3:	6a ff                	push   0xffffffff
100334f5:	68 f6 d6 19 10       	push   0x1019d6f6
100334fa:	64 a1 00 00 00 00    	mov    eax,fs:0x0
10033500:	50                   	push   eax
10033501:	81 ec f0 02 00 00    	sub    esp,0x2f0
10033507:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
1003350c:	33 c5                	xor    eax,ebp
1003350e:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
10033511:	53                   	push   ebx
10033512:	56                   	push   esi
10033513:	57                   	push   edi
10033514:	50                   	push   eax
10033515:	8d 45 f4             	lea    eax,[ebp-0xc]
10033518:	64 a3 00 00 00 00    	mov    fs:0x0,eax
1003351e:	8d 85 f0 fe ff ff    	lea    eax,[ebp-0x110]
10033524:	50                   	push   eax
10033525:	ff 15 d4 30 22 10    	call   DWORD PTR ds:0x102230d4
1003352b:	68 bc 8b 1a 10       	push   0x101a8bbc
10033530:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
10033536:	d9 9d bc fd ff ff    	fstp   DWORD PTR [ebp-0x244]
1003353c:	f3 0f 2c 85 bc fd ff 	cvttss2si eax,DWORD PTR [ebp-0x244]
10033543:	ff 
10033544:	83 c4 08             	add    esp,0x8
10033547:	83 f8 07             	cmp    eax,0x7
1003354a:	0f 87 c8 00 00 00    	ja     0x10033618
10033550:	ff 24 85 e8 37 03 10 	jmp    DWORD PTR [eax*4+0x100337e8]
10033557:	8d bd f0 fe ff ff    	lea    edi,[ebp-0x110]
1003355d:	4f                   	dec    edi
1003355e:	66 90                	xchg   ax,ax
10033560:	8a 47 01             	mov    al,BYTE PTR [edi+0x1]
10033563:	47                   	inc    edi
10033564:	84 c0                	test   al,al
10033566:	75 f8                	jne    0x10033560
10033568:	b9 0b 00 00 00       	mov    ecx,0xb
1003356d:	be 6c db 1a 10       	mov    esi,0x101adb6c
10033572:	e9 bb 00 00 00       	jmp    0x10033632
10033577:	8d bd f0 fe ff ff    	lea    edi,[ebp-0x110]
1003357d:	4f                   	dec    edi
1003357e:	66 90                	xchg   ax,ax
10033580:	8a 47 01             	mov    al,BYTE PTR [edi+0x1]
10033583:	47                   	inc    edi
10033584:	84 c0                	test   al,al
10033586:	75 f8                	jne    0x10033580
10033588:	b9 0b 00 00 00       	mov    ecx,0xb
1003358d:	be 9c db 1a 10       	mov    esi,0x101adb9c
10033592:	f3 a5                	rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
10033594:	66 a5                	movs   WORD PTR es:[edi],WORD PTR ds:[esi]
10033596:	e9 9a 00 00 00       	jmp    0x10033635
1003359b:	8d bd f0 fe ff ff    	lea    edi,[ebp-0x110]
100335a1:	4f                   	dec    edi
100335a2:	8a 47 01             	mov    al,BYTE PTR [edi+0x1]
100335a5:	47                   	inc    edi
100335a6:	84 c0                	test   al,al
100335a8:	75 f8                	jne    0x100335a2
100335aa:	b9 0b 00 00 00       	mov    ecx,0xb
100335af:	be cc db 1a 10       	mov    esi,0x101adbcc
100335b4:	f3 a5                	rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
100335b6:	66 a5                	movs   WORD PTR es:[edi],WORD PTR ds:[esi]
100335b8:	e9 78 00 00 00       	jmp    0x10033635
100335bd:	8d bd f0 fe ff ff    	lea    edi,[ebp-0x110]
100335c3:	4f                   	dec    edi
100335c4:	8a 47 01             	mov    al,BYTE PTR [edi+0x1]
100335c7:	47                   	inc    edi
100335c8:	84 c0                	test   al,al
100335ca:	75 f8                	jne    0x100335c4
100335cc:	b9 0c 00 00 00       	mov    ecx,0xc
100335d1:	be fc db 1a 10       	mov    esi,0x101adbfc
100335d6:	eb 5a                	jmp    0x10033632
100335d8:	8d bd f0 fe ff ff    	lea    edi,[ebp-0x110]
100335de:	4f                   	dec    edi
100335df:	90                   	nop
100335e0:	8a 47 01             	mov    al,BYTE PTR [edi+0x1]
100335e3:	47                   	inc    edi
100335e4:	84 c0                	test   al,al
100335e6:	75 f8                	jne    0x100335e0
100335e8:	b9 0b 00 00 00       	mov    ecx,0xb
100335ed:	be 30 dc 1a 10       	mov    esi,0x101adc30
100335f2:	f3 a5                	rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
100335f4:	66 a5                	movs   WORD PTR es:[edi],WORD PTR ds:[esi]
100335f6:	eb 3c                	jmp    0x10033634
100335f8:	8d bd f0 fe ff ff    	lea    edi,[ebp-0x110]
100335fe:	4f                   	dec    edi
100335ff:	90                   	nop
10033600:	8a 47 01             	mov    al,BYTE PTR [edi+0x1]
10033603:	47                   	inc    edi
10033604:	84 c0                	test   al,al
10033606:	75 f8                	jne    0x10033600
10033608:	b9 0b 00 00 00       	mov    ecx,0xb
1003360d:	be 60 dc 1a 10       	mov    esi,0x101adc60
10033612:	f3 a5                	rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
10033614:	66 a5                	movs   WORD PTR es:[edi],WORD PTR ds:[esi]
10033616:	eb 1c                	jmp    0x10033634
10033618:	8d bd f0 fe ff ff    	lea    edi,[ebp-0x110]
1003361e:	4f                   	dec    edi
1003361f:	90                   	nop
10033620:	8a 47 01             	mov    al,BYTE PTR [edi+0x1]
10033623:	47                   	inc    edi
10033624:	84 c0                	test   al,al
10033626:	75 f8                	jne    0x10033620
10033628:	b9 07 00 00 00       	mov    ecx,0x7
1003362d:	be 4c db 1a 10       	mov    esi,0x101adb4c
10033632:	f3 a5                	rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
10033634:	a4                   	movs   BYTE PTR es:[edi],BYTE PTR ds:[esi]
10033635:	6a 01                	push   0x1
10033637:	6a 40                	push   0x40
10033639:	6a 01                	push   0x1
1003363b:	8d 85 f0 fe ff ff    	lea    eax,[ebp-0x110]
10033641:	50                   	push   eax
10033642:	8d 8d 04 fd ff ff    	lea    ecx,[ebp-0x2fc]
10033648:	e8 83 c2 ff ff       	call   0x1002f8d0
1003364d:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
10033654:	c7 85 ec fd ff ff 0f 	mov    DWORD PTR [ebp-0x214],0xf
1003365b:	00 00 00 
1003365e:	c7 85 d0 fd ff ff 00 	mov    DWORD PTR [ebp-0x230],0x0
10033665:	00 00 00 
10033668:	c7 85 d4 fd ff ff 0f 	mov    DWORD PTR [ebp-0x22c],0xf
1003366f:	00 00 00 
10033672:	c6 85 c0 fd ff ff 00 	mov    BYTE PTR [ebp-0x240],0x0
10033679:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
1003367c:	8d 85 d8 fd ff ff    	lea    eax,[ebp-0x228]
10033682:	50                   	push   eax
10033683:	8d 85 04 fd ff ff    	lea    eax,[ebp-0x2fc]
10033689:	c6 45 fc 02          	mov    BYTE PTR [ebp-0x4],0x2
1003368d:	43                   	inc    ebx
1003368e:	c7 85 e8 fd ff ff 01 	mov    DWORD PTR [ebp-0x218],0x1
10033695:	00 00 00 
10033698:	50                   	push   eax
10033699:	88 9d d8 fd ff ff    	mov    BYTE PTR [ebp-0x228],bl
1003369f:	bf 01 00 00 00       	mov    edi,0x1
100336a4:	c6 85 d9 fd ff ff 00 	mov    BYTE PTR [ebp-0x227],0x0
100336ab:	e8 a0 be ff ff       	call   0x1002f550
100336b0:	83 c4 08             	add    esp,0x8
100336b3:	8b 08                	mov    ecx,DWORD PTR [eax]
100336b5:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
100336b8:	f6 44 01 0c 06       	test   BYTE PTR [ecx+eax*1+0xc],0x6
100336bd:	0f 85 94 00 00 00    	jne    0x10033757
100336c3:	3b fb                	cmp    edi,ebx
100336c5:	75 69                	jne    0x10033730
100336c7:	8b b5 e8 fd ff ff    	mov    esi,DWORD PTR [ebp-0x218]
100336cd:	81 fe fe 00 00 00    	cmp    esi,0xfe
100336d3:	76 19                	jbe    0x100336ee
100336d5:	6a 00                	push   0x0
100336d7:	6a 00                	push   0x0
100336d9:	6a 00                	push   0x0
100336db:	6a 00                	push   0x0
100336dd:	68 90 dc 1a 10       	push   0x101adc90
100336e2:	6a 04                	push   0x4
100336e4:	e8 77 48 0e 00       	call   0x10117f60
100336e9:	83 c4 18             	add    esp,0x18
100336ec:	eb 43                	jmp    0x10033731
100336ee:	83 bd ec fd ff ff 10 	cmp    DWORD PTR [ebp-0x214],0x10
100336f5:	8d 8d d8 fd ff ff    	lea    ecx,[ebp-0x228]
100336fb:	8d 95 f0 fd ff ff    	lea    edx,[ebp-0x210]
10033701:	0f 43 8d d8 fd ff ff 	cmovae ecx,DWORD PTR [ebp-0x228]
10033708:	2b d1                	sub    edx,ecx
1003370a:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
10033710:	8a 01                	mov    al,BYTE PTR [ecx]
10033712:	8d 49 01             	lea    ecx,[ecx+0x1]
10033715:	88 44 0a ff          	mov    BYTE PTR [edx+ecx*1-0x1],al
10033719:	84 c0                	test   al,al
1003371b:	75 f3                	jne    0x10033710
1003371d:	81 fe 00 01 00 00    	cmp    esi,0x100
10033723:	0f 83 b8 00 00 00    	jae    0x100337e1
10033729:	88 84 35 f0 fd ff ff 	mov    BYTE PTR [ebp+esi*1-0x210],al
10033730:	47                   	inc    edi
10033731:	8d 85 d8 fd ff ff    	lea    eax,[ebp-0x228]
10033737:	50                   	push   eax
10033738:	8d 85 04 fd ff ff    	lea    eax,[ebp-0x2fc]
1003373e:	50                   	push   eax
1003373f:	e8 0c be ff ff       	call   0x1002f550
10033744:	83 c4 08             	add    esp,0x8
10033747:	8b 08                	mov    ecx,DWORD PTR [eax]
10033749:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
1003374c:	f6 44 01 0c 06       	test   BYTE PTR [ecx+eax*1+0xc],0x6
10033751:	0f 84 6c ff ff ff    	je     0x100336c3
10033757:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003375c:	be 01 00 00 00       	mov    esi,0x1
10033761:	39 b0 90 00 00 00    	cmp    DWORD PTR [eax+0x90],esi
10033767:	7c 36                	jl     0x1003379f
10033769:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
10033770:	56                   	push   esi
10033771:	e8 0a 5f 0e 00       	call   0x10119680
10033776:	83 c4 04             	add    esp,0x4
10033779:	85 c0                	test   eax,eax
1003377b:	74 14                	je     0x10033791
1003377d:	6a 00                	push   0x0
1003377f:	6a 01                	push   0x1
10033781:	8d 8d f0 fd ff ff    	lea    ecx,[ebp-0x210]
10033787:	51                   	push   ecx
10033788:	50                   	push   eax
10033789:	e8 82 60 0e 00       	call   0x10119810
1003378e:	83 c4 10             	add    esp,0x10
10033791:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10033796:	46                   	inc    esi
10033797:	3b b0 90 00 00 00    	cmp    esi,DWORD PTR [eax+0x90]
1003379d:	7e d1                	jle    0x10033770
1003379f:	8b 85 ec fd ff ff    	mov    eax,DWORD PTR [ebp-0x214]
100337a5:	83 f8 10             	cmp    eax,0x10
100337a8:	72 10                	jb     0x100337ba
100337aa:	40                   	inc    eax
100337ab:	50                   	push   eax
100337ac:	ff b5 d8 fd ff ff    	push   DWORD PTR [ebp-0x228]
100337b2:	e8 d9 ba ff ff       	call   0x1002f290
100337b7:	83 c4 08             	add    esp,0x8
100337ba:	8d 8d 04 fd ff ff    	lea    ecx,[ebp-0x2fc]
100337c0:	e8 2b d1 ff ff       	call   0x100308f0
100337c5:	8b 4d f4             	mov    ecx,DWORD PTR [ebp-0xc]
100337c8:	64 89 0d 00 00 00 00 	mov    DWORD PTR fs:0x0,ecx
100337cf:	59                   	pop    ecx
100337d0:	5f                   	pop    edi
100337d1:	5e                   	pop    esi
100337d2:	5b                   	pop    ebx
100337d3:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
100337d6:	33 cd                	xor    ecx,ebp
100337d8:	e8 d6 a3 10 00       	call   0x1013dbb3
100337dd:	8b e5                	mov    esp,ebp
100337df:	5d                   	pop    ebp
100337e0:	c3                   	ret
100337e1:	e8 62 a5 10 00       	call   0x1013dd48
