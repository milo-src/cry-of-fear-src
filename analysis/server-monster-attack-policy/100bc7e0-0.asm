
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100bc7e0 <.text+0xbb7e0>:
100bc7e0:	55                   	push   ebp
100bc7e1:	8b ec                	mov    ebp,esp
100bc7e3:	83 e4 f8             	and    esp,0xfffffff8
100bc7e6:	83 ec 0c             	sub    esp,0xc
100bc7e9:	53                   	push   ebx
100bc7ea:	56                   	push   esi
100bc7eb:	57                   	push   edi
100bc7ec:	8b f9                	mov    edi,ecx
100bc7ee:	c7 44 24 14 00 20 00 	mov    DWORD PTR [esp+0x14],0x2000
100bc7f5:	00 
100bc7f6:	33 c0                	xor    eax,eax
100bc7f8:	33 db                	xor    ebx,ebx
100bc7fa:	89 44 24 10          	mov    DWORD PTR [esp+0x10],eax
100bc7fe:	8b 77 10             	mov    esi,DWORD PTR [edi+0x10]
100bc801:	85 f6                	test   esi,esi
100bc803:	0f 84 2a 01 00 00    	je     0x100bc933
100bc809:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
100bc810:	8b 06                	mov    eax,DWORD PTR [esi]
100bc812:	8b ce                	mov    ecx,esi
100bc814:	ff 90 bc 00 00 00    	call   DWORD PTR [eax+0xbc]
100bc81a:	85 c0                	test   eax,eax
100bc81c:	0f 84 02 01 00 00    	je     0x100bc924
100bc822:	8b 07                	mov    eax,DWORD PTR [edi]
100bc824:	8b cf                	mov    ecx,edi
100bc826:	56                   	push   esi
100bc827:	ff 90 38 01 00 00    	call   DWORD PTR [eax+0x138]
100bc82d:	8b 17                	mov    edx,DWORD PTR [edi]
100bc82f:	8b cf                	mov    ecx,edi
100bc831:	56                   	push   esi
100bc832:	3b c3                	cmp    eax,ebx
100bc834:	7e 6e                	jle    0x100bc8a4
100bc836:	ff 92 38 01 00 00    	call   DWORD PTR [edx+0x138]
100bc83c:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100bc83f:	8b d8                	mov    ebx,eax
100bc841:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100bc844:	f3 0f 10 48 08       	movss  xmm1,DWORD PTR [eax+0x8]
100bc849:	f3 0f 10 50 0c       	movss  xmm2,DWORD PTR [eax+0xc]
100bc84e:	f3 0f 5c 51 0c       	subss  xmm2,DWORD PTR [ecx+0xc]
100bc853:	f3 0f 5c 49 08       	subss  xmm1,DWORD PTR [ecx+0x8]
100bc858:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
100bc85d:	f3 0f 5c 41 10       	subss  xmm0,DWORD PTR [ecx+0x10]
100bc862:	f3 0f 59 d2          	mulss  xmm2,xmm2
100bc866:	f3 0f 59 c9          	mulss  xmm1,xmm1
100bc86a:	f3 0f 59 c0          	mulss  xmm0,xmm0
100bc86e:	f3 0f 58 d1          	addss  xmm2,xmm1
100bc872:	0f 57 c9             	xorps  xmm1,xmm1
100bc875:	f3 0f 58 d0          	addss  xmm2,xmm0
100bc879:	0f 5a c2             	cvtps2pd xmm0,xmm2
100bc87c:	66 0f 2e c8          	ucomisd xmm1,xmm0
100bc880:	77 06                	ja     0x100bc888
100bc882:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100bc886:	eb 05                	jmp    0x100bc88d
100bc888:	e8 03 f6 0a 00       	call   0x1016be90
100bc88d:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100bc891:	f3 0f 2c c0          	cvttss2si eax,xmm0
100bc895:	89 44 24 14          	mov    DWORD PTR [esp+0x14],eax
100bc899:	8b c6                	mov    eax,esi
100bc89b:	89 44 24 10          	mov    DWORD PTR [esp+0x10],eax
100bc89f:	e9 84 00 00 00       	jmp    0x100bc928
100bc8a4:	ff 92 38 01 00 00    	call   DWORD PTR [edx+0x138]
100bc8aa:	3b c3                	cmp    eax,ebx
100bc8ac:	75 76                	jne    0x100bc924
100bc8ae:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100bc8b1:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100bc8b4:	f3 0f 10 48 08       	movss  xmm1,DWORD PTR [eax+0x8]
100bc8b9:	f3 0f 10 50 0c       	movss  xmm2,DWORD PTR [eax+0xc]
100bc8be:	f3 0f 5c 51 0c       	subss  xmm2,DWORD PTR [ecx+0xc]
100bc8c3:	f3 0f 5c 49 08       	subss  xmm1,DWORD PTR [ecx+0x8]
100bc8c8:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
100bc8cd:	f3 0f 5c 41 10       	subss  xmm0,DWORD PTR [ecx+0x10]
100bc8d2:	f3 0f 59 d2          	mulss  xmm2,xmm2
100bc8d6:	f3 0f 59 c9          	mulss  xmm1,xmm1
100bc8da:	f3 0f 59 c0          	mulss  xmm0,xmm0
100bc8de:	f3 0f 58 d1          	addss  xmm2,xmm1
100bc8e2:	0f 57 c9             	xorps  xmm1,xmm1
100bc8e5:	f3 0f 58 d0          	addss  xmm2,xmm0
100bc8e9:	0f 5a c2             	cvtps2pd xmm0,xmm2
100bc8ec:	66 0f 2e c8          	ucomisd xmm1,xmm0
100bc8f0:	77 06                	ja     0x100bc8f8
100bc8f2:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100bc8f6:	eb 05                	jmp    0x100bc8fd
100bc8f8:	e8 93 f5 0a 00       	call   0x1016be90
100bc8fd:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100bc901:	f3 0f 2c c0          	cvttss2si eax,xmm0
100bc905:	3b 44 24 14          	cmp    eax,DWORD PTR [esp+0x14]
100bc909:	7f 19                	jg     0x100bc924
100bc90b:	89 44 24 14          	mov    DWORD PTR [esp+0x14],eax
100bc90f:	8b cf                	mov    ecx,edi
100bc911:	8b 07                	mov    eax,DWORD PTR [edi]
100bc913:	56                   	push   esi
100bc914:	ff 90 38 01 00 00    	call   DWORD PTR [eax+0x138]
100bc91a:	8b d8                	mov    ebx,eax
100bc91c:	8b c6                	mov    eax,esi
100bc91e:	89 44 24 10          	mov    DWORD PTR [esp+0x10],eax
100bc922:	eb 04                	jmp    0x100bc928
100bc924:	8b 44 24 10          	mov    eax,DWORD PTR [esp+0x10]
100bc928:	8b 76 10             	mov    esi,DWORD PTR [esi+0x10]
100bc92b:	85 f6                	test   esi,esi
100bc92d:	0f 85 dd fe ff ff    	jne    0x100bc810
100bc933:	5f                   	pop    edi
100bc934:	5e                   	pop    esi
100bc935:	5b                   	pop    ebx
100bc936:	8b e5                	mov    esp,ebp
100bc938:	5d                   	pop    ebp
100bc939:	c3                   	ret
