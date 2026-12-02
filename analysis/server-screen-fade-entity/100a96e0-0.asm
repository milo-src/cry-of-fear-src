
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a96e0 <.text+0xa86e0>:
100a96e0:	55                   	push   ebp
100a96e1:	8b ec                	mov    ebp,esp
100a96e3:	51                   	push   ecx
100a96e4:	53                   	push   ebx
100a96e5:	56                   	push   esi
100a96e6:	8b f1                	mov    esi,ecx
100a96e8:	57                   	push   edi
100a96e9:	51                   	push   ecx
100a96ea:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a96ed:	8b 16                	mov    edx,DWORD PTR [esi]
100a96ef:	c7 86 dc 00 00 00 01 	mov    DWORD PTR [esi+0xdc],0x1
100a96f6:	00 00 00 
100a96f9:	f3 0f 10 80 dc 01 00 	movss  xmm0,DWORD PTR [eax+0x1dc]
100a9700:	00 
100a9701:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100a9706:	ff 52 08             	call   DWORD PTR [edx+0x8]
100a9709:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
100a970c:	8b 9f a4 01 00 00    	mov    ebx,DWORD PTR [edi+0x1a4]
100a9712:	8b cb                	mov    ecx,ebx
100a9714:	f7 d1                	not    ecx
100a9716:	8b c3                	mov    eax,ebx
100a9718:	83 e1 01             	and    ecx,0x1
100a971b:	8b d1                	mov    edx,ecx
100a971d:	83 ca 02             	or     edx,0x2
100a9720:	24 02                	and    al,0x2
100a9722:	8b c3                	mov    eax,ebx
100a9724:	0f 44 d1             	cmove  edx,ecx
100a9727:	8b ca                	mov    ecx,edx
100a9729:	83 c9 04             	or     ecx,0x4
100a972c:	24 08                	and    al,0x8
100a972e:	0f 44 ca             	cmove  ecx,edx
100a9731:	89 4d fc             	mov    DWORD PTR [ebp-0x4],ecx
100a9734:	f6 c3 04             	test   bl,0x4
100a9737:	74 50                	je     0x100a9789
100a9739:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100a973c:	8b cf                	mov    ecx,edi
100a973e:	8b 07                	mov    eax,DWORD PTR [edi]
100a9740:	ff 90 d4 00 00 00    	call   DWORD PTR [eax+0xd4]
100a9746:	85 c0                	test   eax,eax
100a9748:	74 76                	je     0x100a97c0
100a974a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a974d:	ff 75 fc             	push   DWORD PTR [ebp-0x4]
100a9750:	f3 0f 2c 81 50 01 00 	cvttss2si eax,DWORD PTR [ecx+0x150]
100a9757:	00 
100a9758:	f3 0f 10 81 e0 01 00 	movss  xmm0,DWORD PTR [ecx+0x1e0]
100a975f:	00 
100a9760:	50                   	push   eax
100a9761:	83 ec 08             	sub    esp,0x8
100a9764:	8d 81 54 01 00 00    	lea    eax,[ecx+0x154]
100a976a:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
100a9770:	f3 0f 10 81 dc 01 00 	movss  xmm0,DWORD PTR [ecx+0x1dc]
100a9777:	00 
100a9778:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100a977d:	50                   	push   eax
100a977e:	57                   	push   edi
100a977f:	e8 7c 04 07 00       	call   0x10119c00
100a9784:	83 c4 18             	add    esp,0x18
100a9787:	eb 37                	jmp    0x100a97c0
100a9789:	f3 0f 2c 87 50 01 00 	cvttss2si eax,DWORD PTR [edi+0x150]
100a9790:	00 
100a9791:	51                   	push   ecx
100a9792:	f3 0f 10 87 e0 01 00 	movss  xmm0,DWORD PTR [edi+0x1e0]
100a9799:	00 
100a979a:	50                   	push   eax
100a979b:	83 ec 08             	sub    esp,0x8
100a979e:	8d 87 54 01 00 00    	lea    eax,[edi+0x154]
100a97a4:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
100a97aa:	f3 0f 10 87 dc 01 00 	movss  xmm0,DWORD PTR [edi+0x1dc]
100a97b1:	00 
100a97b2:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100a97b7:	50                   	push   eax
100a97b8:	e8 93 04 07 00       	call   0x10119c50
100a97bd:	83 c4 14             	add    esp,0x14
100a97c0:	51                   	push   ecx
100a97c1:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a97c8:	8b ce                	mov    ecx,esi
100a97ca:	6a 03                	push   0x3
100a97cc:	56                   	push   esi
100a97cd:	e8 ae 92 05 00       	call   0x10102a80
100a97d2:	5f                   	pop    edi
100a97d3:	5e                   	pop    esi
100a97d4:	5b                   	pop    ebx
100a97d5:	8b e5                	mov    esp,ebp
100a97d7:	5d                   	pop    ebp
100a97d8:	c2 10 00             	ret    0x10
