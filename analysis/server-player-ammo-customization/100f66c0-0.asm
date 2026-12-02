
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f66c0 <.text+0xf56c0>:
100f66c0:	55                   	push   ebp
100f66c1:	8b ec                	mov    ebp,esp
100f66c3:	83 ec 44             	sub    esp,0x44
100f66c6:	53                   	push   ebx
100f66c7:	56                   	push   esi
100f66c8:	8b f1                	mov    esi,ecx
100f66ca:	57                   	push   edi
100f66cb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100f66ce:	8b b8 9c 01 00 00    	mov    edi,DWORD PTR [eax+0x19c]
100f66d4:	85 ff                	test   edi,edi
100f66d6:	74 10                	je     0x100f66e8
100f66d8:	8b 4f 7c             	mov    ecx,DWORD PTR [edi+0x7c]
100f66db:	85 c9                	test   ecx,ecx
100f66dd:	74 09                	je     0x100f66e8
100f66df:	e8 7c 98 fe ff       	call   0x100dff60
100f66e4:	8b d8                	mov    ebx,eax
100f66e6:	eb 03                	jmp    0x100f66eb
100f66e8:	83 cb ff             	or     ebx,0xffffffff
100f66eb:	57                   	push   edi
100f66ec:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100f66f2:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100f66f5:	8b f8                	mov    edi,eax
100f66f7:	83 c1 50             	add    ecx,0x50
100f66fa:	51                   	push   ecx
100f66fb:	e8 20 2c 02 00       	call   0x10119320
100f6700:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
100f6706:	f3 0f 10 0d c4 fe 1a 	movss  xmm1,DWORD PTR ds:0x101afec4
100f670d:	10 
100f670e:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100f6711:	8d 42 08             	lea    eax,[edx+0x8]
100f6714:	f3 0f 10 59 2c       	movss  xmm3,DWORD PTR [ecx+0x2c]
100f6719:	f3 0f 10 51 30       	movss  xmm2,DWORD PTR [ecx+0x30]
100f671e:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
100f6723:	8d 4d bc             	lea    ecx,[ebp-0x44]
100f6726:	f3 0f 59 d9          	mulss  xmm3,xmm1
100f672a:	51                   	push   ecx
100f672b:	f3 0f 59 d1          	mulss  xmm2,xmm1
100f672f:	8d 4d f4             	lea    ecx,[ebp-0xc]
100f6732:	f3 0f 58 58 04       	addss  xmm3,DWORD PTR [eax+0x4]
100f6737:	f3 0f 59 c1          	mulss  xmm0,xmm1
100f673b:	f3 0f 58 50 08       	addss  xmm2,DWORD PTR [eax+0x8]
100f6740:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
100f6744:	f3 0f 11 5d f8       	movss  DWORD PTR [ebp-0x8],xmm3
100f6749:	f3 0f 11 55 fc       	movss  DWORD PTR [ebp-0x4],xmm2
100f674e:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
100f6753:	ff b2 9c 01 00 00    	push   DWORD PTR [edx+0x19c]
100f6759:	6a 01                	push   0x1
100f675b:	51                   	push   ecx
100f675c:	50                   	push   eax
100f675d:	e8 9e 40 02 00       	call   0x1011a800
100f6762:	83 c4 1c             	add    esp,0x1c
100f6765:	83 fb ff             	cmp    ebx,0xffffffff
100f6768:	75 16                	jne    0x100f6780
100f676a:	8d 45 bc             	lea    eax,[ebp-0x44]
100f676d:	6a 0a                	push   0xa
100f676f:	50                   	push   eax
100f6770:	e8 3b 19 02 00       	call   0x101180b0
100f6775:	56                   	push   esi
100f6776:	e8 85 31 02 00       	call   0x10119900
100f677b:	83 c4 0c             	add    esp,0xc
100f677e:	eb 51                	jmp    0x100f67d1
100f6780:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100f6783:	6a 01                	push   0x1
100f6785:	f3 0f 2c 80 34 01 00 	cvttss2si eax,DWORD PTR [eax+0x134]
100f678c:	00 
100f678d:	50                   	push   eax
100f678e:	8d 45 bc             	lea    eax,[ebp-0x44]
100f6791:	57                   	push   edi
100f6792:	50                   	push   eax
100f6793:	e8 28 2f 02 00       	call   0x101196c0
100f6798:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100f679b:	8d 43 ff             	lea    eax,[ebx-0x1]
100f679e:	66 0f 6e c8          	movd   xmm1,eax
100f67a2:	83 c4 10             	add    esp,0x10
100f67a5:	0f 5b c9             	cvtdq2ps xmm1,xmm1
100f67a8:	f3 0f 10 91 34 01 00 	movss  xmm2,DWORD PTR [ecx+0x134]
100f67af:	00 
100f67b0:	0f 2f d1             	comiss xmm2,xmm1
100f67b3:	0f 28 c2             	movaps xmm0,xmm2
100f67b6:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100f67bd:	10 
100f67be:	f3 0f 11 81 34 01 00 	movss  DWORD PTR [ecx+0x134],xmm0
100f67c5:	00 
100f67c6:	72 09                	jb     0x100f67d1
100f67c8:	56                   	push   esi
100f67c9:	e8 32 31 02 00       	call   0x10119900
100f67ce:	83 c4 04             	add    esp,0x4
100f67d1:	8b 06                	mov    eax,DWORD PTR [esi]
100f67d3:	51                   	push   ecx
100f67d4:	8b ce                	mov    ecx,esi
100f67d6:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100f67dd:	ff 50 08             	call   DWORD PTR [eax+0x8]
100f67e0:	5f                   	pop    edi
100f67e1:	5e                   	pop    esi
100f67e2:	5b                   	pop    ebx
100f67e3:	8b e5                	mov    esp,ebp
100f67e5:	5d                   	pop    ebp
100f67e6:	c3                   	ret
