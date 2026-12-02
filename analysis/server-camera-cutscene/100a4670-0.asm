
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a4670 <.text+0xa3670>:
100a4670:	55                   	push   ebp
100a4671:	8b ec                	mov    ebp,esp
100a4673:	83 ec 10             	sub    esp,0x10
100a4676:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
100a467a:	53                   	push   ebx
100a467b:	8b d9                	mov    ebx,ecx
100a467d:	0f 84 70 04 00 00    	je     0x100a4af3
100a4683:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a4686:	83 b8 b8 00 00 00 00 	cmp    DWORD PTR [eax+0xb8],0x0
100a468d:	0f 84 60 04 00 00    	je     0x100a4af3
100a4693:	68 30 21 1a 10       	push   0x101a2130
100a4698:	6a 00                	push   0x0
100a469a:	e8 c1 3d 07 00       	call   0x10118460
100a469f:	83 c4 08             	add    esp,0x8
100a46a2:	85 c0                	test   eax,eax
100a46a4:	0f 84 49 04 00 00    	je     0x100a4af3
100a46aa:	57                   	push   edi
100a46ab:	ff 70 04             	push   DWORD PTR [eax+0x4]
100a46ae:	e8 2d df f6 ff       	call   0x100125e0
100a46b3:	8b f8                	mov    edi,eax
100a46b5:	83 c4 04             	add    esp,0x4
100a46b8:	89 7d fc             	mov    DWORD PTR [ebp-0x4],edi
100a46bb:	85 ff                	test   edi,edi
100a46bd:	0f 84 2f 04 00 00    	je     0x100a4af2
100a46c3:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100a46c9:	56                   	push   esi
100a46ca:	85 c9                	test   ecx,ecx
100a46cc:	0f 84 4d 02 00 00    	je     0x100a491f
100a46d2:	8b 11                	mov    edx,DWORD PTR [ecx]
100a46d4:	ff 52 20             	call   DWORD PTR [edx+0x20]
100a46d7:	85 c0                	test   eax,eax
100a46d9:	0f 84 40 02 00 00    	je     0x100a491f
100a46df:	8b 53 04             	mov    edx,DWORD PTR [ebx+0x4]
100a46e2:	83 ba 54 02 00 00 01 	cmp    DWORD PTR [edx+0x254],0x1
100a46e9:	0f 84 30 02 00 00    	je     0x100a491f
100a46ef:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a46f4:	b9 01 00 00 00       	mov    ecx,0x1
100a46f9:	89 4d 08             	mov    DWORD PTR [ebp+0x8],ecx
100a46fc:	39 88 90 00 00 00    	cmp    DWORD PTR [eax+0x90],ecx
100a4702:	0f 8c 03 02 00 00    	jl     0x100a490b
100a4708:	be b8 00 00 00       	mov    esi,0xb8
100a470d:	0f 1f 00             	nop    DWORD PTR [eax]
100a4710:	51                   	push   ecx
100a4711:	e8 6a 4f 07 00       	call   0x10119680
100a4716:	8b f8                	mov    edi,eax
100a4718:	83 c4 04             	add    esp,0x4
100a471b:	85 ff                	test   edi,edi
100a471d:	0f 84 ca 01 00 00    	je     0x100a48ed
100a4723:	8b cf                	mov    ecx,edi
100a4725:	e8 26 16 05 00       	call   0x100f5d50
100a472a:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a472d:	f6 80 a4 01 00 00 20 	test   BYTE PTR [eax+0x1a4],0x20
100a4734:	74 16                	je     0x100a474c
100a4736:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a4739:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100a473f:	50                   	push   eax
100a4740:	50                   	push   eax
100a4741:	e8 3a 2a 07 00       	call   0x10117180
100a4746:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a4749:	83 c4 08             	add    esp,0x8
100a474c:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
100a4753:	74 0c                	je     0x100a4761
100a4755:	6a 00                	push   0x0
100a4757:	8b cf                	mov    ecx,edi
100a4759:	e8 92 a8 03 00       	call   0x100deff0
100a475e:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a4761:	f6 80 a4 01 00 00 02 	test   BYTE PTR [eax+0x1a4],0x2
100a4768:	74 0a                	je     0x100a4774
100a476a:	83 8f 00 25 00 00 08 	or     DWORD PTR [edi+0x2500],0x8
100a4771:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a4774:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
100a477b:	74 0d                	je     0x100a478a
100a477d:	c7 87 b4 1e 00 00 01 	mov    DWORD PTR [edi+0x1eb4],0x1
100a4784:	00 00 00 
100a4787:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a478a:	f6 80 a4 01 00 00 40 	test   BYTE PTR [eax+0x1a4],0x40
100a4791:	74 07                	je     0x100a479a
100a4793:	83 8f 00 25 00 00 10 	or     DWORD PTR [edi+0x2500],0x10
100a479a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a479d:	81 88 a8 01 00 00 80 	or     DWORD PTR [eax+0x1a8],0x80
100a47a4:	00 00 00 
100a47a7:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a47aa:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100a47ad:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a47b3:	8d 41 50             	lea    eax,[ecx+0x50]
100a47b6:	50                   	push   eax
100a47b7:	8d 41 08             	lea    eax,[ecx+0x8]
100a47ba:	50                   	push   eax
100a47bb:	68 68 1c 1b 10       	push   0x101b1c68
100a47c0:	e8 8b 31 f7 ff       	call   0x10017950
100a47c5:	83 c4 10             	add    esp,0x10
100a47c8:	89 87 ac 05 00 00    	mov    DWORD PTR [edi+0x5ac],eax
100a47ce:	85 c0                	test   eax,eax
100a47d0:	0f 84 17 01 00 00    	je     0x100a48ed
100a47d6:	8b 53 04             	mov    edx,DWORD PTR [ebx+0x4]
100a47d9:	8b 8a 98 02 00 00    	mov    ecx,DWORD PTR [edx+0x298]
100a47df:	85 c9                	test   ecx,ecx
100a47e1:	74 12                	je     0x100a47f5
100a47e3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100a47e6:	89 88 98 02 00 00    	mov    DWORD PTR [eax+0x298],ecx
100a47ec:	8b 53 04             	mov    edx,DWORD PTR [ebx+0x4]
100a47ef:	8b 87 ac 05 00 00    	mov    eax,DWORD PTR [edi+0x5ac]
100a47f5:	8b 8a 54 02 00 00    	mov    ecx,DWORD PTR [edx+0x254]
100a47fb:	85 c9                	test   ecx,ecx
100a47fd:	74 0c                	je     0x100a480b
100a47ff:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100a4802:	89 88 54 02 00 00    	mov    DWORD PTR [eax+0x254],ecx
100a4808:	8b 53 04             	mov    edx,DWORD PTR [ebx+0x4]
100a480b:	8b 87 ac 05 00 00    	mov    eax,DWORD PTR [edi+0x5ac]
100a4811:	81 ba 60 01 00 00 b8 	cmp    DWORD PTR [edx+0x160],0xb8
100a4818:	00 00 00 
100a481b:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
100a481e:	b8 46 00 00 00       	mov    eax,0x46
100a4823:	0f 44 c6             	cmove  eax,esi
100a4826:	89 81 60 01 00 00    	mov    DWORD PTR [ecx+0x160],eax
100a482c:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a482f:	f3 0f 10 48 0c       	movss  xmm1,DWORD PTR [eax+0xc]
100a4834:	f3 0f 10 50 10       	movss  xmm2,DWORD PTR [eax+0x10]
100a4839:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
100a483e:	8d 45 f0             	lea    eax,[ebp-0x10]
100a4841:	50                   	push   eax
100a4842:	ff b7 ac 05 00 00    	push   DWORD PTR [edi+0x5ac]
100a4848:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
100a484d:	f3 0f 11 4d f4       	movss  DWORD PTR [ebp-0xc],xmm1
100a4852:	f3 0f 11 55 f8       	movss  DWORD PTR [ebp-0x8],xmm2
100a4857:	e8 84 57 07 00       	call   0x10119fe0
100a485c:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a485f:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
100a4865:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a486a:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100a4870:	8b 87 ac 05 00 00    	mov    eax,DWORD PTR [edi+0x5ac]
100a4876:	51                   	push   ecx
100a4877:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100a487a:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a4880:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
100a4886:	83 c4 10             	add    esp,0x10
100a4889:	8d 8f 88 03 00 00    	lea    ecx,[edi+0x388]
100a488f:	ff b7 ac 05 00 00    	push   DWORD PTR [edi+0x5ac]
100a4895:	e8 a6 2e f7 ff       	call   0x10017740
100a489a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a489d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a48a3:	6a 00                	push   0x0
100a48a5:	ff 35 4c 66 22 10    	push   DWORD PTR ds:0x1022664c
100a48ab:	6a 01                	push   0x1
100a48ad:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a48b3:	83 c4 10             	add    esp,0x10
100a48b6:	8d 8f 88 03 00 00    	lea    ecx,[edi+0x388]
100a48bc:	e8 df 2e f7 ff       	call   0x100177a0
100a48c1:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100a48c4:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a48ca:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100a48d0:	50                   	push   eax
100a48d1:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100a48d7:	6a 00                	push   0x0
100a48d9:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a48df:	83 c4 0c             	add    esp,0xc
100a48e2:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100a48e8:	be b8 00 00 00       	mov    esi,0xb8
100a48ed:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
100a48f0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a48f5:	41                   	inc    ecx
100a48f6:	89 4d 08             	mov    DWORD PTR [ebp+0x8],ecx
100a48f9:	3b 88 90 00 00 00    	cmp    ecx,DWORD PTR [eax+0x90]
100a48ff:	0f 8e 0b fe ff ff    	jle    0x100a4710
100a4905:	8b 53 04             	mov    edx,DWORD PTR [ebx+0x4]
100a4908:	8b 7d fc             	mov    edi,DWORD PTR [ebp-0x4]
100a490b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a490e:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100a4914:	89 82 9c 01 00 00    	mov    DWORD PTR [edx+0x19c],eax
100a491a:	e9 bc 01 00 00       	jmp    0x100a4adb
100a491f:	8b cf                	mov    ecx,edi
100a4921:	e8 2a 14 05 00       	call   0x100f5d50
100a4926:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a4929:	f6 80 a4 01 00 00 20 	test   BYTE PTR [eax+0x1a4],0x20
100a4930:	74 16                	je     0x100a4948
100a4932:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a4935:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100a493b:	50                   	push   eax
100a493c:	50                   	push   eax
100a493d:	e8 3e 28 07 00       	call   0x10117180
100a4942:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a4945:	83 c4 08             	add    esp,0x8
100a4948:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
100a494f:	74 0c                	je     0x100a495d
100a4951:	6a 00                	push   0x0
100a4953:	8b cf                	mov    ecx,edi
100a4955:	e8 96 a6 03 00       	call   0x100deff0
100a495a:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a495d:	f6 80 a4 01 00 00 02 	test   BYTE PTR [eax+0x1a4],0x2
100a4964:	74 0a                	je     0x100a4970
100a4966:	83 8f 00 25 00 00 08 	or     DWORD PTR [edi+0x2500],0x8
100a496d:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a4970:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
100a4977:	74 0a                	je     0x100a4983
100a4979:	c7 87 b4 1e 00 00 01 	mov    DWORD PTR [edi+0x1eb4],0x1
100a4980:	00 00 00 
100a4983:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a4986:	81 88 a8 01 00 00 80 	or     DWORD PTR [eax+0x1a8],0x80
100a498d:	00 00 00 
100a4990:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100a4993:	f6 81 a4 01 00 00 40 	test   BYTE PTR [ecx+0x1a4],0x40
100a499a:	74 0a                	je     0x100a49a6
100a499c:	83 8f 00 25 00 00 10 	or     DWORD PTR [edi+0x2500],0x10
100a49a3:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100a49a6:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a49a9:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a49af:	8d 41 50             	lea    eax,[ecx+0x50]
100a49b2:	50                   	push   eax
100a49b3:	8d 41 08             	lea    eax,[ecx+0x8]
100a49b6:	50                   	push   eax
100a49b7:	68 68 1c 1b 10       	push   0x101b1c68
100a49bc:	e8 8f 2f f7 ff       	call   0x10017950
100a49c1:	83 c4 10             	add    esp,0x10
100a49c4:	89 87 ac 05 00 00    	mov    DWORD PTR [edi+0x5ac],eax
100a49ca:	85 c0                	test   eax,eax
100a49cc:	0f 84 09 01 00 00    	je     0x100a4adb
100a49d2:	8b 53 04             	mov    edx,DWORD PTR [ebx+0x4]
100a49d5:	8b 8a 98 02 00 00    	mov    ecx,DWORD PTR [edx+0x298]
100a49db:	85 c9                	test   ecx,ecx
100a49dd:	74 0c                	je     0x100a49eb
100a49df:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100a49e2:	89 88 98 02 00 00    	mov    DWORD PTR [eax+0x298],ecx
100a49e8:	8b 53 04             	mov    edx,DWORD PTR [ebx+0x4]
100a49eb:	8b 87 ac 05 00 00    	mov    eax,DWORD PTR [edi+0x5ac]
100a49f1:	be b8 00 00 00       	mov    esi,0xb8
100a49f6:	39 b2 60 01 00 00    	cmp    DWORD PTR [edx+0x160],esi
100a49fc:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
100a49ff:	b8 46 00 00 00       	mov    eax,0x46
100a4a04:	0f 44 c6             	cmove  eax,esi
100a4a07:	89 81 60 01 00 00    	mov    DWORD PTR [ecx+0x160],eax
100a4a0d:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a4a10:	f3 0f 10 48 0c       	movss  xmm1,DWORD PTR [eax+0xc]
100a4a15:	f3 0f 10 50 10       	movss  xmm2,DWORD PTR [eax+0x10]
100a4a1a:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
100a4a1f:	8d 45 f0             	lea    eax,[ebp-0x10]
100a4a22:	50                   	push   eax
100a4a23:	ff b7 ac 05 00 00    	push   DWORD PTR [edi+0x5ac]
100a4a29:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
100a4a2e:	f3 0f 11 4d f4       	movss  DWORD PTR [ebp-0xc],xmm1
100a4a33:	f3 0f 11 55 f8       	movss  DWORD PTR [ebp-0x8],xmm2
100a4a38:	e8 a3 55 07 00       	call   0x10119fe0
100a4a3d:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a4a40:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
100a4a46:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a4a4b:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100a4a51:	8b 87 ac 05 00 00    	mov    eax,DWORD PTR [edi+0x5ac]
100a4a57:	51                   	push   ecx
100a4a58:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100a4a5b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a4a61:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
100a4a67:	83 c4 10             	add    esp,0x10
100a4a6a:	8d 8f 88 03 00 00    	lea    ecx,[edi+0x388]
100a4a70:	ff b7 ac 05 00 00    	push   DWORD PTR [edi+0x5ac]
100a4a76:	e8 c5 2c f7 ff       	call   0x10017740
100a4a7b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a4a7e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a4a84:	6a 00                	push   0x0
100a4a86:	ff 35 4c 66 22 10    	push   DWORD PTR ds:0x1022664c
100a4a8c:	6a 01                	push   0x1
100a4a8e:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a4a94:	83 c4 10             	add    esp,0x10
100a4a97:	8d 8f 88 03 00 00    	lea    ecx,[edi+0x388]
100a4a9d:	e8 fe 2c f7 ff       	call   0x100177a0
100a4aa2:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100a4aa5:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a4aab:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100a4ab1:	50                   	push   eax
100a4ab2:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100a4ab8:	6a 00                	push   0x0
100a4aba:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a4ac0:	83 c4 0c             	add    esp,0xc
100a4ac3:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100a4ac9:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a4acc:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100a4acf:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100a4ad5:	89 81 9c 01 00 00    	mov    DWORD PTR [ecx+0x19c],eax
100a4adb:	8b 03                	mov    eax,DWORD PTR [ebx]
100a4add:	51                   	push   ecx
100a4ade:	8b cb                	mov    ecx,ebx
100a4ae0:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a4ae7:	ff 50 08             	call   DWORD PTR [eax+0x8]
100a4aea:	c7 43 78 a0 f4 09 10 	mov    DWORD PTR [ebx+0x78],0x1009f4a0
100a4af1:	5e                   	pop    esi
100a4af2:	5f                   	pop    edi
100a4af3:	5b                   	pop    ebx
100a4af4:	8b e5                	mov    esp,ebp
100a4af6:	5d                   	pop    ebp
100a4af7:	c2 10 00             	ret    0x10
