
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10041710 <.text+0x40710>:
10041710:	55                   	push   ebp
10041711:	8b ec                	mov    ebp,esp
10041713:	83 e4 f8             	and    esp,0xfffffff8
10041716:	83 ec 10             	sub    esp,0x10
10041719:	56                   	push   esi
1004171a:	57                   	push   edi
1004171b:	8b f9                	mov    edi,ecx
1004171d:	8b 87 d0 02 00 00    	mov    eax,DWORD PTR [edi+0x2d0]
10041723:	39 87 18 02 00 00    	cmp    DWORD PTR [edi+0x218],eax
10041729:	74 06                	je     0x10041731
1004172b:	89 87 18 02 00 00    	mov    DWORD PTR [edi+0x218],eax
10041731:	83 bf 14 02 00 00 05 	cmp    DWORD PTR [edi+0x214],0x5
10041738:	75 20                	jne    0x1004175a
1004173a:	e8 11 f8 ff ff       	call   0x10040f50
1004173f:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10041742:	3b 81 2c 01 00 00    	cmp    eax,DWORD PTR [ecx+0x12c]
10041748:	74 10                	je     0x1004175a
1004174a:	8b 07                	mov    eax,DWORD PTR [edi]
1004174c:	8b cf                	mov    ecx,edi
1004174e:	ff b7 14 02 00 00    	push   DWORD PTR [edi+0x214]
10041754:	ff 90 b0 01 00 00    	call   DWORD PTR [eax+0x1b0]
1004175a:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
1004175d:	f3 0f 10 af f0 00 00 	movss  xmm5,DWORD PTR [edi+0xf0]
10041764:	00 
10041765:	f3 0f 10 25 70 e0 1a 	movss  xmm4,DWORD PTR ds:0x101ae070
1004176c:	10 
1004176d:	f3 0f 10 87 ac 03 00 	movss  xmm0,DWORD PTR [edi+0x3ac]
10041774:	00 
10041775:	f3 0f 10 30          	movss  xmm6,DWORD PTR [eax]
10041779:	f3 0f 10 15 7c e0 1a 	movss  xmm2,DWORD PTR ds:0x101ae07c
10041780:	10 
10041781:	f3 0f 10 58 04       	movss  xmm3,DWORD PTR [eax+0x4]
10041786:	f3 0f 10 48 08       	movss  xmm1,DWORD PTR [eax+0x8]
1004178b:	f3 0f 59 f5          	mulss  xmm6,xmm5
1004178f:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
10041792:	f3 0f 59 c2          	mulss  xmm0,xmm2
10041796:	6a 01                	push   0x1
10041798:	f3 0f 59 dd          	mulss  xmm3,xmm5
1004179c:	f3 0f 59 f4          	mulss  xmm6,xmm4
100417a0:	f3 0f 59 dc          	mulss  xmm3,xmm4
100417a4:	f3 0f 58 f0          	addss  xmm6,xmm0
100417a8:	f3 0f 59 cd          	mulss  xmm1,xmm5
100417ac:	f3 0f 10 87 b0 03 00 	movss  xmm0,DWORD PTR [edi+0x3b0]
100417b3:	00 
100417b4:	f3 0f 59 c2          	mulss  xmm0,xmm2
100417b8:	f3 0f 59 cc          	mulss  xmm1,xmm4
100417bc:	f3 0f 58 d8          	addss  xmm3,xmm0
100417c0:	f3 0f 10 87 b4 03 00 	movss  xmm0,DWORD PTR [edi+0x3b4]
100417c7:	00 
100417c8:	f3 0f 59 c2          	mulss  xmm0,xmm2
100417cc:	f3 0f 58 c8          	addss  xmm1,xmm0
100417d0:	0f 14 f3             	unpcklps xmm6,xmm3
100417d3:	66 0f d6 b7 ac 03 00 	movq   QWORD PTR [edi+0x3ac],xmm6
100417da:	00 
100417db:	f3 0f 11 4c 24 18    	movss  DWORD PTR [esp+0x18],xmm1
100417e1:	8b 44 24 18          	mov    eax,DWORD PTR [esp+0x18]
100417e5:	89 87 b4 03 00 00    	mov    DWORD PTR [edi+0x3b4],eax
100417eb:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
100417f0:	f3 0f 10 56 0c       	movss  xmm2,DWORD PTR [esi+0xc]
100417f5:	f3 0f 10 af b0 03 00 	movss  xmm5,DWORD PTR [edi+0x3b0]
100417fc:	00 
100417fd:	f3 0f 10 9f ac 03 00 	movss  xmm3,DWORD PTR [edi+0x3ac]
10041804:	00 
10041805:	f3 0f 58 d5          	addss  xmm2,xmm5
10041809:	f3 0f 10 4e 10       	movss  xmm1,DWORD PTR [esi+0x10]
1004180e:	f3 0f 58 c3          	addss  xmm0,xmm3
10041812:	f3 0f 10 a7 b4 03 00 	movss  xmm4,DWORD PTR [edi+0x3b4]
10041819:	00 
1004181a:	f3 0f 59 db          	mulss  xmm3,xmm3
1004181e:	f3 0f 58 cc          	addss  xmm1,xmm4
10041822:	f3 0f 59 ed          	mulss  xmm5,xmm5
10041826:	f3 0f 59 e4          	mulss  xmm4,xmm4
1004182a:	f3 0f 58 dd          	addss  xmm3,xmm5
1004182e:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
10041834:	f3 0f 11 4c 24 18    	movss  DWORD PTR [esp+0x18],xmm1
1004183a:	0f 57 c9             	xorps  xmm1,xmm1
1004183d:	f3 0f 11 54 24 14    	movss  DWORD PTR [esp+0x14],xmm2
10041843:	f3 0f 58 dc          	addss  xmm3,xmm4
10041847:	0f 5a c3             	cvtps2pd xmm0,xmm3
1004184a:	66 0f 2e c8          	ucomisd xmm1,xmm0
1004184e:	77 06                	ja     0x10041856
10041850:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10041854:	eb 05                	jmp    0x1004185b
10041856:	e8 35 a6 12 00       	call   0x1016be90
1004185b:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1004185f:	51                   	push   ecx
10041860:	8d 44 24 14          	lea    eax,[esp+0x14]
10041864:	f3 0f 59 45 10       	mulss  xmm0,DWORD PTR [ebp+0x10]
10041869:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1004186e:	50                   	push   eax
1004186f:	ff b6 0c 02 00 00    	push   DWORD PTR [esi+0x20c]
10041875:	e8 a6 7b 0d 00       	call   0x10119420
1004187a:	83 c4 10             	add    esp,0x10
1004187d:	5f                   	pop    edi
1004187e:	5e                   	pop    esi
1004187f:	8b e5                	mov    esp,ebp
10041881:	5d                   	pop    ebp
10041882:	c2 0c 00             	ret    0xc
