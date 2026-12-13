
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10112800 <.text+0x111800>:
10112800:	55                   	push   ebp
10112801:	8b ec                	mov    ebp,esp
10112803:	83 e4 f8             	and    esp,0xfffffff8
10112806:	51                   	push   ecx
10112807:	53                   	push   ebx
10112808:	56                   	push   esi
10112809:	57                   	push   edi
1011280a:	6a 01                	push   0x1
1011280c:	8b f9                	mov    edi,ecx
1011280e:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
10112814:	8b d8                	mov    ebx,eax
10112816:	83 c4 04             	add    esp,0x4
10112819:	85 db                	test   ebx,ebx
1011281b:	74 7f                	je     0x1011289c
1011281d:	8b 17                	mov    edx,DWORD PTR [edi]
1011281f:	51                   	push   ecx
10112820:	8b cf                	mov    ecx,edi
10112822:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
10112829:	ff 52 08             	call   DWORD PTR [edx+0x8]
1011282c:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
1011282f:	f3 0f 10 8b 88 00 00 	movss  xmm1,DWORD PTR [ebx+0x88]
10112836:	00 
10112837:	f3 0f 10 93 8c 00 00 	movss  xmm2,DWORD PTR [ebx+0x8c]
1011283e:	00 
1011283f:	f3 0f 10 83 90 00 00 	movss  xmm0,DWORD PTR [ebx+0x90]
10112846:	00 
10112847:	f3 0f 5c 56 0c       	subss  xmm2,DWORD PTR [esi+0xc]
1011284c:	f3 0f 5c 4e 08       	subss  xmm1,DWORD PTR [esi+0x8]
10112851:	f3 0f 5c 46 10       	subss  xmm0,DWORD PTR [esi+0x10]
10112856:	f3 0f 59 d2          	mulss  xmm2,xmm2
1011285a:	f3 0f 59 c9          	mulss  xmm1,xmm1
1011285e:	f3 0f 59 c0          	mulss  xmm0,xmm0
10112862:	f3 0f 58 d1          	addss  xmm2,xmm1
10112866:	0f 57 c9             	xorps  xmm1,xmm1
10112869:	f3 0f 58 d0          	addss  xmm2,xmm0
1011286d:	0f 5a c2             	cvtps2pd xmm0,xmm2
10112870:	66 0f 2e c8          	ucomisd xmm1,xmm0
10112874:	77 06                	ja     0x1011287c
10112876:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1011287a:	eb 05                	jmp    0x10112881
1011287c:	e8 0f 96 05 00       	call   0x1016be90
10112881:	0f 57 c9             	xorps  xmm1,xmm1
10112884:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
10112888:	f3 0f 10 86 48 01 00 	movss  xmm0,DWORD PTR [esi+0x148]
1011288f:	00 
10112890:	0f 2f c1             	comiss xmm0,xmm1
10112893:	72 07                	jb     0x1011289c
10112895:	8b cf                	mov    ecx,edi
10112897:	e8 04 c2 ff ff       	call   0x1010eaa0
1011289c:	5f                   	pop    edi
1011289d:	5e                   	pop    esi
1011289e:	5b                   	pop    ebx
1011289f:	8b e5                	mov    esp,ebp
101128a1:	5d                   	pop    ebp
101128a2:	c3                   	ret
