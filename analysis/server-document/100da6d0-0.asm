
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100da6d0 <.text+0xd96d0>:
100da6d0:	55                   	push   ebp
100da6d1:	8b ec                	mov    ebp,esp
100da6d3:	6a ff                	push   0xffffffff
100da6d5:	68 a1 de 19 10       	push   0x1019dea1
100da6da:	64 a1 00 00 00 00    	mov    eax,fs:0x0
100da6e0:	50                   	push   eax
100da6e1:	81 ec 30 03 00 00    	sub    esp,0x330
100da6e7:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
100da6ec:	33 c5                	xor    eax,ebp
100da6ee:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
100da6f1:	53                   	push   ebx
100da6f2:	56                   	push   esi
100da6f3:	57                   	push   edi
100da6f4:	50                   	push   eax
100da6f5:	8d 45 f4             	lea    eax,[ebp-0xc]
100da6f8:	64 a3 00 00 00 00    	mov    fs:0x0,eax
100da6fe:	89 8d ac fd ff ff    	mov    DWORD PTR [ebp-0x254],ecx
100da704:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100da707:	89 85 bc fd ff ff    	mov    DWORD PTR [ebp-0x244],eax
100da70d:	85 c0                	test   eax,eax
100da70f:	0f 84 a9 05 00 00    	je     0x100dacbe
100da715:	8d 99 e8 07 00 00    	lea    ebx,[ecx+0x7e8]
100da71b:	bf 01 00 00 00       	mov    edi,0x1
100da720:	8b f3                	mov    esi,ebx
100da722:	8b ce                	mov    ecx,esi
100da724:	8d 51 01             	lea    edx,[ecx+0x1]
100da727:	8a 01                	mov    al,BYTE PTR [ecx]
100da729:	41                   	inc    ecx
100da72a:	84 c0                	test   al,al
100da72c:	75 f9                	jne    0x100da727
100da72e:	2b ca                	sub    ecx,edx
100da730:	83 f9 01             	cmp    ecx,0x1
100da733:	76 3b                	jbe    0x100da770
100da735:	8b 8d bc fd ff ff    	mov    ecx,DWORD PTR [ebp-0x244]
100da73b:	8b c6                	mov    eax,esi
100da73d:	81 c1 5c 01 00 00    	add    ecx,0x15c
100da743:	8a 10                	mov    dl,BYTE PTR [eax]
100da745:	3a 11                	cmp    dl,BYTE PTR [ecx]
100da747:	75 1a                	jne    0x100da763
100da749:	84 d2                	test   dl,dl
100da74b:	74 12                	je     0x100da75f
100da74d:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100da750:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100da753:	75 0e                	jne    0x100da763
100da755:	83 c0 02             	add    eax,0x2
100da758:	83 c1 02             	add    ecx,0x2
100da75b:	84 d2                	test   dl,dl
100da75d:	75 e4                	jne    0x100da743
100da75f:	33 c0                	xor    eax,eax
100da761:	eb 05                	jmp    0x100da768
100da763:	1b c0                	sbb    eax,eax
100da765:	83 c8 01             	or     eax,0x1
100da768:	85 c0                	test   eax,eax
100da76a:	0f 84 4e 05 00 00    	je     0x100dacbe
100da770:	47                   	inc    edi
100da771:	81 c6 20 01 00 00    	add    esi,0x120
100da777:	83 ff 10             	cmp    edi,0x10
100da77a:	7e a6                	jle    0x100da722
100da77c:	be 01 00 00 00       	mov    esi,0x1
100da781:	89 b5 b8 fd ff ff    	mov    DWORD PTR [ebp-0x248],esi
100da787:	8b cb                	mov    ecx,ebx
100da789:	8d 51 01             	lea    edx,[ecx+0x1]
100da78c:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
100da790:	8a 01                	mov    al,BYTE PTR [ecx]
100da792:	41                   	inc    ecx
100da793:	84 c0                	test   al,al
100da795:	75 f9                	jne    0x100da790
100da797:	2b ca                	sub    ecx,edx
100da799:	83 f9 01             	cmp    ecx,0x1
100da79c:	72 17                	jb     0x100da7b5
100da79e:	46                   	inc    esi
100da79f:	81 c3 20 01 00 00    	add    ebx,0x120
100da7a5:	89 b5 b8 fd ff ff    	mov    DWORD PTR [ebp-0x248],esi
100da7ab:	83 fe 10             	cmp    esi,0x10
100da7ae:	7e d7                	jle    0x100da787
100da7b0:	e9 09 05 00 00       	jmp    0x100dacbe
100da7b5:	8d 85 f0 fd ff ff    	lea    eax,[ebp-0x210]
100da7bb:	50                   	push   eax
100da7bc:	ff 15 d4 30 22 10    	call   DWORD PTR ds:0x102230d4
100da7c2:	8d 8d f0 fd ff ff    	lea    ecx,[ebp-0x210]
100da7c8:	83 c4 04             	add    esp,0x4
100da7cb:	49                   	dec    ecx
100da7cc:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
100da7d0:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100da7d3:	8d 49 01             	lea    ecx,[ecx+0x1]
100da7d6:	84 c0                	test   al,al
100da7d8:	75 f6                	jne    0x100da7d0
100da7da:	a1 2c cb 1d 10       	mov    eax,ds:0x101dcb2c
100da7df:	8b 95 bc fd ff ff    	mov    edx,DWORD PTR [ebp-0x244]
100da7e5:	89 01                	mov    DWORD PTR [ecx],eax
100da7e7:	81 c2 5c 01 00 00    	add    edx,0x15c
100da7ed:	a1 30 cb 1d 10       	mov    eax,ds:0x101dcb30
100da7f2:	8b f2                	mov    esi,edx
100da7f4:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100da7f7:	89 95 9c fd ff ff    	mov    DWORD PTR [ebp-0x264],edx
100da7fd:	0f 1f 00             	nop    DWORD PTR [eax]
100da800:	8a 02                	mov    al,BYTE PTR [edx]
100da802:	42                   	inc    edx
100da803:	84 c0                	test   al,al
100da805:	75 f9                	jne    0x100da800
100da807:	8d bd f0 fd ff ff    	lea    edi,[ebp-0x210]
100da80d:	2b d6                	sub    edx,esi
100da80f:	4f                   	dec    edi
100da810:	8a 47 01             	mov    al,BYTE PTR [edi+0x1]
100da813:	47                   	inc    edi
100da814:	84 c0                	test   al,al
100da816:	75 f8                	jne    0x100da810
100da818:	8b ca                	mov    ecx,edx
100da81a:	33 c0                	xor    eax,eax
100da81c:	c1 e9 02             	shr    ecx,0x2
100da81f:	33 db                	xor    ebx,ebx
100da821:	f3 a5                	rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
100da823:	8b ca                	mov    ecx,edx
100da825:	89 9d a4 fd ff ff    	mov    DWORD PTR [ebp-0x25c],ebx
100da82b:	83 e1 03             	and    ecx,0x3
100da82e:	89 85 b0 fd ff ff    	mov    DWORD PTR [ebp-0x250],eax
100da834:	f3 a4                	rep movs BYTE PTR es:[edi],BYTE PTR ds:[esi]
100da836:	33 f6                	xor    esi,esi
100da838:	89 85 a8 fd ff ff    	mov    DWORD PTR [ebp-0x258],eax
100da83e:	89 b5 a0 fd ff ff    	mov    DWORD PTR [ebp-0x260],esi
100da844:	6a 01                	push   0x1
100da846:	6a 40                	push   0x40
100da848:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100da84b:	8d 8d c4 fc ff ff    	lea    ecx,[ebp-0x33c]
100da851:	6a 01                	push   0x1
100da853:	8d 85 f0 fd ff ff    	lea    eax,[ebp-0x210]
100da859:	50                   	push   eax
100da85a:	e8 71 50 f5 ff       	call   0x1002f8d0
100da85f:	bf 0f 00 00 00       	mov    edi,0xf
100da864:	89 9d d0 fd ff ff    	mov    DWORD PTR [ebp-0x230],ebx
100da86a:	89 bd d4 fd ff ff    	mov    DWORD PTR [ebp-0x22c],edi
100da870:	88 9d c0 fd ff ff    	mov    BYTE PTR [ebp-0x240],bl
100da876:	8b 85 c4 fc ff ff    	mov    eax,DWORD PTR [ebp-0x33c]
100da87c:	c6 45 fc 02          	mov    BYTE PTR [ebp-0x4],0x2
100da880:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100da883:	f6 84 05 d0 fc ff ff 	test   BYTE PTR [ebp+eax*1-0x330],0x6
100da88a:	06 
100da88b:	0f 85 e7 03 00 00    	jne    0x100dac78
100da891:	89 9d e8 fd ff ff    	mov    DWORD PTR [ebp-0x218],ebx
100da897:	89 bd ec fd ff ff    	mov    DWORD PTR [ebp-0x214],edi
100da89d:	88 9d d8 fd ff ff    	mov    BYTE PTR [ebp-0x228],bl
100da8a3:	8d 85 d8 fd ff ff    	lea    eax,[ebp-0x228]
100da8a9:	c6 45 fc 03          	mov    BYTE PTR [ebp-0x4],0x3
100da8ad:	50                   	push   eax
100da8ae:	8d 85 c4 fc ff ff    	lea    eax,[ebp-0x33c]
100da8b4:	c7 85 b4 fd ff ff 01 	mov    DWORD PTR [ebp-0x24c],0x1
100da8bb:	00 00 00 
100da8be:	50                   	push   eax
100da8bf:	e8 8c 4c f5 ff       	call   0x1002f550
100da8c4:	83 c4 08             	add    esp,0x8
100da8c7:	8b 08                	mov    ecx,DWORD PTR [eax]
100da8c9:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
100da8cc:	f6 44 01 0c 06       	test   BYTE PTR [ecx+eax*1+0xc],0x6
100da8d1:	0f 85 6f 03 00 00    	jne    0x100dac46
100da8d7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [eax+eax*1+0x0]
100da8de:	00 00 
100da8e0:	8b 85 b4 fd ff ff    	mov    eax,DWORD PTR [ebp-0x24c]
100da8e6:	83 f8 01             	cmp    eax,0x1
100da8e9:	0f 85 1e 03 00 00    	jne    0x100dac0d
100da8ef:	8d 85 c0 fd ff ff    	lea    eax,[ebp-0x240]
100da8f5:	50                   	push   eax
100da8f6:	3b 9d b0 fd ff ff    	cmp    ebx,DWORD PTR [ebp-0x250]
100da8fc:	74 12                	je     0x100da910
100da8fe:	8b cb                	mov    ecx,ebx
100da900:	e8 db fc ff ff       	call   0x100da5e0
100da905:	83 c3 18             	add    ebx,0x18
100da908:	89 9d a4 fd ff ff    	mov    DWORD PTR [ebp-0x25c],ebx
100da90e:	eb 18                	jmp    0x100da928
100da910:	53                   	push   ebx
100da911:	8d 8d a0 fd ff ff    	lea    ecx,[ebp-0x260]
100da917:	e8 84 f9 ff ff       	call   0x100da2a0
100da91c:	8b 85 a8 fd ff ff    	mov    eax,DWORD PTR [ebp-0x258]
100da922:	89 85 b0 fd ff ff    	mov    DWORD PTR [ebp-0x250],eax
100da928:	83 bd ec fd ff ff 10 	cmp    DWORD PTR [ebp-0x214],0x10
100da92f:	8d 85 d8 fd ff ff    	lea    eax,[ebp-0x228]
100da935:	8d 95 f0 fe ff ff    	lea    edx,[ebp-0x110]
100da93b:	0f 43 85 d8 fd ff ff 	cmovae eax,DWORD PTR [ebp-0x228]
100da942:	2b d0                	sub    edx,eax
100da944:	8a 08                	mov    cl,BYTE PTR [eax]
100da946:	8d 40 01             	lea    eax,[eax+0x1]
100da949:	88 4c 02 ff          	mov    BYTE PTR [edx+eax*1-0x1],cl
100da94d:	84 c9                	test   cl,cl
100da94f:	75 f3                	jne    0x100da944
100da951:	8b 85 e8 fd ff ff    	mov    eax,DWORD PTR [ebp-0x218]
100da957:	3d 00 01 00 00       	cmp    eax,0x100
100da95c:	0f 83 7a 03 00 00    	jae    0x100dacdc
100da962:	6a 00                	push   0x0
100da964:	88 8c 05 f0 fe ff ff 	mov    BYTE PTR [ebp+eax*1-0x110],cl
100da96b:	8d 85 f0 fe ff ff    	lea    eax,[ebp-0x110]
100da971:	6a 02                	push   0x2
100da973:	50                   	push   eax
100da974:	68 34 cb 1d 10       	push   0x101dcb34
100da979:	e8 22 ff 03 00       	call   0x1011a8a0
100da97e:	8b b5 ac fd ff ff    	mov    esi,DWORD PTR [ebp-0x254]
100da984:	83 c4 08             	add    esp,0x8
100da987:	50                   	push   eax
100da988:	56                   	push   esi
100da989:	e8 82 ee 03 00       	call   0x10119810
100da98e:	8b 85 b8 fd ff ff    	mov    eax,DWORD PTR [ebp-0x248]
100da994:	83 c4 10             	add    esp,0x10
100da997:	8b 8d 9c fd ff ff    	mov    ecx,DWORD PTR [ebp-0x264]
100da99d:	8d 04 c0             	lea    eax,[eax+eax*8]
100da9a0:	c1 e0 05             	shl    eax,0x5
100da9a3:	03 f0                	add    esi,eax
100da9a5:	8d 86 c8 06 00 00    	lea    eax,[esi+0x6c8]
100da9ab:	8b d0                	mov    edx,eax
100da9ad:	89 85 98 fd ff ff    	mov    DWORD PTR [ebp-0x268],eax
100da9b3:	2b d1                	sub    edx,ecx
100da9b5:	8a 01                	mov    al,BYTE PTR [ecx]
100da9b7:	8d 49 01             	lea    ecx,[ecx+0x1]
100da9ba:	88 44 0a ff          	mov    BYTE PTR [edx+ecx*1-0x1],al
100da9be:	84 c0                	test   al,al
100da9c0:	75 f3                	jne    0x100da9b5
100da9c2:	8b 9d bc fd ff ff    	mov    ebx,DWORD PTR [ebp-0x244]
100da9c8:	8d 86 d8 06 00 00    	lea    eax,[esi+0x6d8]
100da9ce:	8b d0                	mov    edx,eax
100da9d0:	89 85 94 fd ff ff    	mov    DWORD PTR [ebp-0x26c],eax
100da9d6:	8d 8b 7c 01 00 00    	lea    ecx,[ebx+0x17c]
100da9dc:	2b d1                	sub    edx,ecx
100da9de:	66 90                	xchg   ax,ax
100da9e0:	8a 01                	mov    al,BYTE PTR [ecx]
100da9e2:	8d 49 01             	lea    ecx,[ecx+0x1]
100da9e5:	88 44 0a ff          	mov    BYTE PTR [edx+ecx*1-0x1],al
100da9e9:	84 c0                	test   al,al
100da9eb:	75 f3                	jne    0x100da9e0
100da9ed:	8d 86 e8 06 00 00    	lea    eax,[esi+0x6e8]
100da9f3:	8d 8b 9c 01 00 00    	lea    ecx,[ebx+0x19c]
100da9f9:	89 85 90 fd ff ff    	mov    DWORD PTR [ebp-0x270],eax
100da9ff:	8b d0                	mov    edx,eax
100daa01:	2b d1                	sub    edx,ecx
100daa03:	8a 01                	mov    al,BYTE PTR [ecx]
100daa05:	8d 49 01             	lea    ecx,[ecx+0x1]
100daa08:	88 44 0a ff          	mov    BYTE PTR [edx+ecx*1-0x1],al
100daa0c:	84 c0                	test   al,al
100daa0e:	75 f3                	jne    0x100daa03
100daa10:	8d 86 f8 06 00 00    	lea    eax,[esi+0x6f8]
100daa16:	8d 8b bc 01 00 00    	lea    ecx,[ebx+0x1bc]
100daa1c:	89 85 8c fd ff ff    	mov    DWORD PTR [ebp-0x274],eax
100daa22:	8b d0                	mov    edx,eax
100daa24:	2b d1                	sub    edx,ecx
100daa26:	8a 01                	mov    al,BYTE PTR [ecx]
100daa28:	8d 49 01             	lea    ecx,[ecx+0x1]
100daa2b:	88 44 0a ff          	mov    BYTE PTR [edx+ecx*1-0x1],al
100daa2f:	84 c0                	test   al,al
100daa31:	75 f3                	jne    0x100daa26
100daa33:	8d 86 88 06 00 00    	lea    eax,[esi+0x688]
100daa39:	8d 8b dc 00 00 00    	lea    ecx,[ebx+0xdc]
100daa3f:	89 85 88 fd ff ff    	mov    DWORD PTR [ebp-0x278],eax
100daa45:	8b d0                	mov    edx,eax
100daa47:	2b d1                	sub    edx,ecx
100daa49:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
100daa50:	8a 01                	mov    al,BYTE PTR [ecx]
100daa52:	8d 49 01             	lea    ecx,[ecx+0x1]
100daa55:	88 44 0a ff          	mov    BYTE PTR [edx+ecx*1-0x1],al
100daa59:	84 c0                	test   al,al
100daa5b:	75 f3                	jne    0x100daa50
100daa5d:	8d 86 98 06 00 00    	lea    eax,[esi+0x698]
100daa63:	8d 8b fc 00 00 00    	lea    ecx,[ebx+0xfc]
100daa69:	89 85 84 fd ff ff    	mov    DWORD PTR [ebp-0x27c],eax
100daa6f:	8b d0                	mov    edx,eax
100daa71:	2b d1                	sub    edx,ecx
100daa73:	8a 01                	mov    al,BYTE PTR [ecx]
100daa75:	8d 49 01             	lea    ecx,[ecx+0x1]
100daa78:	88 44 0a ff          	mov    BYTE PTR [edx+ecx*1-0x1],al
100daa7c:	84 c0                	test   al,al
100daa7e:	75 f3                	jne    0x100daa73
100daa80:	8d 86 a8 06 00 00    	lea    eax,[esi+0x6a8]
100daa86:	8d 8b 1c 01 00 00    	lea    ecx,[ebx+0x11c]
100daa8c:	89 85 80 fd ff ff    	mov    DWORD PTR [ebp-0x280],eax
100daa92:	8b d0                	mov    edx,eax
100daa94:	2b d1                	sub    edx,ecx
100daa96:	8a 01                	mov    al,BYTE PTR [ecx]
100daa98:	8d 49 01             	lea    ecx,[ecx+0x1]
100daa9b:	88 44 0a ff          	mov    BYTE PTR [edx+ecx*1-0x1],al
100daa9f:	84 c0                	test   al,al
100daaa1:	75 f3                	jne    0x100daa96
100daaa3:	8d 86 b8 06 00 00    	lea    eax,[esi+0x6b8]
100daaa9:	8d 8b 3c 01 00 00    	lea    ecx,[ebx+0x13c]
100daaaf:	89 85 7c fd ff ff    	mov    DWORD PTR [ebp-0x284],eax
100daab5:	8b d0                	mov    edx,eax
100daab7:	2b d1                	sub    edx,ecx
100daab9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
100daac0:	8a 01                	mov    al,BYTE PTR [ecx]
100daac2:	8d 49 01             	lea    ecx,[ecx+0x1]
100daac5:	88 44 0a ff          	mov    BYTE PTR [edx+ecx*1-0x1],al
100daac9:	84 c0                	test   al,al
100daacb:	75 f3                	jne    0x100daac0
100daacd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100daad2:	8b 8b dc 01 00 00    	mov    ecx,DWORD PTR [ebx+0x1dc]
100daad8:	8d 9e 08 07 00 00    	lea    ebx,[esi+0x708]
100daade:	8b d3                	mov    edx,ebx
100daae0:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100daae6:	8a 01                	mov    al,BYTE PTR [ecx]
100daae8:	8d 49 01             	lea    ecx,[ecx+0x1]
100daaeb:	88 02                	mov    BYTE PTR [edx],al
100daaed:	8d 52 01             	lea    edx,[edx+0x1]
100daaf0:	84 c0                	test   al,al
100daaf2:	75 f2                	jne    0x100daae6
100daaf4:	8d 8d f0 fe ff ff    	lea    ecx,[ebp-0x110]
100daafa:	8d be 38 07 00 00    	lea    edi,[esi+0x738]
100dab00:	8b c1                	mov    eax,ecx
100dab02:	8b d7                	mov    edx,edi
100dab04:	2b d0                	sub    edx,eax
100dab06:	8a 01                	mov    al,BYTE PTR [ecx]
100dab08:	8d 49 01             	lea    ecx,[ecx+0x1]
100dab0b:	88 44 0a ff          	mov    BYTE PTR [edx+ecx*1-0x1],al
100dab0f:	84 c0                	test   al,al
100dab11:	75 f3                	jne    0x100dab06
100dab13:	8b 8d bc fd ff ff    	mov    ecx,DWORD PTR [ebp-0x244]
100dab19:	81 c6 78 07 00 00    	add    esi,0x778
100dab1f:	81 c1 e0 01 00 00    	add    ecx,0x1e0
100dab25:	8b d6                	mov    edx,esi
100dab27:	2b d1                	sub    edx,ecx
100dab29:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
100dab30:	8a 01                	mov    al,BYTE PTR [ecx]
100dab32:	8d 49 01             	lea    ecx,[ecx+0x1]
100dab35:	88 44 0a ff          	mov    BYTE PTR [edx+ecx*1-0x1],al
100dab39:	84 c0                	test   al,al
100dab3b:	75 f3                	jne    0x100dab30
100dab3d:	8b 8d ac fd ff ff    	mov    ecx,DWORD PTR [ebp-0x254]
100dab43:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100dab46:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100dab4c:	6a 00                	push   0x0
100dab4e:	ff 35 48 66 22 10    	push   DWORD PTR ds:0x10226648
100dab54:	6a 01                	push   0x1
100dab56:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100dab5c:	ff b5 b8 fd ff ff    	push   DWORD PTR [ebp-0x248]
100dab62:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100dab68:	6a 00                	push   0x0
100dab6a:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100dab70:	6a 00                	push   0x0
100dab72:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100dab78:	6a 00                	push   0x0
100dab7a:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100dab80:	ff b5 98 fd ff ff    	push   DWORD PTR [ebp-0x268]
100dab86:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100dab8c:	ff b5 94 fd ff ff    	push   DWORD PTR [ebp-0x26c]
100dab92:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100dab98:	ff b5 90 fd ff ff    	push   DWORD PTR [ebp-0x270]
100dab9e:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100daba4:	ff b5 8c fd ff ff    	push   DWORD PTR [ebp-0x274]
100dabaa:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100dabb0:	ff b5 88 fd ff ff    	push   DWORD PTR [ebp-0x278]
100dabb6:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100dabbc:	ff b5 84 fd ff ff    	push   DWORD PTR [ebp-0x27c]
100dabc2:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100dabc8:	ff b5 80 fd ff ff    	push   DWORD PTR [ebp-0x280]
100dabce:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100dabd4:	ff b5 7c fd ff ff    	push   DWORD PTR [ebp-0x284]
100dabda:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100dabe0:	83 c4 40             	add    esp,0x40
100dabe3:	53                   	push   ebx
100dabe4:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100dabea:	57                   	push   edi
100dabeb:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100dabf1:	56                   	push   esi
100dabf2:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100dabf8:	83 c4 0c             	add    esp,0xc
100dabfb:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100dac01:	8b 9d a4 fd ff ff    	mov    ebx,DWORD PTR [ebp-0x25c]
100dac07:	8b 85 b4 fd ff ff    	mov    eax,DWORD PTR [ebp-0x24c]
100dac0d:	40                   	inc    eax
100dac0e:	89 85 b4 fd ff ff    	mov    DWORD PTR [ebp-0x24c],eax
100dac14:	8d 85 d8 fd ff ff    	lea    eax,[ebp-0x228]
100dac1a:	50                   	push   eax
100dac1b:	8d 85 c4 fc ff ff    	lea    eax,[ebp-0x33c]
100dac21:	50                   	push   eax
100dac22:	e8 29 49 f5 ff       	call   0x1002f550
100dac27:	83 c4 08             	add    esp,0x8
100dac2a:	8b 08                	mov    ecx,DWORD PTR [eax]
100dac2c:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
100dac2f:	f6 44 01 0c 06       	test   BYTE PTR [ecx+eax*1+0xc],0x6
100dac34:	0f 84 a6 fc ff ff    	je     0x100da8e0
100dac3a:	8b b5 a0 fd ff ff    	mov    esi,DWORD PTR [ebp-0x260]
100dac40:	8b bd d4 fd ff ff    	mov    edi,DWORD PTR [ebp-0x22c]
100dac46:	8b 85 ec fd ff ff    	mov    eax,DWORD PTR [ebp-0x214]
100dac4c:	83 f8 10             	cmp    eax,0x10
100dac4f:	72 10                	jb     0x100dac61
100dac51:	40                   	inc    eax
100dac52:	50                   	push   eax
100dac53:	ff b5 d8 fd ff ff    	push   DWORD PTR [ebp-0x228]
100dac59:	e8 32 46 f5 ff       	call   0x1002f290
100dac5e:	83 c4 08             	add    esp,0x8
100dac61:	83 ff 10             	cmp    edi,0x10
100dac64:	72 12                	jb     0x100dac78
100dac66:	8d 47 01             	lea    eax,[edi+0x1]
100dac69:	50                   	push   eax
100dac6a:	ff b5 c0 fd ff ff    	push   DWORD PTR [ebp-0x240]
100dac70:	e8 1b 46 f5 ff       	call   0x1002f290
100dac75:	83 c4 08             	add    esp,0x8
100dac78:	8d 8d c4 fc ff ff    	lea    ecx,[ebp-0x33c]
100dac7e:	e8 6d 5c f5 ff       	call   0x100308f0
100dac83:	85 f6                	test   esi,esi
100dac85:	74 37                	je     0x100dacbe
100dac87:	8d 85 a0 fd ff ff    	lea    eax,[ebp-0x260]
100dac8d:	50                   	push   eax
100dac8e:	53                   	push   ebx
100dac8f:	56                   	push   esi
100dac90:	e8 cb f5 ff ff       	call   0x100da260
100dac95:	8b 8d b0 fd ff ff    	mov    ecx,DWORD PTR [ebp-0x250]
100dac9b:	b8 ab aa aa 2a       	mov    eax,0x2aaaaaab
100daca0:	2b ce                	sub    ecx,esi
100daca2:	f7 e9                	imul   ecx
100daca4:	c1 fa 02             	sar    edx,0x2
100daca7:	8b c2                	mov    eax,edx
100daca9:	c1 e8 1f             	shr    eax,0x1f
100dacac:	03 c2                	add    eax,edx
100dacae:	8d 04 40             	lea    eax,[eax+eax*2]
100dacb1:	c1 e0 03             	shl    eax,0x3
100dacb4:	50                   	push   eax
100dacb5:	56                   	push   esi
100dacb6:	e8 d5 45 f5 ff       	call   0x1002f290
100dacbb:	83 c4 14             	add    esp,0x14
100dacbe:	8b 4d f4             	mov    ecx,DWORD PTR [ebp-0xc]
100dacc1:	64 89 0d 00 00 00 00 	mov    DWORD PTR fs:0x0,ecx
100dacc8:	59                   	pop    ecx
100dacc9:	5f                   	pop    edi
100dacca:	5e                   	pop    esi
100daccb:	5b                   	pop    ebx
100daccc:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
100daccf:	33 cd                	xor    ecx,ebp
100dacd1:	e8 dd 2e 06 00       	call   0x1013dbb3
100dacd6:	8b e5                	mov    esp,ebp
100dacd8:	5d                   	pop    ebp
100dacd9:	c2 04 00             	ret    0x4
100dacdc:	e8 67 30 06 00       	call   0x1013dd48
