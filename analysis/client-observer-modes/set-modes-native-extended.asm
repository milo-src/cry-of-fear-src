
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10077540 <.text+0x76540>:
10077540:	55                   	push   ebp
10077541:	8b ec                	mov    ebp,esp
10077543:	81 ec 84 00 00 00    	sub    esp,0x84
10077549:	a1 00 06 19 10       	mov    eax,ds:0x10190600
1007754e:	33 c5                	xor    eax,ebp
10077550:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10077553:	53                   	push   ebx
10077554:	56                   	push   esi
10077555:	57                   	push   edi
10077556:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10077559:	8b f1                	mov    esi,ecx
1007755b:	8b 4d 0c             	mov    ecx,DWORD PTR [ebp+0xc]
1007755e:	83 ff ff             	cmp    edi,0xffffffff
10077561:	0f 44 3d b8 93 55 10 	cmove  edi,DWORD PTR ds:0x105593b8
10077568:	8b 86 10 0f 00 00    	mov    eax,DWORD PTR [esi+0xf10]
1007756e:	83 f9 ff             	cmp    ecx,0xffffffff
10077571:	75 05                	jne    0x10077578
10077573:	f3 0f 2c 48 0c       	cvttss2si ecx,DWORD PTR [eax+0xc]
10077578:	66 0f 6e c1          	movd   xmm0,ecx
1007757c:	8d 5f ff             	lea    ebx,[edi-0x1]
1007757f:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10077582:	f3 0f 11 40 0c       	movss  DWORD PTR [eax+0xc],xmm0
10077587:	83 fb 05             	cmp    ebx,0x5
1007758a:	0f 87 24 02 00 00    	ja     0x100777b4
10077590:	3b 3d b8 93 55 10    	cmp    edi,DWORD PTR ds:0x105593b8
10077596:	0f 84 26 02 00 00    	je     0x100777c2
1007759c:	ff 15 68 27 1b 10    	call   DWORD PTR ds:0x101b2768
100775a2:	85 c0                	test   eax,eax
100775a4:	0f 84 18 02 00 00    	je     0x100777c2
100775aa:	8b 0d bc 93 55 10    	mov    ecx,DWORD PTR ds:0x105593bc
100775b0:	85 c9                	test   ecx,ecx
100775b2:	75 48                	jne    0x100775fc
100775b4:	83 ff 03             	cmp    edi,0x3
100775b7:	74 43                	je     0x100775fc
100775b9:	ff b6 74 12 00 00    	push   DWORD PTR [esi+0x1274]
100775bf:	ff 15 dc 26 1b 10    	call   DWORD PTR ds:0x101b26dc
100775c5:	83 c4 04             	add    esp,0x4
100775c8:	8b ce                	mov    ecx,esi
100775ca:	50                   	push   eax
100775cb:	e8 70 f8 ff ff       	call   0x10076e40
100775d0:	84 c0                	test   al,al
100775d2:	74 19                	je     0x100775ed
100775d4:	8b 8e 74 12 00 00    	mov    ecx,DWORD PTR [esi+0x1274]
100775da:	89 0d bc 93 55 10    	mov    DWORD PTR ds:0x105593bc,ecx
100775e0:	8b 86 78 12 00 00    	mov    eax,DWORD PTR [esi+0x1278]
100775e6:	a3 c0 93 55 10       	mov    ds:0x105593c0,eax
100775eb:	eb 0f                	jmp    0x100775fc
100775ed:	6a 00                	push   0x0
100775ef:	8b ce                	mov    ecx,esi
100775f1:	e8 6a f2 ff ff       	call   0x10076860
100775f6:	8b 0d bc 93 55 10    	mov    ecx,DWORD PTR ds:0x105593bc
100775fc:	ff 24 9d d8 77 07 10 	jmp    DWORD PTR [ebx*4+0x100777d8]
10077603:	c7 05 b8 93 55 10 01 	mov    DWORD PTR ds:0x105593b8,0x1
1007760a:	00 00 00 
1007760d:	e9 86 01 00 00       	jmp    0x10077798
10077612:	c7 05 b8 93 55 10 02 	mov    DWORD PTR ds:0x105593b8,0x2
10077619:	00 00 00 
1007761c:	e9 77 01 00 00       	jmp    0x10077798
10077621:	c7 05 b8 93 55 10 03 	mov    DWORD PTR ds:0x105593b8,0x3
10077628:	00 00 00 
1007762b:	85 c9                	test   ecx,ecx
1007762d:	74 48                	je     0x10077677
1007762f:	68 4c 95 55 10       	push   0x1055954c
10077634:	68 40 95 55 10       	push   0x10559540
10077639:	68 d8 95 55 10       	push   0x105595d8
1007763e:	51                   	push   ecx
1007763f:	e8 5c ae 03 00       	call   0x100b24a0
10077644:	83 c4 10             	add    esp,0x10
10077647:	80 3d 7c d2 18 10 00 	cmp    BYTE PTR ds:0x1018d27c,0x0
1007764e:	75 0e                	jne    0x1007765e
10077650:	68 4c 95 55 10       	push   0x1055954c
10077655:	ff 15 94 26 1b 10    	call   DWORD PTR ds:0x101b2694
1007765b:	83 c4 04             	add    esp,0x4
1007765e:	c7 05 d4 b5 55 10 01 	mov    DWORD PTR ds:0x1055b5d4,0x1
10077665:	00 00 00 
10077668:	e9 14 01 00 00       	jmp    0x10077781
1007766d:	c7 05 b8 93 55 10 04 	mov    DWORD PTR ds:0x105593b8,0x4
10077674:	00 00 00 
10077677:	68 ff 00 00 00       	push   0xff
1007767c:	68 ff 00 00 00       	push   0xff
10077681:	68 ff 00 00 00       	push   0xff
10077686:	83 ec 10             	sub    esp,0x10
10077689:	c7 86 54 12 00 00 18 	mov    DWORD PTR [esi+0x1254],0x18
10077690:	00 00 00 
10077693:	8b c4                	mov    eax,esp
10077695:	c7 86 5c 12 00 00 00 	mov    DWORD PTR [esi+0x125c],0x0
1007769c:	00 00 00 
1007769f:	c7 86 58 12 00 00 30 	mov    DWORD PTR [esi+0x1258],0x30
100776a6:	00 00 00 
100776a9:	c7 86 60 12 00 00 18 	mov    DWORD PTR [esi+0x1260],0x18
100776b0:	00 00 00 
100776b3:	ff b6 50 12 00 00    	push   DWORD PTR [esi+0x1250]
100776b9:	0f 10 86 54 12 00 00 	movups xmm0,XMMWORD PTR [esi+0x1254]
100776c0:	0f 11 00             	movups XMMWORD PTR [eax],xmm0
100776c3:	ff 15 3c 26 1b 10    	call   DWORD PTR ds:0x101b263c
100776c9:	83 c4 20             	add    esp,0x20
100776cc:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
100776d2:	ff 35 b8 93 55 10    	push   DWORD PTR ds:0x105593b8
100776d8:	68 f0 f5 14 10       	push   0x1014f5f0
100776dd:	50                   	push   eax
100776de:	e8 1d 52 f9 ff       	call   0x1000c900
100776e3:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
100776e9:	50                   	push   eax
100776ea:	e8 41 a1 01 00       	call   0x10091830
100776ef:	50                   	push   eax
100776f0:	6a 04                	push   0x4
100776f2:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
100776f8:	68 00 f6 14 10       	push   0x1014f600
100776fd:	50                   	push   eax
100776fe:	e8 fd 51 f9 ff       	call   0x1000c900
10077703:	8d 8d 7c ff ff ff    	lea    ecx,[ebp-0x84]
10077709:	83 c4 20             	add    esp,0x20
1007770c:	8d 51 01             	lea    edx,[ecx+0x1]
1007770f:	90                   	nop
10077710:	8a 01                	mov    al,BYTE PTR [ecx]
10077712:	41                   	inc    ecx
10077713:	84 c0                	test   al,al
10077715:	75 f9                	jne    0x10077710
10077717:	2b ca                	sub    ecx,edx
10077719:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1007771f:	50                   	push   eax
10077720:	8d 41 01             	lea    eax,[ecx+0x1]
10077723:	b9 9c f1 18 10       	mov    ecx,0x1018f19c
10077728:	50                   	push   eax
10077729:	6a 00                	push   0x0
1007772b:	e8 a0 a2 01 00       	call   0x100919d0
10077730:	5f                   	pop    edi
10077731:	5e                   	pop    esi
10077732:	5b                   	pop    ebx
10077733:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
10077736:	33 cd                	xor    ecx,ebp
10077738:	e8 83 cb 03 00       	call   0x100b42c0
1007773d:	8b e5                	mov    esp,ebp
1007773f:	5d                   	pop    ebp
10077740:	c2 08 00             	ret    0x8
10077743:	c7 05 b8 93 55 10 05 	mov    DWORD PTR ds:0x105593b8,0x5
1007774a:	00 00 00 
1007774d:	eb 0a                	jmp    0x10077759
1007774f:	c7 05 b8 93 55 10 06 	mov    DWORD PTR ds:0x105593b8,0x6
10077756:	00 00 00 
10077759:	8b 86 c8 05 00 00    	mov    eax,DWORD PTR [esi+0x5c8]
1007775f:	f3 0f 7e 86 bc 05 00 	movq   xmm0,QWORD PTR [esi+0x5bc]
10077766:	00 
10077767:	89 86 f0 0e 00 00    	mov    DWORD PTR [esi+0xef0],eax
1007776d:	8b 86 c4 05 00 00    	mov    eax,DWORD PTR [esi+0x5c4]
10077773:	66 0f d6 86 f4 0e 00 	movq   QWORD PTR [esi+0xef4],xmm0
1007777a:	00 
1007777b:	89 86 fc 0e 00 00    	mov    DWORD PTR [esi+0xefc],eax
10077781:	a1 b8 93 55 10       	mov    eax,ds:0x105593b8
10077786:	83 f8 04             	cmp    eax,0x4
10077789:	0f 84 e8 fe ff ff    	je     0x10077677
1007778f:	83 f8 03             	cmp    eax,0x3
10077792:	0f 84 df fe ff ff    	je     0x10077677
10077798:	6a 00                	push   0x0
1007779a:	6a 00                	push   0x0
1007779c:	6a 00                	push   0x0
1007779e:	83 ec 10             	sub    esp,0x10
100777a1:	0f 57 c0             	xorps  xmm0,xmm0
100777a4:	8b c4                	mov    eax,esp
100777a6:	0f 11 86 54 12 00 00 	movups XMMWORD PTR [esi+0x1254],xmm0
100777ad:	6a 00                	push   0x0
100777af:	e9 05 ff ff ff       	jmp    0x100776b9
100777b4:	68 d4 f5 14 10       	push   0x1014f5d4
100777b9:	ff 15 a8 26 1b 10    	call   DWORD PTR ds:0x101b26a8
100777bf:	83 c4 04             	add    esp,0x4
100777c2:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100777c5:	5f                   	pop    edi
100777c6:	5e                   	pop    esi
100777c7:	33 cd                	xor    ecx,ebp
100777c9:	5b                   	pop    ebx
100777ca:	e8 f1 ca 03 00       	call   0x100b42c0
100777cf:	8b e5                	mov    esp,ebp
100777d1:	5d                   	pop    ebp
100777d2:	c2 08 00             	ret    0x8
