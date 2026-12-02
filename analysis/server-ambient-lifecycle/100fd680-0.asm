
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100fd680 <.text+0xfc680>:
100fd680:	56                   	push   esi
100fd681:	8b f1                	mov    esi,ecx
100fd683:	57                   	push   edi
100fd684:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100fd687:	8b 90 d8 01 00 00    	mov    edx,DWORD PTR [eax+0x1d8]
100fd68d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100fd692:	8b b8 98 00 00 00    	mov    edi,DWORD PTR [eax+0x98]
100fd698:	03 fa                	add    edi,edx
100fd69a:	85 d2                	test   edx,edx
100fd69c:	74 21                	je     0x100fd6bf
100fd69e:	8b cf                	mov    ecx,edi
100fd6a0:	8d 51 01             	lea    edx,[ecx+0x1]
100fd6a3:	8a 01                	mov    al,BYTE PTR [ecx]
100fd6a5:	41                   	inc    ecx
100fd6a6:	84 c0                	test   al,al
100fd6a8:	75 f9                	jne    0x100fd6a3
100fd6aa:	2b ca                	sub    ecx,edx
100fd6ac:	83 f9 01             	cmp    ecx,0x1
100fd6af:	76 0e                	jbe    0x100fd6bf
100fd6b1:	80 3f 21             	cmp    BYTE PTR [edi],0x21
100fd6b4:	74 09                	je     0x100fd6bf
100fd6b6:	57                   	push   edi
100fd6b7:	e8 74 93 01 00       	call   0x10116a30
100fd6bc:	83 c4 04             	add    esp,0x4
100fd6bf:	8b ce                	mov    ecx,esi
100fd6c1:	e8 fa f5 ff ff       	call   0x100fccc0
100fd6c6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100fd6c9:	f6 80 a4 01 00 00 10 	test   BYTE PTR [eax+0x1a4],0x10
100fd6d0:	75 13                	jne    0x100fd6e5
100fd6d2:	83 be 48 01 00 00 00 	cmp    DWORD PTR [esi+0x148],0x0
100fd6d9:	74 0a                	je     0x100fd6e5
100fd6db:	c7 86 44 01 00 00 01 	mov    DWORD PTR [esi+0x144],0x1
100fd6e2:	00 00 00 
100fd6e5:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
100fd6eb:	85 c9                	test   ecx,ecx
100fd6ed:	74 5d                	je     0x100fd74c
100fd6ef:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100fd6f4:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100fd6fa:	03 c1                	add    eax,ecx
100fd6fc:	50                   	push   eax
100fd6fd:	6a 00                	push   0x0
100fd6ff:	e8 8c ae 01 00       	call   0x10118590
100fd704:	83 c4 08             	add    esp,0x8
100fd707:	85 c0                	test   eax,eax
100fd709:	75 32                	jne    0x100fd73d
100fd70b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100fd710:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100fd713:	8b 88 98 00 00 00    	mov    ecx,DWORD PTR [eax+0x98]
100fd719:	8b 82 cc 01 00 00    	mov    eax,DWORD PTR [edx+0x1cc]
100fd71f:	03 c1                	add    eax,ecx
100fd721:	50                   	push   eax
100fd722:	8b 82 d0 01 00 00    	mov    eax,DWORD PTR [edx+0x1d0]
100fd728:	03 c1                	add    eax,ecx
100fd72a:	50                   	push   eax
100fd72b:	68 60 e6 1d 10       	push   0x101de660
100fd730:	6a 01                	push   0x1
100fd732:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100fd738:	83 c4 10             	add    esp,0x10
100fd73b:	eb 0f                	jmp    0x100fd74c
100fd73d:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100fd740:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100fd746:	89 86 4c 01 00 00    	mov    DWORD PTR [esi+0x14c],eax
100fd74c:	83 be 44 01 00 00 00 	cmp    DWORD PTR [esi+0x144],0x0
100fd753:	0f 84 89 00 00 00    	je     0x100fd7e2
100fd759:	83 be 4c 01 00 00 00 	cmp    DWORD PTR [esi+0x14c],0x0
100fd760:	75 6a                	jne    0x100fd7cc
100fd762:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100fd765:	f6 81 a4 01 00 00 40 	test   BYTE PTR [ecx+0x1a4],0x40
100fd76c:	75 5e                	jne    0x100fd7cc
100fd76e:	ff b6 1c 01 00 00    	push   DWORD PTR [esi+0x11c]
100fd774:	f3 0f 10 86 dc 00 00 	movss  xmm0,DWORD PTR [esi+0xdc]
100fd77b:	00 
100fd77c:	8d 41 08             	lea    eax,[ecx+0x8]
100fd77f:	68 00 01 00 00       	push   0x100
100fd784:	83 ec 08             	sub    esp,0x8
100fd787:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
100fd78d:	66 0f 6e 86 2c 01 00 	movd   xmm0,DWORD PTR [esi+0x12c]
100fd794:	00 
100fd795:	f3 0f e6 c0          	cvtdq2pd xmm0,xmm0
100fd799:	f2 0f 59 05 f0 46 1a 	mulsd  xmm0,QWORD PTR ds:0x101a46f0
100fd7a0:	10 
100fd7a1:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100fd7a5:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100fd7aa:	57                   	push   edi
100fd7ab:	50                   	push   eax
100fd7ac:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100fd7b2:	e8 f9 aa 01 00       	call   0x101182b0
100fd7b7:	8b 06                	mov    eax,DWORD PTR [esi]
100fd7b9:	83 c4 1c             	add    esp,0x1c
100fd7bc:	51                   	push   ecx
100fd7bd:	8b ce                	mov    ecx,esi
100fd7bf:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100fd7c6:	ff 50 08             	call   DWORD PTR [eax+0x8]
100fd7c9:	5f                   	pop    edi
100fd7ca:	5e                   	pop    esi
100fd7cb:	c3                   	ret
100fd7cc:	8b 06                	mov    eax,DWORD PTR [esi]
100fd7ce:	51                   	push   ecx
100fd7cf:	8b ce                	mov    ecx,esi
100fd7d1:	c7 46 78 00 ed 0f 10 	mov    DWORD PTR [esi+0x78],0x100fed00
100fd7d8:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100fd7df:	ff 50 08             	call   DWORD PTR [eax+0x8]
100fd7e2:	5f                   	pop    edi
100fd7e3:	5e                   	pop    esi
100fd7e4:	c3                   	ret
