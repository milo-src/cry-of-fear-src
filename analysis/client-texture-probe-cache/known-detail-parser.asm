
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1006a420 <.text+0x69420>:
1006a420:	55                   	push   ebp
1006a421:	8b ec                	mov    ebp,esp
1006a423:	81 ec 90 03 00 00    	sub    esp,0x390
1006a429:	a1 00 06 19 10       	mov    eax,ds:0x10190600
1006a42e:	33 c5                	xor    eax,ebp
1006a430:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1006a433:	c7 05 50 81 4e 10 00 	mov    DWORD PTR ds:0x104e8150,0x0
1006a43a:	00 00 00 
1006a43d:	ff 15 30 27 1b 10    	call   DWORD PTR ds:0x101b2730
1006a443:	8d 95 7c fe ff ff    	lea    edx,[ebp-0x184]
1006a449:	2b d0                	sub    edx,eax
1006a44b:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
1006a450:	8a 08                	mov    cl,BYTE PTR [eax]
1006a452:	8d 40 01             	lea    eax,[eax+0x1]
1006a455:	88 4c 02 ff          	mov    BYTE PTR [edx+eax*1-0x1],cl
1006a459:	84 c9                	test   cl,cl
1006a45b:	75 f3                	jne    0x1006a450
1006a45d:	68 ec e0 14 10       	push   0x1014e0ec
1006a462:	e8 69 30 01 00       	call   0x1007d4d0
1006a467:	8d 8d 7c fe ff ff    	lea    ecx,[ebp-0x184]
1006a46d:	83 c4 04             	add    esp,0x4
1006a470:	8d 51 01             	lea    edx,[ecx+0x1]
1006a473:	8a 01                	mov    al,BYTE PTR [ecx]
1006a475:	41                   	inc    ecx
1006a476:	84 c0                	test   al,al
1006a478:	75 f9                	jne    0x1006a473
1006a47a:	2b ca                	sub    ecx,edx
1006a47c:	75 1d                	jne    0x1006a49b
1006a47e:	68 0c e1 14 10       	push   0x1014e10c
1006a483:	e8 78 2f 01 00       	call   0x1007d400
1006a488:	83 c4 04             	add    esp,0x4
1006a48b:	33 c0                	xor    eax,eax
1006a48d:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1006a490:	33 cd                	xor    ecx,ebp
1006a492:	e8 29 9e 04 00       	call   0x100b42c0
1006a497:	8b e5                	mov    esp,ebp
1006a499:	5d                   	pop    ebp
1006a49a:	c3                   	ret
1006a49b:	83 c1 fc             	add    ecx,0xfffffffc
1006a49e:	81 f9 00 01 00 00    	cmp    ecx,0x100
1006a4a4:	0f 83 32 02 00 00    	jae    0x1006a6dc
1006a4aa:	c6 84 0d 7c fe ff ff 	mov    BYTE PTR [ebp+ecx*1-0x184],0x0
1006a4b1:	00 
1006a4b2:	8d 8d 7c fe ff ff    	lea    ecx,[ebp-0x184]
1006a4b8:	49                   	dec    ecx
1006a4b9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
1006a4c0:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
1006a4c3:	8d 49 01             	lea    ecx,[ecx+0x1]
1006a4c6:	84 c0                	test   al,al
1006a4c8:	75 f6                	jne    0x1006a4c0
1006a4ca:	a1 48 e1 14 10       	mov    eax,ds:0x1014e148
1006a4cf:	89 01                	mov    DWORD PTR [ecx],eax
1006a4d1:	a1 4c e1 14 10       	mov    eax,ds:0x1014e14c
1006a4d6:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
1006a4d9:	a1 50 e1 14 10       	mov    eax,ds:0x1014e150
1006a4de:	6a 00                	push   0x0
1006a4e0:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1006a4e3:	8d 85 7c fe ff ff    	lea    eax,[ebp-0x184]
1006a4e9:	6a 05                	push   0x5
1006a4eb:	50                   	push   eax
1006a4ec:	ff 15 44 27 1b 10    	call   DWORD PTR ds:0x101b2744
1006a4f2:	83 c4 0c             	add    esp,0xc
1006a4f5:	89 85 70 fc ff ff    	mov    DWORD PTR [ebp-0x390],eax
1006a4fb:	85 c0                	test   eax,eax
1006a4fd:	75 24                	jne    0x1006a523
1006a4ff:	8d 85 7c fe ff ff    	lea    eax,[ebp-0x184]
1006a505:	50                   	push   eax
1006a506:	68 54 e1 14 10       	push   0x1014e154
1006a50b:	e8 f0 2e 01 00       	call   0x1007d400
1006a510:	83 c4 08             	add    esp,0x8
1006a513:	33 c0                	xor    eax,eax
1006a515:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1006a518:	33 cd                	xor    ecx,ebp
1006a51a:	e8 a1 9d 04 00       	call   0x100b42c0
1006a51f:	8b e5                	mov    esp,ebp
1006a521:	5d                   	pop    ebp
1006a522:	c3                   	ret
1006a523:	53                   	push   ebx
1006a524:	56                   	push   esi
1006a525:	57                   	push   edi
1006a526:	c7 05 50 81 4e 10 00 	mov    DWORD PTR ds:0x104e8150,0x0
1006a52d:	00 00 00 
1006a530:	8b d8                	mov    ebx,eax
1006a532:	8d 85 7c fc ff ff    	lea    eax,[ebp-0x384]
1006a538:	50                   	push   eax
1006a539:	53                   	push   ebx
1006a53a:	ff 15 48 27 1b 10    	call   DWORD PTR ds:0x101b2748
1006a540:	83 c4 08             	add    esp,0x8
1006a543:	85 c0                	test   eax,eax
1006a545:	0f 84 6c 01 00 00    	je     0x1006a6b7
1006a54b:	8d 8d 7c fd ff ff    	lea    ecx,[ebp-0x284]
1006a551:	51                   	push   ecx
1006a552:	50                   	push   eax
1006a553:	ff 15 48 27 1b 10    	call   DWORD PTR ds:0x101b2748
1006a559:	83 c4 08             	add    esp,0x8
1006a55c:	85 c0                	test   eax,eax
1006a55e:	0f 84 53 01 00 00    	je     0x1006a6b7
1006a564:	8d 4d bc             	lea    ecx,[ebp-0x44]
1006a567:	51                   	push   ecx
1006a568:	50                   	push   eax
1006a569:	ff 15 48 27 1b 10    	call   DWORD PTR ds:0x101b2748
1006a56f:	83 c4 08             	add    esp,0x8
1006a572:	85 c0                	test   eax,eax
1006a574:	0f 84 3d 01 00 00    	je     0x1006a6b7
1006a57a:	8d 8d 7c ff ff ff    	lea    ecx,[ebp-0x84]
1006a580:	51                   	push   ecx
1006a581:	50                   	push   eax
1006a582:	ff 15 48 27 1b 10    	call   DWORD PTR ds:0x101b2748
1006a588:	8b d8                	mov    ebx,eax
1006a58a:	83 c4 08             	add    esp,0x8
1006a58d:	85 db                	test   ebx,ebx
1006a58f:	0f 84 22 01 00 00    	je     0x1006a6b7
1006a595:	8d 45 bc             	lea    eax,[ebp-0x44]
1006a598:	50                   	push   eax
1006a599:	e8 fe f4 08 00       	call   0x100f9a9c
1006a59e:	89 85 78 fc ff ff    	mov    DWORD PTR [ebp-0x388],eax
1006a5a4:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1006a5aa:	50                   	push   eax
1006a5ab:	e8 ec f4 08 00       	call   0x100f9a9c
1006a5b0:	8d 8d 7c fc ff ff    	lea    ecx,[ebp-0x384]
1006a5b6:	89 85 74 fc ff ff    	mov    DWORD PTR [ebp-0x38c],eax
1006a5bc:	83 c4 08             	add    esp,0x8
1006a5bf:	8d 51 01             	lea    edx,[ecx+0x1]
1006a5c2:	8a 01                	mov    al,BYTE PTR [ecx]
1006a5c4:	41                   	inc    ecx
1006a5c5:	84 c0                	test   al,al
1006a5c7:	75 f9                	jne    0x1006a5c2
1006a5c9:	2b ca                	sub    ecx,edx
1006a5cb:	83 f9 10             	cmp    ecx,0x10
1006a5ce:	0f 87 8b 00 00 00    	ja     0x1006a65f
1006a5d4:	8d 8d 7c fd ff ff    	lea    ecx,[ebp-0x284]
1006a5da:	8d 51 01             	lea    edx,[ecx+0x1]
1006a5dd:	0f 1f 00             	nop    DWORD PTR [eax]
1006a5e0:	8a 01                	mov    al,BYTE PTR [ecx]
1006a5e2:	41                   	inc    ecx
1006a5e3:	84 c0                	test   al,al
1006a5e5:	75 f9                	jne    0x1006a5e0
1006a5e7:	2b ca                	sub    ecx,edx
1006a5e9:	83 f9 20             	cmp    ecx,0x20
1006a5ec:	77 71                	ja     0x1006a65f
1006a5ee:	8b 15 50 81 4e 10    	mov    edx,DWORD PTR ds:0x104e8150
1006a5f4:	8d 8d 7c fc ff ff    	lea    ecx,[ebp-0x384]
1006a5fa:	8b f9                	mov    edi,ecx
1006a5fc:	8d 34 d5 00 00 00 00 	lea    esi,[edx*8+0x0]
1006a603:	2b f2                	sub    esi,edx
1006a605:	c1 e6 03             	shl    esi,0x3
1006a608:	8b c6                	mov    eax,esi
1006a60a:	2b c7                	sub    eax,edi
1006a60c:	8d b8 50 11 4e 10    	lea    edi,[eax+0x104e1150]
1006a612:	8a 01                	mov    al,BYTE PTR [ecx]
1006a614:	8d 49 01             	lea    ecx,[ecx+0x1]
1006a617:	88 44 0f ff          	mov    BYTE PTR [edi+ecx*1-0x1],al
1006a61b:	84 c0                	test   al,al
1006a61d:	75 f3                	jne    0x1006a612
1006a61f:	8d 8d 7c fd ff ff    	lea    ecx,[ebp-0x284]
1006a625:	8b c6                	mov    eax,esi
1006a627:	8b f9                	mov    edi,ecx
1006a629:	2b c7                	sub    eax,edi
1006a62b:	8d b8 60 11 4e 10    	lea    edi,[eax+0x104e1160]
1006a631:	8a 01                	mov    al,BYTE PTR [ecx]
1006a633:	8d 49 01             	lea    ecx,[ecx+0x1]
1006a636:	88 44 0f ff          	mov    BYTE PTR [edi+ecx*1-0x1],al
1006a63a:	84 c0                	test   al,al
1006a63c:	75 f3                	jne    0x1006a631
1006a63e:	8b 85 78 fc ff ff    	mov    eax,DWORD PTR [ebp-0x388]
1006a644:	42                   	inc    edx
1006a645:	89 86 80 11 4e 10    	mov    DWORD PTR [esi+0x104e1180],eax
1006a64b:	8b 85 74 fc ff ff    	mov    eax,DWORD PTR [ebp-0x38c]
1006a651:	89 86 84 11 4e 10    	mov    DWORD PTR [esi+0x104e1184],eax
1006a657:	89 15 50 81 4e 10    	mov    DWORD PTR ds:0x104e8150,edx
1006a65d:	eb 38                	jmp    0x1006a697
1006a65f:	8d 85 7c fe ff ff    	lea    eax,[ebp-0x184]
1006a665:	50                   	push   eax
1006a666:	68 a0 e1 14 10       	push   0x1014e1a0
1006a66b:	e8 90 2d 01 00       	call   0x1007d400
1006a670:	8d 85 7c fd ff ff    	lea    eax,[ebp-0x284]
1006a676:	50                   	push   eax
1006a677:	8d 85 7c fc ff ff    	lea    eax,[ebp-0x384]
1006a67d:	50                   	push   eax
1006a67e:	ff 35 50 81 4e 10    	push   DWORD PTR ds:0x104e8150
1006a684:	68 d4 e1 14 10       	push   0x1014e1d4
1006a689:	e8 72 2d 01 00       	call   0x1007d400
1006a68e:	8b 15 50 81 4e 10    	mov    edx,DWORD PTR ds:0x104e8150
1006a694:	83 c4 18             	add    esp,0x18
1006a697:	81 fa 00 02 00 00    	cmp    edx,0x200
1006a69d:	0f 8c 8f fe ff ff    	jl     0x1006a532
1006a6a3:	8d 85 7c fe ff ff    	lea    eax,[ebp-0x184]
1006a6a9:	50                   	push   eax
1006a6aa:	68 70 e1 14 10       	push   0x1014e170
1006a6af:	e8 4c 2d 01 00       	call   0x1007d400
1006a6b4:	83 c4 08             	add    esp,0x8
1006a6b7:	ff b5 70 fc ff ff    	push   DWORD PTR [ebp-0x390]
1006a6bd:	ff 15 4c 27 1b 10    	call   DWORD PTR ds:0x101b274c
1006a6c3:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1006a6c6:	83 c4 04             	add    esp,0x4
1006a6c9:	33 cd                	xor    ecx,ebp
1006a6cb:	b8 01 00 00 00       	mov    eax,0x1
1006a6d0:	5f                   	pop    edi
1006a6d1:	5e                   	pop    esi
1006a6d2:	5b                   	pop    ebx
1006a6d3:	e8 e8 9b 04 00       	call   0x100b42c0
1006a6d8:	8b e5                	mov    esp,ebp
1006a6da:	5d                   	pop    ebp
1006a6db:	c3                   	ret
1006a6dc:	e8 cd a4 04 00       	call   0x100b4bae
