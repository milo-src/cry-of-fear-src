
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10089690 <.text+0x88690>:
10089690:	55                   	push   ebp
10089691:	8b ec                	mov    ebp,esp
10089693:	83 ec 58             	sub    esp,0x58
10089696:	53                   	push   ebx
10089697:	8b d9                	mov    ebx,ecx
10089699:	89 5d f8             	mov    DWORD PTR [ebp-0x8],ebx
1008969c:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1008969f:	83 b8 74 01 00 00 00 	cmp    DWORD PTR [eax+0x174],0x0
100896a6:	74 0b                	je     0x100896b3
100896a8:	8b 83 18 02 00 00    	mov    eax,DWORD PTR [ebx+0x218]
100896ae:	5b                   	pop    ebx
100896af:	8b e5                	mov    esp,ebp
100896b1:	5d                   	pop    ebp
100896b2:	c3                   	ret
100896b3:	80 7b 0a 00          	cmp    BYTE PTR [ebx+0xa],0x0
100896b7:	56                   	push   esi
100896b8:	57                   	push   edi
100896b9:	0f 84 1d 03 00 00    	je     0x100899dc
100896bf:	c6 43 0a 00          	mov    BYTE PTR [ebx+0xa],0x0
100896c3:	bf 01 00 00 00       	mov    edi,0x1
100896c8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100896cd:	39 b8 90 00 00 00    	cmp    DWORD PTR [eax+0x90],edi
100896d3:	0f 8c 72 01 00 00    	jl     0x1008984b
100896d9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
100896e0:	57                   	push   edi
100896e1:	e8 9a ff 08 00       	call   0x10119680
100896e6:	8b f0                	mov    esi,eax
100896e8:	83 c4 04             	add    esp,0x4
100896eb:	85 f6                	test   esi,esi
100896ed:	0f 84 46 01 00 00    	je     0x10089839
100896f3:	8b 16                	mov    edx,DWORD PTR [esi]
100896f5:	8b ce                	mov    ecx,esi
100896f7:	ff 92 d0 00 00 00    	call   DWORD PTR [edx+0xd0]
100896fd:	85 c0                	test   eax,eax
100896ff:	0f 84 34 01 00 00    	je     0x10089839
10089705:	ff 76 04             	push   DWORD PTR [esi+0x4]
10089708:	e8 d3 8e f8 ff       	call   0x100125e0
1008970d:	8b f0                	mov    esi,eax
1008970f:	83 c4 04             	add    esp,0x4
10089712:	85 f6                	test   esi,esi
10089714:	0f 84 1f 01 00 00    	je     0x10089839
1008971a:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
10089720:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10089723:	8b 96 08 06 00 00    	mov    edx,DWORD PTR [esi+0x608]
10089729:	8b 89 98 00 00 00    	mov    ecx,DWORD PTR [ecx+0x98]
1008972f:	03 d1                	add    edx,ecx
10089731:	8b 80 d0 01 00 00    	mov    eax,DWORD PTR [eax+0x1d0]
10089737:	03 c1                	add    eax,ecx
10089739:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
10089740:	8a 08                	mov    cl,BYTE PTR [eax]
10089742:	3a 0a                	cmp    cl,BYTE PTR [edx]
10089744:	75 1a                	jne    0x10089760
10089746:	84 c9                	test   cl,cl
10089748:	74 12                	je     0x1008975c
1008974a:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1008974d:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
10089750:	75 0e                	jne    0x10089760
10089752:	83 c0 02             	add    eax,0x2
10089755:	83 c2 02             	add    edx,0x2
10089758:	84 c9                	test   cl,cl
1008975a:	75 e4                	jne    0x10089740
1008975c:	33 c0                	xor    eax,eax
1008975e:	eb 05                	jmp    0x10089765
10089760:	1b c0                	sbb    eax,eax
10089762:	83 c8 01             	or     eax,0x1
10089765:	85 c0                	test   eax,eax
10089767:	0f 85 cc 00 00 00    	jne    0x10089839
1008976d:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10089770:	33 c9                	xor    ecx,ecx
10089772:	f3 0f 2c 80 64 01 00 	cvttss2si eax,DWORD PTR [eax+0x164]
10089779:	00 
1008977a:	89 8e 08 06 00 00    	mov    DWORD PTR [esi+0x608],ecx
10089780:	85 c0                	test   eax,eax
10089782:	0f 48 c1             	cmovs  eax,ecx
10089785:	89 86 04 06 00 00    	mov    DWORD PTR [esi+0x604],eax
1008978b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1008978e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10089794:	51                   	push   ecx
10089795:	ff 35 20 66 22 10    	push   DWORD PTR ds:0x10226620
1008979b:	6a 01                	push   0x1
1008979d:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100897a3:	6a 02                	push   0x2
100897a5:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100897ab:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100897b0:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100897b6:	03 86 f8 05 00 00    	add    eax,DWORD PTR [esi+0x5f8]
100897bc:	50                   	push   eax
100897bd:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100897c3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100897c8:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100897ce:	03 86 fc 05 00 00    	add    eax,DWORD PTR [esi+0x5fc]
100897d4:	50                   	push   eax
100897d5:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100897db:	ff b6 04 06 00 00    	push   DWORD PTR [esi+0x604]
100897e1:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100897e7:	ff b6 00 06 00 00    	push   DWORD PTR [esi+0x600]
100897ed:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100897f3:	83 c4 24             	add    esp,0x24
100897f6:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100897fc:	c6 43 0a 00          	mov    BYTE PTR [ebx+0xa],0x0
10089800:	c6 86 f4 05 00 00 00 	mov    BYTE PTR [esi+0x5f4],0x0
10089807:	c7 86 f8 05 00 00 00 	mov    DWORD PTR [esi+0x5f8],0x0
1008980e:	00 00 00 
10089811:	c7 86 fc 05 00 00 00 	mov    DWORD PTR [esi+0x5fc],0x0
10089818:	00 00 00 
1008981b:	c7 86 00 06 00 00 00 	mov    DWORD PTR [esi+0x600],0x0
10089822:	00 00 00 
10089825:	c7 86 04 06 00 00 00 	mov    DWORD PTR [esi+0x604],0x0
1008982c:	00 00 00 
1008982f:	c7 86 08 06 00 00 00 	mov    DWORD PTR [esi+0x608],0x0
10089836:	00 00 00 
10089839:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1008983e:	47                   	inc    edi
1008983f:	3b b8 90 00 00 00    	cmp    edi,DWORD PTR [eax+0x90]
10089845:	0f 8e 95 fe ff ff    	jle    0x100896e0
1008984b:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
10089851:	85 c9                	test   ecx,ecx
10089853:	0f 84 83 01 00 00    	je     0x100899dc
10089859:	8b 01                	mov    eax,DWORD PTR [ecx]
1008985b:	ff 50 20             	call   DWORD PTR [eax+0x20]
1008985e:	85 c0                	test   eax,eax
10089860:	0f 84 76 01 00 00    	je     0x100899dc
10089866:	68 e4 21 1a 10       	push   0x101a21e4
1008986b:	6a 00                	push   0x0
1008986d:	e8 ee eb 08 00       	call   0x10118460
10089872:	8b f0                	mov    esi,eax
10089874:	83 c4 08             	add    esp,0x8
10089877:	89 75 fc             	mov    DWORD PTR [ebp-0x4],esi
1008987a:	85 f6                	test   esi,esi
1008987c:	0f 84 5a 01 00 00    	je     0x100899dc
10089882:	8b 16                	mov    edx,DWORD PTR [esi]
10089884:	8b ce                	mov    ecx,esi
10089886:	ff 92 bc 00 00 00    	call   DWORD PTR [edx+0xbc]
1008988c:	85 c0                	test   eax,eax
1008988e:	0f 84 48 01 00 00    	je     0x100899dc
10089894:	80 7e 0a 00          	cmp    BYTE PTR [esi+0xa],0x0
10089898:	0f 84 3e 01 00 00    	je     0x100899dc
1008989e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100898a3:	bf 01 00 00 00       	mov    edi,0x1
100898a8:	39 b8 90 00 00 00    	cmp    DWORD PTR [eax+0x90],edi
100898ae:	0f 8c 28 01 00 00    	jl     0x100899dc
100898b4:	8b de                	mov    ebx,esi
100898b6:	57                   	push   edi
100898b7:	e8 c4 fd 08 00       	call   0x10119680
100898bc:	8b f0                	mov    esi,eax
100898be:	83 c4 04             	add    esp,0x4
100898c1:	85 f6                	test   esi,esi
100898c3:	0f 84 fe 00 00 00    	je     0x100899c7
100898c9:	8b 16                	mov    edx,DWORD PTR [esi]
100898cb:	8b ce                	mov    ecx,esi
100898cd:	ff 92 d0 00 00 00    	call   DWORD PTR [edx+0xd0]
100898d3:	85 c0                	test   eax,eax
100898d5:	0f 84 ec 00 00 00    	je     0x100899c7
100898db:	ff 76 04             	push   DWORD PTR [esi+0x4]
100898de:	e8 fd 8c f8 ff       	call   0x100125e0
100898e3:	8b f0                	mov    esi,eax
100898e5:	83 c4 04             	add    esp,0x4
100898e8:	85 f6                	test   esi,esi
100898ea:	0f 84 d7 00 00 00    	je     0x100899c7
100898f0:	c6 86 f4 05 00 00 01 	mov    BYTE PTR [esi+0x5f4],0x1
100898f7:	ba dc 96 1b 10       	mov    edx,0x101b96dc
100898fc:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
10089902:	2b 91 98 00 00 00    	sub    edx,DWORD PTR [ecx+0x98]
10089908:	b9 04 97 1b 10       	mov    ecx,0x101b9704
1008990d:	89 96 f8 05 00 00    	mov    DWORD PTR [esi+0x5f8],edx
10089913:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10089918:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1008991e:	89 8e fc 05 00 00    	mov    DWORD PTR [esi+0x5fc],ecx
10089924:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10089927:	f3 0f 2c 80 b4 01 00 	cvttss2si eax,DWORD PTR [eax+0x1b4]
1008992e:	00 
1008992f:	89 86 00 06 00 00    	mov    DWORD PTR [esi+0x600],eax
10089935:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10089938:	f3 0f 2c 80 64 01 00 	cvttss2si eax,DWORD PTR [eax+0x164]
1008993f:	00 
10089940:	89 86 04 06 00 00    	mov    DWORD PTR [esi+0x604],eax
10089946:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10089949:	8b 80 d0 01 00 00    	mov    eax,DWORD PTR [eax+0x1d0]
1008994f:	89 86 08 06 00 00    	mov    DWORD PTR [esi+0x608],eax
10089955:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10089958:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1008995e:	6a 00                	push   0x0
10089960:	ff 35 20 66 22 10    	push   DWORD PTR ds:0x10226620
10089966:	6a 01                	push   0x1
10089968:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1008996e:	6a 01                	push   0x1
10089970:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10089976:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1008997b:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10089981:	03 86 f8 05 00 00    	add    eax,DWORD PTR [esi+0x5f8]
10089987:	50                   	push   eax
10089988:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1008998e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10089993:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10089999:	03 86 fc 05 00 00    	add    eax,DWORD PTR [esi+0x5fc]
1008999f:	50                   	push   eax
100899a0:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100899a6:	ff b6 04 06 00 00    	push   DWORD PTR [esi+0x604]
100899ac:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100899b2:	ff b6 00 06 00 00    	push   DWORD PTR [esi+0x600]
100899b8:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100899be:	83 c4 24             	add    esp,0x24
100899c1:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100899c7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100899cc:	47                   	inc    edi
100899cd:	3b b8 90 00 00 00    	cmp    edi,DWORD PTR [eax+0x90]
100899d3:	0f 8e dd fe ff ff    	jle    0x100898b6
100899d9:	8b 5d f8             	mov    ebx,DWORD PTR [ebp-0x8]
100899dc:	8b 03                	mov    eax,DWORD PTR [ebx]
100899de:	8d 4d e0             	lea    ecx,[ebp-0x20]
100899e1:	51                   	push   ecx
100899e2:	8b cb                	mov    ecx,ebx
100899e4:	ff 90 fc 00 00 00    	call   DWORD PTR [eax+0xfc]
100899ea:	33 ff                	xor    edi,edi
100899ec:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
100899f0:	66 0f d6 45 ec       	movq   QWORD PTR [ebp-0x14],xmm0
100899f5:	8d 77 24             	lea    esi,[edi+0x24]
100899f8:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
100899fb:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
100899fe:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10089a01:	83 c0 50             	add    eax,0x50
10089a04:	50                   	push   eax
10089a05:	e8 16 f9 08 00       	call   0x10119320
10089a0a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10089a0f:	8d 4f 25             	lea    ecx,[edi+0x25]
10089a12:	f3 0f 10 05 2c 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f2c
10089a19:	10 
10089a1a:	83 c4 04             	add    esp,0x4
10089a1d:	f3 0f 59 05 90 13 1a 	mulss  xmm0,DWORD PTR ds:0x101a1390
10089a24:	10 
10089a25:	f3 0f 10 0d 28 2f 22 	movss  xmm1,DWORD PTR ds:0x10222f28
10089a2c:	10 
10089a2d:	f3 0f 59 0d d0 13 1a 	mulss  xmm1,DWORD PTR ds:0x101a13d0
10089a34:	10 
10089a35:	f3 0f 59 40 2c       	mulss  xmm0,DWORD PTR [eax+0x2c]
10089a3a:	f3 0f 59 48 28       	mulss  xmm1,DWORD PTR [eax+0x28]
10089a3f:	f2 0f 10 15 78 13 1a 	movsd  xmm2,QWORD PTR ds:0x101a1378
10089a46:	10 
10089a47:	f3 0f 5c c8          	subss  xmm1,xmm0
10089a4b:	f3 0f 10 05 30 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f30
10089a52:	10 
10089a53:	f3 0f 59 05 90 13 1a 	mulss  xmm0,DWORD PTR ds:0x101a1390
10089a5a:	10 
10089a5b:	f3 0f 59 40 30       	mulss  xmm0,DWORD PTR [eax+0x30]
10089a60:	8b 83 1c 02 00 00    	mov    eax,DWORD PTR [ebx+0x21c]
10089a66:	f3 0f 5c c8          	subss  xmm1,xmm0
10089a6a:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
10089a6f:	2b c7                	sub    eax,edi
10089a71:	74 3b                	je     0x10089aae
10089a73:	83 e8 01             	sub    eax,0x1
10089a76:	74 2f                	je     0x10089aa7
10089a78:	83 e8 02             	sub    eax,0x2
10089a7b:	74 23                	je     0x10089aa0
10089a7d:	0f 5a c1             	cvtps2pd xmm0,xmm1
10089a80:	8d 7e dd             	lea    edi,[esi-0x23]
10089a83:	66 0f 2f c2          	comisd xmm0,xmm2
10089a87:	76 05                	jbe    0x10089a8e
10089a89:	8d 71 01             	lea    esi,[ecx+0x1]
10089a8c:	eb 42                	jmp    0x10089ad0
10089a8e:	f2 0f 10 0d 60 ef 1b 	movsd  xmm1,QWORD PTR ds:0x101bef60
10089a95:	10 
10089a96:	66 0f 2f c8          	comisd xmm1,xmm0
10089a9a:	72 34                	jb     0x10089ad0
10089a9c:	8b f1                	mov    esi,ecx
10089a9e:	eb 30                	jmp    0x10089ad0
10089aa0:	be 44 00 00 00       	mov    esi,0x44
10089aa5:	eb 29                	jmp    0x10089ad0
10089aa7:	be 42 00 00 00       	mov    esi,0x42
10089aac:	eb 22                	jmp    0x10089ad0
10089aae:	0f 5a c1             	cvtps2pd xmm0,xmm1
10089ab1:	bf 01 00 00 00       	mov    edi,0x1
10089ab6:	66 0f 2f c2          	comisd xmm0,xmm2
10089aba:	76 05                	jbe    0x10089ac1
10089abc:	8d 77 25             	lea    esi,[edi+0x25]
10089abf:	eb 0f                	jmp    0x10089ad0
10089ac1:	f2 0f 10 0d 60 ef 1b 	movsd  xmm1,QWORD PTR ds:0x101bef60
10089ac8:	10 
10089ac9:	66 0f 2f c8          	comisd xmm1,xmm0
10089acd:	0f 43 f1             	cmovae esi,ecx
10089ad0:	56                   	push   esi
10089ad1:	8b cb                	mov    ecx,ebx
10089ad3:	e8 78 4e f8 ff       	call   0x1000e950
10089ad8:	83 f8 ff             	cmp    eax,0xffffffff
10089adb:	75 36                	jne    0x10089b13
10089add:	85 ff                	test   edi,edi
10089adf:	74 05                	je     0x10089ae6
10089ae1:	8d 70 25             	lea    esi,[eax+0x25]
10089ae4:	eb 2d                	jmp    0x10089b13
10089ae6:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
10089aeb:	0f 5a c0             	cvtps2pd xmm0,xmm0
10089aee:	66 0f 2f 05 78 13 1a 	comisd xmm0,QWORD PTR ds:0x101a1378
10089af5:	10 
10089af6:	76 07                	jbe    0x10089aff
10089af8:	be 26 00 00 00       	mov    esi,0x26
10089afd:	eb 14                	jmp    0x10089b13
10089aff:	f2 0f 10 0d 60 ef 1b 	movsd  xmm1,QWORD PTR ds:0x101bef60
10089b06:	10 
10089b07:	b8 25 00 00 00       	mov    eax,0x25
10089b0c:	66 0f 2f c8          	comisd xmm1,xmm0
10089b10:	0f 43 f0             	cmovae esi,eax
10089b13:	56                   	push   esi
10089b14:	8b cb                	mov    ecx,ebx
10089b16:	e8 35 4e f8 ff       	call   0x1000e950
10089b1b:	83 f8 ff             	cmp    eax,0xffffffff
10089b1e:	0f 84 e5 00 00 00    	je     0x10089c09
10089b24:	83 fe 26             	cmp    esi,0x26
10089b27:	75 51                	jne    0x10089b7a
10089b29:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10089b2c:	f3 0f 10 0d 04 1f 1a 	movss  xmm1,DWORD PTR ds:0x101a1f04
10089b33:	10 
10089b34:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
10089b3a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10089b3f:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
10089b44:	f3 0f 10 58 30       	movss  xmm3,DWORD PTR [eax+0x30]
10089b49:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
10089b4e:	f3 0f 59 c1          	mulss  xmm0,xmm1
10089b52:	f3 0f 59 d1          	mulss  xmm2,xmm1
10089b56:	f3 0f 58 45 ec       	addss  xmm0,DWORD PTR [ebp-0x14]
10089b5b:	f3 0f 59 d9          	mulss  xmm3,xmm1
10089b5f:	f3 0f 58 55 f0       	addss  xmm2,DWORD PTR [ebp-0x10]
10089b64:	f3 0f 58 5d f4       	addss  xmm3,DWORD PTR [ebp-0xc]
10089b69:	f3 0f 11 45 e0       	movss  DWORD PTR [ebp-0x20],xmm0
10089b6e:	f3 0f 11 55 e4       	movss  DWORD PTR [ebp-0x1c],xmm2
10089b73:	f3 0f 11 5d e8       	movss  DWORD PTR [ebp-0x18],xmm3
10089b78:	eb 64                	jmp    0x10089bde
10089b7a:	83 fe 25             	cmp    esi,0x25
10089b7d:	0f 85 8b 00 00 00    	jne    0x10089c0e
10089b83:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10089b86:	f3 0f 10 15 04 1f 1a 	movss  xmm2,DWORD PTR ds:0x101a1f04
10089b8d:	10 
10089b8e:	f3 0f 10 45 ec       	movss  xmm0,DWORD PTR [ebp-0x14]
10089b93:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
10089b99:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10089b9e:	f3 0f 10 48 28       	movss  xmm1,DWORD PTR [eax+0x28]
10089ba3:	f3 0f 10 58 2c       	movss  xmm3,DWORD PTR [eax+0x2c]
10089ba8:	f3 0f 10 60 30       	movss  xmm4,DWORD PTR [eax+0x30]
10089bad:	f3 0f 59 ca          	mulss  xmm1,xmm2
10089bb1:	f3 0f 59 da          	mulss  xmm3,xmm2
10089bb5:	f3 0f 5c c1          	subss  xmm0,xmm1
10089bb9:	f3 0f 59 e2          	mulss  xmm4,xmm2
10089bbd:	f3 0f 11 45 e0       	movss  DWORD PTR [ebp-0x20],xmm0
10089bc2:	f3 0f 10 45 f0       	movss  xmm0,DWORD PTR [ebp-0x10]
10089bc7:	f3 0f 5c c3          	subss  xmm0,xmm3
10089bcb:	f3 0f 11 45 e4       	movss  DWORD PTR [ebp-0x1c],xmm0
10089bd0:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
10089bd5:	f3 0f 5c c4          	subss  xmm0,xmm4
10089bd9:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
10089bde:	8d 45 a8             	lea    eax,[ebp-0x58]
10089be1:	50                   	push   eax
10089be2:	51                   	push   ecx
10089be3:	6a 03                	push   0x3
10089be5:	6a 00                	push   0x0
10089be7:	8d 45 e0             	lea    eax,[ebp-0x20]
10089bea:	50                   	push   eax
10089beb:	8d 45 ec             	lea    eax,[ebp-0x14]
10089bee:	50                   	push   eax
10089bef:	e8 ec 0b 09 00       	call   0x1011a7e0
10089bf4:	f3 0f 10 45 b8       	movss  xmm0,DWORD PTR [ebp-0x48]
10089bf9:	83 c4 18             	add    esp,0x18
10089bfc:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
10089c03:	9f                   	lahf
10089c04:	f6 c4 44             	test   ah,0x44
10089c07:	7b 05                	jnp    0x10089c0e
10089c09:	be 24 00 00 00       	mov    esi,0x24
10089c0e:	8b 7b 04             	mov    edi,DWORD PTR [ebx+0x4]
10089c11:	ba cc ec 1b 10       	mov    edx,0x101beccc
10089c16:	8b 8f 0c 02 00 00    	mov    ecx,DWORD PTR [edi+0x20c]
10089c1c:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
10089c22:	f7 d9                	neg    ecx
10089c24:	1b c9                	sbb    ecx,ecx
10089c26:	23 c8                	and    ecx,eax
10089c28:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10089c2d:	8b 09                	mov    ecx,DWORD PTR [ecx]
10089c2f:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10089c35:	8a 01                	mov    al,BYTE PTR [ecx]
10089c37:	3a 02                	cmp    al,BYTE PTR [edx]
10089c39:	75 1a                	jne    0x10089c55
10089c3b:	84 c0                	test   al,al
10089c3d:	74 12                	je     0x10089c51
10089c3f:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
10089c42:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
10089c45:	75 0e                	jne    0x10089c55
10089c47:	83 c1 02             	add    ecx,0x2
10089c4a:	83 c2 02             	add    edx,0x2
10089c4d:	84 c0                	test   al,al
10089c4f:	75 e4                	jne    0x10089c35
10089c51:	33 c0                	xor    eax,eax
10089c53:	eb 05                	jmp    0x10089c5a
10089c55:	1b c0                	sbb    eax,eax
10089c57:	83 c8 01             	or     eax,0x1
10089c5a:	85 c0                	test   eax,eax
10089c5c:	75 0f                	jne    0x10089c6d
10089c5e:	83 bf 14 01 00 00 00 	cmp    DWORD PTR [edi+0x114],0x0
10089c65:	b8 15 00 00 00       	mov    eax,0x15
10089c6a:	0f 45 f0             	cmovne esi,eax
10089c6d:	5f                   	pop    edi
10089c6e:	8b c6                	mov    eax,esi
10089c70:	5e                   	pop    esi
10089c71:	5b                   	pop    ebx
10089c72:	8b e5                	mov    esp,ebp
10089c74:	5d                   	pop    ebp
10089c75:	c3                   	ret
