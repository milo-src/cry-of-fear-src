
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002c4b0 <.text+0x2b4b0>:
1002c4b0:	55                   	push   ebp
1002c4b1:	8b ec                	mov    ebp,esp
1002c4b3:	56                   	push   esi
1002c4b4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1002c4b7:	57                   	push   edi
1002c4b8:	8b f9                	mov    edi,ecx
1002c4ba:	85 f6                	test   esi,esi
1002c4bc:	0f 84 98 02 00 00    	je     0x1002c75a
1002c4c2:	8b 06                	mov    eax,DWORD PTR [esi]
1002c4c4:	8b ce                	mov    ecx,esi
1002c4c6:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1002c4cc:	85 c0                	test   eax,eax
1002c4ce:	0f 84 86 02 00 00    	je     0x1002c75a
1002c4d4:	ff 76 04             	push   DWORD PTR [esi+0x4]
1002c4d7:	e8 04 61 fe ff       	call   0x100125e0
1002c4dc:	8b f0                	mov    esi,eax
1002c4de:	83 c4 04             	add    esp,0x4
1002c4e1:	85 f6                	test   esi,esi
1002c4e3:	0f 84 71 02 00 00    	je     0x1002c75a
1002c4e9:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1002c4ec:	83 b9 ec 01 00 00 00 	cmp    DWORD PTR [ecx+0x1ec],0x0
1002c4f3:	0f 84 61 02 00 00    	je     0x1002c75a
1002c4f9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002c4fc:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
1002c502:	89 81 9c 01 00 00    	mov    DWORD PTR [ecx+0x19c],eax
1002c508:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002c50b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002c511:	6a 00                	push   0x0
1002c513:	ff 35 44 65 22 10    	push   DWORD PTR ds:0x10226544
1002c519:	6a 01                	push   0x1
1002c51b:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1002c521:	6a 00                	push   0x0
1002c523:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1002c529:	6a 01                	push   0x1
1002c52b:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1002c531:	83 c4 14             	add    esp,0x14
1002c534:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1002c53b:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1002c541:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002c544:	8b 88 ec 01 00 00    	mov    ecx,DWORD PTR [eax+0x1ec]
1002c54a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002c54f:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1002c555:	51                   	push   ecx
1002c556:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1002c55c:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1002c562:	68 84 cb 1a 10       	push   0x101acb84
1002c567:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
1002c56d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002c570:	83 c4 08             	add    esp,0x8
1002c573:	d9 98 68 02 00 00    	fstp   DWORD PTR [eax+0x268]
1002c579:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002c57c:	f3 0f 10 80 68 02 00 	movss  xmm0,DWORD PTR [eax+0x268]
1002c583:	00 
1002c584:	0f 5a c0             	cvtps2pd xmm0,xmm0
1002c587:	f2 0f 59 05 18 1e 1a 	mulsd  xmm0,QWORD PTR ds:0x101a1e18
1002c58e:	10 
1002c58f:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1002c593:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002c598:	68 84 cb 1a 10       	push   0x101acb84
1002c59d:	ff 15 34 30 22 10    	call   DWORD PTR ds:0x10223034
1002c5a3:	83 8e 00 25 00 00 08 	or     DWORD PTR [esi+0x2500],0x8
1002c5aa:	83 c4 08             	add    esp,0x8
1002c5ad:	80 be e9 21 00 00 00 	cmp    BYTE PTR [esi+0x21e9],0x0
1002c5b4:	c7 86 b4 1e 00 00 01 	mov    DWORD PTR [esi+0x1eb4],0x1
1002c5bb:	00 00 00 
1002c5be:	74 0f                	je     0x1002c5cf
1002c5c0:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002c5c3:	c7 80 4c 02 00 00 01 	mov    DWORD PTR [eax+0x24c],0x1
1002c5ca:	00 00 00 
1002c5cd:	eb 07                	jmp    0x1002c5d6
1002c5cf:	c6 86 e9 21 00 00 01 	mov    BYTE PTR [esi+0x21e9],0x1
1002c5d6:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1002c5d9:	8b 81 a8 01 00 00    	mov    eax,DWORD PTR [ecx+0x1a8]
1002c5df:	84 c0                	test   al,al
1002c5e1:	79 0f                	jns    0x1002c5f2
1002c5e3:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002c5e6:	c7 80 50 02 00 00 01 	mov    DWORD PTR [eax+0x250],0x1
1002c5ed:	00 00 00 
1002c5f0:	eb 0b                	jmp    0x1002c5fd
1002c5f2:	0d 80 00 00 00       	or     eax,0x80
1002c5f7:	89 81 a8 01 00 00    	mov    DWORD PTR [ecx+0x1a8],eax
1002c5fd:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1002c600:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002c605:	f3 0f 10 81 5c 02 00 	movss  xmm0,DWORD PTR [ecx+0x25c]
1002c60c:	00 
1002c60d:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1002c611:	f3 0f 11 81 58 02 00 	movss  DWORD PTR [ecx+0x258],xmm0
1002c618:	00 
1002c619:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002c61c:	83 b8 d8 01 00 00 00 	cmp    DWORD PTR [eax+0x1d8],0x0
1002c623:	0f 85 df 00 00 00    	jne    0x1002c708
1002c629:	8b 80 48 02 00 00    	mov    eax,DWORD PTR [eax+0x248]
1002c62f:	83 f8 05             	cmp    eax,0x5
1002c632:	0f 87 15 01 00 00    	ja     0x1002c74d
1002c638:	ff 24 85 60 c7 02 10 	jmp    DWORD PTR [eax*4+0x1002c760]
1002c63f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002c642:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002c648:	6a 00                	push   0x0
1002c64a:	ff 35 58 66 22 10    	push   DWORD PTR ds:0x10226658
1002c650:	6a 01                	push   0x1
1002c652:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1002c658:	68 8c cb 1a 10       	push   0x101acb8c
1002c65d:	e9 d4 00 00 00       	jmp    0x1002c736
1002c662:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002c665:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002c66b:	6a 00                	push   0x0
1002c66d:	ff 35 58 66 22 10    	push   DWORD PTR ds:0x10226658
1002c673:	6a 01                	push   0x1
1002c675:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1002c67b:	68 ac cb 1a 10       	push   0x101acbac
1002c680:	e9 b1 00 00 00       	jmp    0x1002c736
1002c685:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002c688:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002c68e:	6a 00                	push   0x0
1002c690:	ff 35 58 66 22 10    	push   DWORD PTR ds:0x10226658
1002c696:	6a 01                	push   0x1
1002c698:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1002c69e:	68 cc cb 1a 10       	push   0x101acbcc
1002c6a3:	e9 8e 00 00 00       	jmp    0x1002c736
1002c6a8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002c6ab:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002c6b1:	6a 00                	push   0x0
1002c6b3:	ff 35 58 66 22 10    	push   DWORD PTR ds:0x10226658
1002c6b9:	6a 01                	push   0x1
1002c6bb:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1002c6c1:	68 ec cb 1a 10       	push   0x101acbec
1002c6c6:	eb 6e                	jmp    0x1002c736
1002c6c8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002c6cb:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002c6d1:	6a 00                	push   0x0
1002c6d3:	ff 35 58 66 22 10    	push   DWORD PTR ds:0x10226658
1002c6d9:	6a 01                	push   0x1
1002c6db:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1002c6e1:	68 0c cc 1a 10       	push   0x101acc0c
1002c6e6:	eb 4e                	jmp    0x1002c736
1002c6e8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002c6eb:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002c6f1:	6a 00                	push   0x0
1002c6f3:	ff 35 58 66 22 10    	push   DWORD PTR ds:0x10226658
1002c6f9:	6a 01                	push   0x1
1002c6fb:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1002c701:	68 2c cc 1a 10       	push   0x101acc2c
1002c706:	eb 2e                	jmp    0x1002c736
1002c708:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002c70b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002c711:	6a 00                	push   0x0
1002c713:	ff 35 58 66 22 10    	push   DWORD PTR ds:0x10226658
1002c719:	6a 01                	push   0x1
1002c71b:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1002c721:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002c724:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
1002c72a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002c72f:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1002c735:	51                   	push   ecx
1002c736:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1002c73c:	6a 00                	push   0x0
1002c73e:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1002c744:	83 c4 18             	add    esp,0x18
1002c747:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1002c74d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002c750:	c7 80 60 02 00 00 00 	mov    DWORD PTR [eax+0x260],0x40a00000
1002c757:	00 a0 40 
1002c75a:	5f                   	pop    edi
1002c75b:	5e                   	pop    esi
1002c75c:	5d                   	pop    ebp
1002c75d:	c2 10 00             	ret    0x10
