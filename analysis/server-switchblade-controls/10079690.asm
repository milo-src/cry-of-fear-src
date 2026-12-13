
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10079690 <.text+0x78690>:
10079690:	55                   	push   ebp
10079691:	8b ec                	mov    ebp,esp
10079693:	83 e4 f8             	and    esp,0xfffffff8
10079696:	83 ec 6c             	sub    esp,0x6c
10079699:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
1007969c:	53                   	push   ebx
1007969d:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
100796a0:	f3 0f 10 0d 68 bb 1b 	movss  xmm1,DWORD PTR ds:0x101bbb68
100796a7:	10 
100796a8:	56                   	push   esi
100796a9:	57                   	push   edi
100796aa:	8b 7d 0c             	mov    edi,DWORD PTR [ebp+0xc]
100796ad:	89 44 24 20          	mov    DWORD PTR [esp+0x20],eax
100796b1:	8b 45 14             	mov    eax,DWORD PTR [ebp+0x14]
100796b4:	89 44 24 24          	mov    DWORD PTR [esp+0x24],eax
100796b8:	8d 44 24 40          	lea    eax,[esp+0x40]
100796bc:	f3 0f 10 67 14       	movss  xmm4,DWORD PTR [edi+0x14]
100796c1:	f3 0f 10 57 18       	movss  xmm2,DWORD PTR [edi+0x18]
100796c6:	f3 0f 10 47 1c       	movss  xmm0,DWORD PTR [edi+0x1c]
100796cb:	f3 0f 5c 23          	subss  xmm4,DWORD PTR [ebx]
100796cf:	f3 0f 5c 53 04       	subss  xmm2,DWORD PTR [ebx+0x4]
100796d4:	f3 0f 5c 43 08       	subss  xmm0,DWORD PTR [ebx+0x8]
100796d9:	50                   	push   eax
100796da:	ff 75 18             	push   DWORD PTR [ebp+0x18]
100796dd:	f3 0f 58 e4          	addss  xmm4,xmm4
100796e1:	f3 0f 11 4c 24 14    	movss  DWORD PTR [esp+0x14],xmm1
100796e7:	f3 0f 58 d2          	addss  xmm2,xmm2
100796eb:	f3 0f 58 c0          	addss  xmm0,xmm0
100796ef:	6a 00                	push   0x0
100796f1:	8d 44 24 34          	lea    eax,[esp+0x34]
100796f5:	f3 0f 58 23          	addss  xmm4,DWORD PTR [ebx]
100796f9:	f3 0f 58 53 04       	addss  xmm2,DWORD PTR [ebx+0x4]
100796fe:	f3 0f 58 43 08       	addss  xmm0,DWORD PTR [ebx+0x8]
10079703:	50                   	push   eax
10079704:	53                   	push   ebx
10079705:	f3 0f 11 64 24 3c    	movss  DWORD PTR [esp+0x3c],xmm4
1007970b:	f3 0f 11 54 24 40    	movss  DWORD PTR [esp+0x40],xmm2
10079711:	f3 0f 11 44 24 44    	movss  DWORD PTR [esp+0x44],xmm0
10079717:	e8 e4 10 0a 00       	call   0x1011a800
1007971c:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
10079723:	10 
10079724:	83 c4 14             	add    esp,0x14
10079727:	0f 2f 44 24 50       	comiss xmm0,DWORD PTR [esp+0x50]
1007972c:	76 2c                	jbe    0x1007975a
1007972e:	0f 10 44 24 40       	movups xmm0,XMMWORD PTR [esp+0x40]
10079733:	0f 11 07             	movups XMMWORD PTR [edi],xmm0
10079736:	0f 10 44 24 50       	movups xmm0,XMMWORD PTR [esp+0x50]
1007973b:	0f 11 47 10          	movups XMMWORD PTR [edi+0x10],xmm0
1007973f:	0f 10 44 24 60       	movups xmm0,XMMWORD PTR [esp+0x60]
10079744:	0f 11 47 20          	movups XMMWORD PTR [edi+0x20],xmm0
10079748:	f3 0f 7e 44 24 70    	movq   xmm0,QWORD PTR [esp+0x70]
1007974e:	66 0f d6 47 30       	movq   QWORD PTR [edi+0x30],xmm0
10079753:	5f                   	pop    edi
10079754:	5e                   	pop    esi
10079755:	5b                   	pop    ebx
10079756:	8b e5                	mov    esp,ebp
10079758:	5d                   	pop    ebp
10079759:	c3                   	ret
1007975a:	33 c9                	xor    ecx,ecx
1007975c:	89 4c 24 18          	mov    DWORD PTR [esp+0x18],ecx
10079760:	8b 4c 8c 20          	mov    ecx,DWORD PTR [esp+ecx*4+0x20]
10079764:	33 c0                	xor    eax,eax
10079766:	89 44 24 10          	mov    DWORD PTR [esp+0x10],eax
1007976a:	89 4c 24 14          	mov    DWORD PTR [esp+0x14],ecx
1007976e:	66 90                	xchg   ax,ax
10079770:	8b 44 84 20          	mov    eax,DWORD PTR [esp+eax*4+0x20]
10079774:	33 f6                	xor    esi,esi
10079776:	89 44 24 1c          	mov    DWORD PTR [esp+0x1c],eax
1007977a:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
10079780:	f3 0f 10 01          	movss  xmm0,DWORD PTR [ecx]
10079784:	f3 0f 58 44 24 28    	addss  xmm0,DWORD PTR [esp+0x28]
1007978a:	f3 0f 11 44 24 34    	movss  DWORD PTR [esp+0x34],xmm0
10079790:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [eax+0x4]
10079795:	f3 0f 58 44 24 2c    	addss  xmm0,DWORD PTR [esp+0x2c]
1007979b:	8b 44 b4 20          	mov    eax,DWORD PTR [esp+esi*4+0x20]
1007979f:	f3 0f 11 44 24 38    	movss  DWORD PTR [esp+0x38],xmm0
100797a5:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
100797aa:	8d 44 24 40          	lea    eax,[esp+0x40]
100797ae:	f3 0f 58 44 24 30    	addss  xmm0,DWORD PTR [esp+0x30]
100797b4:	50                   	push   eax
100797b5:	ff 75 18             	push   DWORD PTR [ebp+0x18]
100797b8:	8d 44 24 3c          	lea    eax,[esp+0x3c]
100797bc:	6a 00                	push   0x0
100797be:	50                   	push   eax
100797bf:	53                   	push   ebx
100797c0:	f3 0f 11 44 24 50    	movss  DWORD PTR [esp+0x50],xmm0
100797c6:	e8 35 10 0a 00       	call   0x1011a800
100797cb:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100797d2:	10 
100797d3:	83 c4 14             	add    esp,0x14
100797d6:	0f 2f 44 24 50       	comiss xmm0,DWORD PTR [esp+0x50]
100797db:	0f 86 88 00 00 00    	jbe    0x10079869
100797e1:	f3 0f 10 4c 24 54    	movss  xmm1,DWORD PTR [esp+0x54]
100797e7:	f3 0f 10 54 24 58    	movss  xmm2,DWORD PTR [esp+0x58]
100797ed:	f3 0f 5c 53 04       	subss  xmm2,DWORD PTR [ebx+0x4]
100797f2:	f3 0f 5c 0b          	subss  xmm1,DWORD PTR [ebx]
100797f6:	f3 0f 10 44 24 5c    	movss  xmm0,DWORD PTR [esp+0x5c]
100797fc:	f3 0f 5c 43 08       	subss  xmm0,DWORD PTR [ebx+0x8]
10079801:	f3 0f 59 d2          	mulss  xmm2,xmm2
10079805:	f3 0f 59 c9          	mulss  xmm1,xmm1
10079809:	f3 0f 59 c0          	mulss  xmm0,xmm0
1007980d:	f3 0f 58 d1          	addss  xmm2,xmm1
10079811:	0f 57 c9             	xorps  xmm1,xmm1
10079814:	f3 0f 58 d0          	addss  xmm2,xmm0
10079818:	0f 5a c2             	cvtps2pd xmm0,xmm2
1007981b:	66 0f 2e c8          	ucomisd xmm1,xmm0
1007981f:	77 06                	ja     0x10079827
10079821:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10079825:	eb 05                	jmp    0x1007982c
10079827:	e8 64 26 0f 00       	call   0x1016be90
1007982c:	0f 57 c9             	xorps  xmm1,xmm1
1007982f:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
10079833:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
10079839:	0f 2f c1             	comiss xmm0,xmm1
1007983c:	76 2b                	jbe    0x10079869
1007983e:	0f 10 44 24 40       	movups xmm0,XMMWORD PTR [esp+0x40]
10079843:	f3 0f 11 4c 24 0c    	movss  DWORD PTR [esp+0xc],xmm1
10079849:	0f 11 07             	movups XMMWORD PTR [edi],xmm0
1007984c:	0f 10 44 24 50       	movups xmm0,XMMWORD PTR [esp+0x50]
10079851:	0f 11 47 10          	movups XMMWORD PTR [edi+0x10],xmm0
10079855:	0f 10 44 24 60       	movups xmm0,XMMWORD PTR [esp+0x60]
1007985a:	0f 11 47 20          	movups XMMWORD PTR [edi+0x20],xmm0
1007985e:	f3 0f 7e 44 24 70    	movq   xmm0,QWORD PTR [esp+0x70]
10079864:	66 0f d6 47 30       	movq   QWORD PTR [edi+0x30],xmm0
10079869:	8b 44 24 1c          	mov    eax,DWORD PTR [esp+0x1c]
1007986d:	46                   	inc    esi
1007986e:	8b 4c 24 14          	mov    ecx,DWORD PTR [esp+0x14]
10079872:	83 fe 02             	cmp    esi,0x2
10079875:	0f 8c 05 ff ff ff    	jl     0x10079780
1007987b:	8b 44 24 10          	mov    eax,DWORD PTR [esp+0x10]
1007987f:	40                   	inc    eax
10079880:	89 44 24 10          	mov    DWORD PTR [esp+0x10],eax
10079884:	83 f8 02             	cmp    eax,0x2
10079887:	0f 8c e3 fe ff ff    	jl     0x10079770
1007988d:	8b 4c 24 18          	mov    ecx,DWORD PTR [esp+0x18]
10079891:	41                   	inc    ecx
10079892:	89 4c 24 18          	mov    DWORD PTR [esp+0x18],ecx
10079896:	83 f9 02             	cmp    ecx,0x2
10079899:	0f 8c c1 fe ff ff    	jl     0x10079760
1007989f:	5f                   	pop    edi
100798a0:	5e                   	pop    esi
100798a1:	5b                   	pop    ebx
100798a2:	8b e5                	mov    esp,ebp
100798a4:	5d                   	pop    ebp
100798a5:	c3                   	ret
