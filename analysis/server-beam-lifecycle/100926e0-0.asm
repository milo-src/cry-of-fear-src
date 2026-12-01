
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100926e0 <.text+0x916e0>:
100926e0:	55                   	push   ebp
100926e1:	8b ec                	mov    ebp,esp
100926e3:	83 ec 10             	sub    esp,0x10
100926e6:	8b c1                	mov    eax,ecx
100926e8:	56                   	push   esi
100926e9:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100926ec:	e8 ef 79 00 00       	call   0x1009a0e0
100926f1:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100926f4:	f3 0f 10 46 10       	movss  xmm0,DWORD PTR [esi+0x10]
100926f9:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
10092700:	9f                   	lahf
10092701:	f6 c4 44             	test   ah,0x44
10092704:	0f 8b 1e 01 00 00    	jnp    0x10092828
1009270a:	57                   	push   edi
1009270b:	8b 7e 30             	mov    edi,DWORD PTR [esi+0x30]
1009270e:	85 ff                	test   edi,edi
10092710:	0f 84 11 01 00 00    	je     0x10092827
10092716:	8b 7f 7c             	mov    edi,DWORD PTR [edi+0x7c]
10092719:	85 ff                	test   edi,edi
1009271b:	0f 84 06 01 00 00    	je     0x10092827
10092721:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
10092724:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
10092727:	f3 0f 10 89 e4 01 00 	movss  xmm1,DWORD PTR [ecx+0x1e4]
1009272e:	00 
1009272f:	0f 2f 0d 70 13 1a 10 	comiss xmm1,DWORD PTR ds:0x101a1370
10092736:	0f 86 c0 00 00 00    	jbe    0x100927fc
1009273c:	e8 2f 99 08 00       	call   0x1011c070
10092741:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
10092744:	f3 0f 10 46 14       	movss  xmm0,DWORD PTR [esi+0x14]
10092749:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1009274c:	8d 4d f0             	lea    ecx,[ebp-0x10]
1009274f:	f3 0f 5c 40 08       	subss  xmm0,DWORD PTR [eax+0x8]
10092754:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
10092759:	f3 0f 10 46 18       	movss  xmm0,DWORD PTR [esi+0x18]
1009275e:	f3 0f 5c 40 0c       	subss  xmm0,DWORD PTR [eax+0xc]
10092763:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
10092768:	f3 0f 10 46 1c       	movss  xmm0,DWORD PTR [esi+0x1c]
1009276d:	8b f0                	mov    esi,eax
1009276f:	f3 0f 5c 40 10       	subss  xmm0,DWORD PTR [eax+0x10]
10092774:	f3 0f 2c 80 68 01 00 	cvttss2si eax,DWORD PTR [eax+0x168]
1009277b:	00 
1009277c:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
10092781:	50                   	push   eax
10092782:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10092785:	83 ec 0c             	sub    esp,0xc
10092788:	54                   	push   esp
10092789:	e8 e2 56 f8 ff       	call   0x10017e70
1009278e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10092793:	51                   	push   ecx
10092794:	8b cf                	mov    ecx,edi
10092796:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1009279a:	f3 0f 5c 86 e8 01 00 	subss  xmm0,DWORD PTR [esi+0x1e8]
100927a1:	00 
100927a2:	8b 07                	mov    eax,DWORD PTR [edi]
100927a4:	f3 0f 59 86 e4 01 00 	mulss  xmm0,DWORD PTR [esi+0x1e4]
100927ab:	00 
100927ac:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100927b1:	56                   	push   esi
100927b2:	ff 50 60             	call   DWORD PTR [eax+0x60]
100927b5:	8b 75 fc             	mov    esi,DWORD PTR [ebp-0x4]
100927b8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100927bb:	50                   	push   eax
100927bc:	50                   	push   eax
100927bd:	e8 2e 91 08 00       	call   0x1011b8f0
100927c2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100927c5:	83 c4 08             	add    esp,0x8
100927c8:	f6 80 a4 01 00 00 40 	test   BYTE PTR [eax+0x1a4],0x40
100927cf:	74 56                	je     0x10092827
100927d1:	8b 07                	mov    eax,DWORD PTR [edi]
100927d3:	8b cf                	mov    ecx,edi
100927d5:	8b 80 c0 00 00 00    	mov    eax,DWORD PTR [eax+0xc0]
100927db:	ff d0                	call   eax
100927dd:	85 c0                	test   eax,eax
100927df:	74 46                	je     0x10092827
100927e1:	6a 04                	push   0x4
100927e3:	6a 00                	push   0x0
100927e5:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100927eb:	83 c0 1c             	add    eax,0x1c
100927ee:	50                   	push   eax
100927ef:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100927f2:	e8 b9 58 08 00       	call   0x101180b0
100927f7:	83 c4 10             	add    esp,0x10
100927fa:	eb 2b                	jmp    0x10092827
100927fc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10092801:	8b 17                	mov    edx,DWORD PTR [edi]
10092803:	6a 00                	push   0x0
10092805:	51                   	push   ecx
10092806:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1009280a:	f3 0f 5c 81 e8 01 00 	subss  xmm0,DWORD PTR [ecx+0x1e8]
10092811:	00 
10092812:	8b cf                	mov    ecx,edi
10092814:	f3 0f 59 c1          	mulss  xmm0,xmm1
10092818:	0f 57 05 e0 13 1a 10 	xorps  xmm0,XMMWORD PTR ds:0x101a13e0
1009281f:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10092824:	ff 52 68             	call   DWORD PTR [edx+0x68]
10092827:	5f                   	pop    edi
10092828:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1009282b:	5e                   	pop    esi
1009282c:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
1009282f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10092834:	8b 00                	mov    eax,DWORD PTR [eax]
10092836:	89 81 e8 01 00 00    	mov    DWORD PTR [ecx+0x1e8],eax
1009283c:	8b e5                	mov    esp,ebp
1009283e:	5d                   	pop    ebp
1009283f:	c2 04 00             	ret    0x4
