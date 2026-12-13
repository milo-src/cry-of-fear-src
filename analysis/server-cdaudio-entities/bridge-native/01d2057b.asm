
D:\Steam\steamapps\common\Cry of Fear\hw.dll:     file format pei-i386


Disassembly of section .text:

01d2057b <.text+0x1f57b>:
 1d2057b:	55                   	push   ebp
 1d2057c:	8b ec                	mov    ebp,esp
 1d2057e:	83 ec 18             	sub    esp,0x18
 1d20581:	89 4d f0             	mov    DWORD PTR [ebp-0x10],ecx
 1d20584:	e8 65 47 02 00       	call   0x1d44cee
 1d20589:	83 f8 02             	cmp    eax,0x2
 1d2058c:	7d 05                	jge    0x1d20593
 1d2058e:	e9 a5 04 00 00       	jmp    0x1d20a38
 1d20593:	6a 01                	push   0x1
 1d20595:	e8 64 47 02 00       	call   0x1d44cfe
 1d2059a:	83 c4 04             	add    esp,0x4
 1d2059d:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
 1d205a0:	68 8c 95 ea 01       	push   0x1ea958c
 1d205a5:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
 1d205a8:	50                   	push   eax
 1d205a9:	e8 92 ff 14 00       	call   0x1e70540
 1d205ae:	83 c4 08             	add    esp,0x8
 1d205b1:	85 c0                	test   eax,eax
 1d205b3:	75 0c                	jne    0x1d205c1
 1d205b5:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
 1d205b8:	c6 41 24 01          	mov    BYTE PTR [ecx+0x24],0x1
 1d205bc:	e9 77 04 00 00       	jmp    0x1d20a38
 1d205c1:	68 90 95 ea 01       	push   0x1ea9590
 1d205c6:	8b 55 fc             	mov    edx,DWORD PTR [ebp-0x4]
 1d205c9:	52                   	push   edx
 1d205ca:	e8 71 ff 14 00       	call   0x1e70540
 1d205cf:	83 c4 08             	add    esp,0x8
 1d205d2:	85 c0                	test   eax,eax
 1d205d4:	75 20                	jne    0x1d205f6
 1d205d6:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
 1d205d9:	33 c9                	xor    ecx,ecx
 1d205db:	8a 48 21             	mov    cl,BYTE PTR [eax+0x21]
 1d205de:	85 c9                	test   ecx,ecx
 1d205e0:	74 08                	je     0x1d205ea
 1d205e2:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
 1d205e5:	e8 71 09 00 00       	call   0x1d20f5b
 1d205ea:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
 1d205ed:	c6 42 24 00          	mov    BYTE PTR [edx+0x24],0x0
 1d205f1:	e9 42 04 00 00       	jmp    0x1d20a38
 1d205f6:	68 94 95 ea 01       	push   0x1ea9594
 1d205fb:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
 1d205fe:	50                   	push   eax
 1d205ff:	e8 3c ff 14 00       	call   0x1e70540
 1d20604:	83 c4 08             	add    esp,0x8
 1d20607:	85 c0                	test   eax,eax
 1d20609:	75 52                	jne    0x1d2065d
 1d2060b:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
 1d2060e:	c6 41 24 01          	mov    BYTE PTR [ecx+0x24],0x1
 1d20612:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
 1d20615:	33 c0                	xor    eax,eax
 1d20617:	8a 42 21             	mov    al,BYTE PTR [edx+0x21]
 1d2061a:	85 c0                	test   eax,eax
 1d2061c:	74 08                	je     0x1d20626
 1d2061e:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
 1d20621:	e8 35 09 00 00       	call   0x1d20f5b
 1d20626:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
 1d2062d:	eb 09                	jmp    0x1d20638
 1d2062f:	8b 4d f4             	mov    ecx,DWORD PTR [ebp-0xc]
 1d20632:	83 c1 01             	add    ecx,0x1
 1d20635:	89 4d f4             	mov    DWORD PTR [ebp-0xc],ecx
 1d20638:	83 7d f4 64          	cmp    DWORD PTR [ebp-0xc],0x64
 1d2063c:	7d 12                	jge    0x1d20650
 1d2063e:	8b 55 f4             	mov    edx,DWORD PTR [ebp-0xc]
 1d20641:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
 1d20644:	8b 4d f4             	mov    ecx,DWORD PTR [ebp-0xc]
 1d20647:	89 8c 90 40 02 00 00 	mov    DWORD PTR [eax+edx*4+0x240],ecx
 1d2064e:	eb df                	jmp    0x1d2062f
 1d20650:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
 1d20653:	e8 a2 09 00 00       	call   0x1d20ffa
 1d20658:	e9 db 03 00 00       	jmp    0x1d20a38
 1d2065d:	68 9c 95 ea 01       	push   0x1ea959c
 1d20662:	8b 55 fc             	mov    edx,DWORD PTR [ebp-0x4]
 1d20665:	52                   	push   edx
 1d20666:	e8 d5 fe 14 00       	call   0x1e70540
 1d2066b:	83 c4 08             	add    esp,0x8
 1d2066e:	85 c0                	test   eax,eax
 1d20670:	75 57                	jne    0x1d206c9
 1d20672:	e8 77 46 02 00       	call   0x1d44cee
 1d20677:	83 e8 02             	sub    eax,0x2
 1d2067a:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
 1d2067d:	83 7d f8 00          	cmp    DWORD PTR [ebp-0x8],0x0
 1d20681:	7e 41                	jle    0x1d206c4
 1d20683:	c7 45 f4 01 00 00 00 	mov    DWORD PTR [ebp-0xc],0x1
 1d2068a:	eb 09                	jmp    0x1d20695
 1d2068c:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
 1d2068f:	83 c0 01             	add    eax,0x1
 1d20692:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
 1d20695:	8b 4d f4             	mov    ecx,DWORD PTR [ebp-0xc]
 1d20698:	3b 4d f8             	cmp    ecx,DWORD PTR [ebp-0x8]
 1d2069b:	7f 27                	jg     0x1d206c4
 1d2069d:	8b 55 f4             	mov    edx,DWORD PTR [ebp-0xc]
 1d206a0:	83 c2 01             	add    edx,0x1
 1d206a3:	52                   	push   edx
 1d206a4:	e8 55 46 02 00       	call   0x1d44cfe
 1d206a9:	83 c4 04             	add    esp,0x4
 1d206ac:	50                   	push   eax
 1d206ad:	e8 94 13 15 00       	call   0x1e71a46
 1d206b2:	83 c4 04             	add    esp,0x4
 1d206b5:	8b 4d f4             	mov    ecx,DWORD PTR [ebp-0xc]
 1d206b8:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
 1d206bb:	89 84 8a 40 02 00 00 	mov    DWORD PTR [edx+ecx*4+0x240],eax
 1d206c2:	eb c8                	jmp    0x1d2068c
 1d206c4:	e9 6f 03 00 00       	jmp    0x1d20a38
 1d206c9:	68 a4 95 ea 01       	push   0x1ea95a4
 1d206ce:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
 1d206d1:	50                   	push   eax
 1d206d2:	e8 69 fe 14 00       	call   0x1e70540
 1d206d7:	83 c4 08             	add    esp,0x8
 1d206da:	85 c0                	test   eax,eax
 1d206dc:	75 0d                	jne    0x1d206eb
 1d206de:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
 1d206e1:	e8 f0 08 00 00       	call   0x1d20fd6
 1d206e6:	e9 4d 03 00 00       	jmp    0x1d20a38
 1d206eb:	68 ac 95 ea 01       	push   0x1ea95ac
 1d206f0:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
 1d206f3:	51                   	push   ecx
 1d206f4:	e8 47 fe 14 00       	call   0x1e70540
 1d206f9:	83 c4 08             	add    esp,0x8
 1d206fc:	85 c0                	test   eax,eax
 1d206fe:	75 4a                	jne    0x1d2074a
 1d20700:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
 1d20703:	81 c2 d3 03 00 00    	add    edx,0x3d3
 1d20709:	52                   	push   edx
 1d2070a:	68 b4 95 ea 01       	push   0x1ea95b4
 1d2070f:	e8 85 a3 02 00       	call   0x1d4aa99
 1d20714:	83 c4 08             	add    esp,0x8
 1d20717:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
 1d2071a:	8b 88 d4 05 00 00    	mov    ecx,DWORD PTR [eax+0x5d4]
 1d20720:	51                   	push   ecx
 1d20721:	68 cc 95 ea 01       	push   0x1ea95cc
 1d20726:	e8 6e a3 02 00       	call   0x1d4aa99
 1d2072b:	83 c4 08             	add    esp,0x8
 1d2072e:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
 1d20731:	8b 82 dc 05 00 00    	mov    eax,DWORD PTR [edx+0x5dc]
 1d20737:	50                   	push   eax
 1d20738:	68 e4 95 ea 01       	push   0x1ea95e4
 1d2073d:	e8 57 a3 02 00       	call   0x1d4aa99
 1d20742:	83 c4 08             	add    esp,0x8
 1d20745:	e9 ee 02 00 00       	jmp    0x1d20a38
 1d2074a:	e8 9f 45 02 00       	call   0x1d44cee
 1d2074f:	83 f8 02             	cmp    eax,0x2
 1d20752:	7e 74                	jle    0x1d207c8
 1d20754:	68 fc 95 ea 01       	push   0x1ea95fc
 1d20759:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
 1d2075c:	51                   	push   ecx
 1d2075d:	e8 de fd 14 00       	call   0x1e70540
 1d20762:	83 c4 08             	add    esp,0x8
 1d20765:	85 c0                	test   eax,eax
 1d20767:	75 5f                	jne    0x1d207c8
 1d20769:	6a 02                	push   0x2
 1d2076b:	e8 8e 45 02 00       	call   0x1d44cfe
 1d20770:	83 c4 04             	add    esp,0x4
 1d20773:	50                   	push   eax
 1d20774:	e8 cd 12 15 00       	call   0x1e71a46
 1d20779:	83 c4 04             	add    esp,0x4
 1d2077c:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
 1d2077f:	8b 55 f4             	mov    edx,DWORD PTR [ebp-0xc]
 1d20782:	83 c2 01             	add    edx,0x1
 1d20785:	89 55 f4             	mov    DWORD PTR [ebp-0xc],edx
 1d20788:	6a 00                	push   0x0
 1d2078a:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
 1d2078d:	50                   	push   eax
 1d2078e:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
 1d20791:	e8 12 0c 00 00       	call   0x1d213a8
 1d20796:	25 ff 00 00 00       	and    eax,0xff
 1d2079b:	85 c0                	test   eax,eax
 1d2079d:	75 05                	jne    0x1d207a4
 1d2079f:	e9 94 02 00 00       	jmp    0x1d20a38
 1d207a4:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
 1d207a7:	e8 a4 f6 ff ff       	call   0x1d1fe50
 1d207ac:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
 1d207af:	c6 41 25 00          	mov    BYTE PTR [ecx+0x25],0x0
 1d207b3:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
 1d207b6:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
 1d207b9:	89 42 30             	mov    DWORD PTR [edx+0x30],eax
 1d207bc:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
 1d207bf:	c6 41 21 01          	mov    BYTE PTR [ecx+0x21],0x1
 1d207c3:	e9 70 02 00 00       	jmp    0x1d20a38
 1d207c8:	68 08 96 ea 01       	push   0x1ea9608
 1d207cd:	8b 55 fc             	mov    edx,DWORD PTR [ebp-0x4]
 1d207d0:	52                   	push   edx
 1d207d1:	e8 6a fd 14 00       	call   0x1e70540
 1d207d6:	83 c4 08             	add    esp,0x8
 1d207d9:	85 c0                	test   eax,eax
 1d207db:	75 26                	jne    0x1d20803
 1d207dd:	6a 00                	push   0x0
 1d207df:	6a 02                	push   0x2
 1d207e1:	e8 18 45 02 00       	call   0x1d44cfe
 1d207e6:	83 c4 04             	add    esp,0x4
 1d207e9:	50                   	push   eax
 1d207ea:	e8 57 12 15 00       	call   0x1e71a46
 1d207ef:	83 c4 04             	add    esp,0x4
 1d207f2:	50                   	push   eax
 1d207f3:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
 1d207f6:	8b 10                	mov    edx,DWORD PTR [eax]
 1d207f8:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
 1d207fb:	ff 52 08             	call   DWORD PTR [edx+0x8]
 1d207fe:	e9 35 02 00 00       	jmp    0x1d20a38
 1d20803:	68 10 96 ea 01       	push   0x1ea9610
 1d20808:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
 1d2080b:	50                   	push   eax
 1d2080c:	e8 2f fd 14 00       	call   0x1e70540
 1d20811:	83 c4 08             	add    esp,0x8
 1d20814:	85 c0                	test   eax,eax
 1d20816:	75 1d                	jne    0x1d20835
 1d20818:	6a 00                	push   0x0
 1d2081a:	6a 02                	push   0x2
 1d2081c:	e8 dd 44 02 00       	call   0x1d44cfe
 1d20821:	83 c4 04             	add    esp,0x4
 1d20824:	50                   	push   eax
 1d20825:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
 1d20828:	8b 11                	mov    edx,DWORD PTR [ecx]
 1d2082a:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
 1d2082d:	ff 52 0c             	call   DWORD PTR [edx+0xc]
 1d20830:	e9 03 02 00 00       	jmp    0x1d20a38
 1d20835:	68 1c 96 ea 01       	push   0x1ea961c
 1d2083a:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
 1d2083d:	50                   	push   eax
 1d2083e:	e8 fd fc 14 00       	call   0x1e70540
 1d20843:	83 c4 08             	add    esp,0x8
 1d20846:	85 c0                	test   eax,eax
 1d20848:	75 26                	jne    0x1d20870
 1d2084a:	6a 01                	push   0x1
 1d2084c:	6a 02                	push   0x2
 1d2084e:	e8 ab 44 02 00       	call   0x1d44cfe
 1d20853:	83 c4 04             	add    esp,0x4
 1d20856:	50                   	push   eax
 1d20857:	e8 ea 11 15 00       	call   0x1e71a46
 1d2085c:	83 c4 04             	add    esp,0x4
 1d2085f:	50                   	push   eax
 1d20860:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
 1d20863:	8b 11                	mov    edx,DWORD PTR [ecx]
 1d20865:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
 1d20868:	ff 52 08             	call   DWORD PTR [edx+0x8]
 1d2086b:	e9 c8 01 00 00       	jmp    0x1d20a38
 1d20870:	68 24 96 ea 01       	push   0x1ea9624
 1d20875:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
 1d20878:	50                   	push   eax
 1d20879:	e8 c2 fc 14 00       	call   0x1e70540
 1d2087e:	83 c4 08             	add    esp,0x8
 1d20881:	85 c0                	test   eax,eax
 1d20883:	75 1d                	jne    0x1d208a2
 1d20885:	6a 01                	push   0x1
 1d20887:	6a 02                	push   0x2
 1d20889:	e8 70 44 02 00       	call   0x1d44cfe
 1d2088e:	83 c4 04             	add    esp,0x4
 1d20891:	50                   	push   eax
 1d20892:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
 1d20895:	8b 11                	mov    edx,DWORD PTR [ecx]
 1d20897:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
 1d2089a:	ff 52 0c             	call   DWORD PTR [edx+0xc]
 1d2089d:	e9 96 01 00 00       	jmp    0x1d20a38
 1d208a2:	68 30 96 ea 01       	push   0x1ea9630
 1d208a7:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
 1d208aa:	50                   	push   eax
 1d208ab:	e8 90 fc 14 00       	call   0x1e70540
 1d208b0:	83 c4 08             	add    esp,0x8
 1d208b3:	85 c0                	test   eax,eax
 1d208b5:	75 0d                	jne    0x1d208c4
 1d208b7:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
 1d208ba:	e8 9c 06 00 00       	call   0x1d20f5b
 1d208bf:	e9 74 01 00 00       	jmp    0x1d20a38
 1d208c4:	68 38 96 ea 01       	push   0x1ea9638
 1d208c9:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
 1d208cc:	51                   	push   ecx
 1d208cd:	e8 6e fc 14 00       	call   0x1e70540
 1d208d2:	83 c4 08             	add    esp,0x8
 1d208d5:	85 c0                	test   eax,eax
 1d208d7:	75 0d                	jne    0x1d208e6
 1d208d9:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
 1d208dc:	e8 fb 08 00 00       	call   0x1d211dc
 1d208e1:	e9 52 01 00 00       	jmp    0x1d20a38
 1d208e6:	68 40 96 ea 01       	push   0x1ea9640
 1d208eb:	8b 55 fc             	mov    edx,DWORD PTR [ebp-0x4]
 1d208ee:	52                   	push   edx
 1d208ef:	e8 4c fc 14 00       	call   0x1e70540
 1d208f4:	83 c4 08             	add    esp,0x8
 1d208f7:	85 c0                	test   eax,eax
 1d208f9:	75 10                	jne    0x1d2090b
 1d208fb:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
 1d208fe:	8b 10                	mov    edx,DWORD PTR [eax]
 1d20900:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
 1d20903:	ff 52 10             	call   DWORD PTR [edx+0x10]
 1d20906:	e9 2d 01 00 00       	jmp    0x1d20a38
