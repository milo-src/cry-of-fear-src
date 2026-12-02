
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10111760 <.text+0x110760>:
10111760:	55                   	push   ebp
10111761:	8b ec                	mov    ebp,esp
10111763:	83 e4 f8             	and    esp,0xfffffff8
10111766:	83 ec 40             	sub    esp,0x40
10111769:	56                   	push   esi
1011176a:	57                   	push   edi
1011176b:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011176e:	8b f1                	mov    esi,ecx
10111770:	89 74 24 20          	mov    DWORD PTR [esp+0x20],esi
10111774:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10111777:	89 44 24 1c          	mov    DWORD PTR [esp+0x1c],eax
1011177b:	f6 80 a8 01 00 00 28 	test   BYTE PTR [eax+0x1a8],0x28
10111782:	0f 84 6a 04 00 00    	je     0x10111bf2
10111788:	57                   	push   edi
10111789:	ff b6 7c 01 00 00    	push   DWORD PTR [esi+0x17c]
1011178f:	e8 cc 78 00 00       	call   0x10119060
10111794:	83 c4 08             	add    esp,0x8
10111797:	85 c0                	test   eax,eax
10111799:	0f 84 53 04 00 00    	je     0x10111bf2
1011179f:	ff 74 24 1c          	push   DWORD PTR [esp+0x1c]
101117a3:	8b ce                	mov    ecx,esi
101117a5:	e8 96 84 ff ff       	call   0x10109c40
101117aa:	85 c0                	test   eax,eax
101117ac:	0f 84 40 04 00 00    	je     0x10111bf2
101117b2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
101117b5:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
101117bb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101117c0:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
101117c6:	51                   	push   ecx
101117c7:	6a 00                	push   0x0
101117c9:	e8 c2 6d 00 00       	call   0x10118590
101117ce:	83 c4 08             	add    esp,0x8
101117d1:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
101117d5:	85 c0                	test   eax,eax
101117d7:	0f 84 15 04 00 00    	je     0x10111bf2
101117dd:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
101117e0:	8b 91 d8 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d8]
101117e6:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
101117ec:	03 91 98 00 00 00    	add    edx,DWORD PTR [ecx+0x98]
101117f2:	52                   	push   edx
101117f3:	6a 00                	push   0x0
101117f5:	e8 96 6d 00 00       	call   0x10118590
101117fa:	83 c4 08             	add    esp,0x8
101117fd:	89 44 24 0c          	mov    DWORD PTR [esp+0xc],eax
10111801:	85 c0                	test   eax,eax
10111803:	0f 84 c5 02 00 00    	je     0x10111ace
10111809:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
1011180c:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
10111810:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10111813:	89 44 24 10          	mov    DWORD PTR [esp+0x10],eax
10111817:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
1011181c:	f3 0f 5c 41 08       	subss  xmm0,DWORD PTR [ecx+0x8]
10111821:	f3 0f 11 44 24 18    	movss  DWORD PTR [esp+0x18],xmm0
10111827:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1011182c:	f3 0f 5c 41 0c       	subss  xmm0,DWORD PTR [ecx+0xc]
10111831:	f3 0f 11 44 24 14    	movss  DWORD PTR [esp+0x14],xmm0
10111837:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1011183c:	83 c0 50             	add    eax,0x50
1011183f:	f3 0f 5c 41 10       	subss  xmm0,DWORD PTR [ecx+0x10]
10111844:	50                   	push   eax
10111845:	83 c1 50             	add    ecx,0x50
10111848:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
1011184e:	e8 0d 73 ff ff       	call   0x10108b60
10111853:	85 c0                	test   eax,eax
10111855:	0f 84 22 02 00 00    	je     0x10111a7d
1011185b:	8b 44 24 10          	mov    eax,DWORD PTR [esp+0x10]
1011185f:	8b 4c 24 0c          	mov    ecx,DWORD PTR [esp+0xc]
10111863:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
10111868:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1011186b:	8b cf                	mov    ecx,edi
1011186d:	f3 0f 5c 40 54       	subss  xmm0,DWORD PTR [eax+0x54]
10111872:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10111875:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
1011187b:	f3 0f 58 40 54       	addss  xmm0,DWORD PTR [eax+0x54]
10111880:	f3 0f 11 40 54       	movss  DWORD PTR [eax+0x54],xmm0
10111885:	8b 07                	mov    eax,DWORD PTR [edi]
10111887:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1011188d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10111890:	83 c0 20             	add    eax,0x20
10111893:	50                   	push   eax
10111894:	8d 44 24 40          	lea    eax,[esp+0x40]
10111898:	50                   	push   eax
10111899:	e8 32 90 00 00       	call   0x1011a8d0
1011189e:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
101118a2:	66 0f d6 44 24 2c    	movq   QWORD PTR [esp+0x2c],xmm0
101118a8:	f3 0f 10 44 24 30    	movss  xmm0,DWORD PTR [esp+0x30]
101118ae:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
101118b1:	f3 0f 58 44 24 18    	addss  xmm0,DWORD PTR [esp+0x18]
101118b7:	89 44 24 34          	mov    DWORD PTR [esp+0x34],eax
101118bb:	8d 44 24 2c          	lea    eax,[esp+0x2c]
101118bf:	50                   	push   eax
101118c0:	f3 0f 11 44 24 34    	movss  DWORD PTR [esp+0x34],xmm0
101118c6:	e8 55 7a 00 00       	call   0x10119320
101118cb:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
101118ce:	f3 0f 10 4e 24       	movss  xmm1,DWORD PTR [esi+0x24]
101118d3:	f3 0f 10 56 20       	movss  xmm2,DWORD PTR [esi+0x20]
101118d8:	f3 0f 10 46 28       	movss  xmm0,DWORD PTR [esi+0x28]
101118dd:	f3 0f 59 d2          	mulss  xmm2,xmm2
101118e1:	f3 0f 59 c9          	mulss  xmm1,xmm1
101118e5:	f3 0f 59 c0          	mulss  xmm0,xmm0
101118e9:	f3 0f 58 d1          	addss  xmm2,xmm1
101118ed:	0f 57 c9             	xorps  xmm1,xmm1
101118f0:	f3 0f 58 d0          	addss  xmm2,xmm0
101118f4:	0f 5a c2             	cvtps2pd xmm0,xmm2
101118f7:	66 0f 2e c8          	ucomisd xmm1,xmm0
101118fb:	77 06                	ja     0x10111903
101118fd:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10111901:	eb 05                	jmp    0x10111908
10111903:	e8 88 a5 05 00       	call   0x1016be90
10111908:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011190d:	0f 57 d2             	xorps  xmm2,xmm2
10111910:	f2 0f 5a d0          	cvtsd2ss xmm2,xmm0
10111914:	f3 0f 10 58 28       	movss  xmm3,DWORD PTR [eax+0x28]
10111919:	f3 0f 10 48 2c       	movss  xmm1,DWORD PTR [eax+0x2c]
1011191e:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [eax+0x30]
10111923:	f3 0f 59 c2          	mulss  xmm0,xmm2
10111927:	f3 0f 59 ca          	mulss  xmm1,xmm2
1011192b:	f3 0f 59 da          	mulss  xmm3,xmm2
1011192f:	f3 0f 11 44 24 50    	movss  DWORD PTR [esp+0x50],xmm0
10111935:	8b 44 24 50          	mov    eax,DWORD PTR [esp+0x50]
10111939:	0f 14 d9             	unpcklps xmm3,xmm1
1011193c:	66 0f d6 5e 20       	movq   QWORD PTR [esi+0x20],xmm3
10111941:	89 46 28             	mov    DWORD PTR [esi+0x28],eax
10111944:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10111947:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
1011194c:	0f 57 05 e0 13 1a 10 	xorps  xmm0,XMMWORD PTR ds:0x101a13e0
10111953:	f3 0f 11 40 28       	movss  DWORD PTR [eax+0x28],xmm0
10111958:	8b 44 24 18          	mov    eax,DWORD PTR [esp+0x18]
1011195c:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
1011195f:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10111962:	83 c1 08             	add    ecx,0x8
10111965:	f3 0f 10 50 0c       	movss  xmm2,DWORD PTR [eax+0xc]
1011196a:	f3 0f 10 48 10       	movss  xmm1,DWORD PTR [eax+0x10]
1011196f:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10111974:	8d 44 24 3c          	lea    eax,[esp+0x3c]
10111978:	f3 0f 5c 51 04       	subss  xmm2,DWORD PTR [ecx+0x4]
1011197d:	f3 0f 5c 49 08       	subss  xmm1,DWORD PTR [ecx+0x8]
10111982:	f3 0f 5c 01          	subss  xmm0,DWORD PTR [ecx]
10111986:	50                   	push   eax
10111987:	8d 44 24 4c          	lea    eax,[esp+0x4c]
1011198b:	50                   	push   eax
1011198c:	f3 0f 11 54 24 48    	movss  DWORD PTR [esp+0x48],xmm2
10111992:	f3 0f 11 44 24 44    	movss  DWORD PTR [esp+0x44],xmm0
10111998:	f3 0f 11 4c 24 4c    	movss  DWORD PTR [esp+0x4c],xmm1
1011199e:	e8 2d 8f 00 00       	call   0x1011a8d0
101119a3:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
101119a7:	66 0f d6 44 24 38    	movq   QWORD PTR [esp+0x38],xmm0
101119ad:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
101119b0:	89 44 24 40          	mov    DWORD PTR [esp+0x40],eax
101119b4:	8d 44 24 38          	lea    eax,[esp+0x38]
101119b8:	50                   	push   eax
101119b9:	e8 62 79 00 00       	call   0x10119320
101119be:	f3 0f 10 44 24 40    	movss  xmm0,DWORD PTR [esp+0x40]
101119c4:	8d 44 24 3c          	lea    eax,[esp+0x3c]
101119c8:	f3 0f 58 44 24 28    	addss  xmm0,DWORD PTR [esp+0x28]
101119ce:	50                   	push   eax
101119cf:	f3 0f 11 44 24 44    	movss  DWORD PTR [esp+0x44],xmm0
101119d5:	e8 46 79 00 00       	call   0x10119320
101119da:	f3 0f 10 4c 24 50    	movss  xmm1,DWORD PTR [esp+0x50]
101119e0:	83 c4 1c             	add    esp,0x1c
101119e3:	f3 0f 10 44 24 30    	movss  xmm0,DWORD PTR [esp+0x30]
101119e9:	f3 0f 59 c0          	mulss  xmm0,xmm0
101119ed:	f3 0f 59 c9          	mulss  xmm1,xmm1
101119f1:	f3 0f 58 c8          	addss  xmm1,xmm0
101119f5:	f3 0f 10 44 24 38    	movss  xmm0,DWORD PTR [esp+0x38]
101119fb:	f3 0f 59 c0          	mulss  xmm0,xmm0
101119ff:	f3 0f 58 c8          	addss  xmm1,xmm0
10111a03:	0f 5a c1             	cvtps2pd xmm0,xmm1
10111a06:	0f 57 c9             	xorps  xmm1,xmm1
10111a09:	66 0f 2e c8          	ucomisd xmm1,xmm0
10111a0d:	77 06                	ja     0x10111a15
10111a0f:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10111a13:	eb 05                	jmp    0x10111a1a
10111a15:	e8 76 a4 05 00       	call   0x1016be90
10111a1a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10111a1f:	0f 57 c9             	xorps  xmm1,xmm1
10111a22:	f3 0f 10 5c 24 14    	movss  xmm3,DWORD PTR [esp+0x14]
10111a28:	f3 0f 10 54 24 08    	movss  xmm2,DWORD PTR [esp+0x8]
10111a2e:	f3 0f 10 64 24 18    	movss  xmm4,DWORD PTR [esp+0x18]
10111a34:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
10111a38:	8b 74 24 20          	mov    esi,DWORD PTR [esp+0x20]
10111a3c:	f3 0f 10 40 2c       	movss  xmm0,DWORD PTR [eax+0x2c]
10111a41:	f3 0f 59 c1          	mulss  xmm0,xmm1
10111a45:	f3 0f 58 d8          	addss  xmm3,xmm0
10111a49:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [eax+0x30]
10111a4e:	f3 0f 59 c1          	mulss  xmm0,xmm1
10111a52:	f3 0f 5c 5c 24 34    	subss  xmm3,DWORD PTR [esp+0x34]
10111a58:	f3 0f 5c d0          	subss  xmm2,xmm0
10111a5c:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
10111a61:	f3 0f 59 c1          	mulss  xmm0,xmm1
10111a65:	f3 0f 5c 54 24 38    	subss  xmm2,DWORD PTR [esp+0x38]
10111a6b:	f3 0f 58 e0          	addss  xmm4,xmm0
10111a6f:	f3 0f 11 54 24 08    	movss  DWORD PTR [esp+0x8],xmm2
10111a75:	f3 0f 5c 64 24 30    	subss  xmm4,DWORD PTR [esp+0x30]
10111a7b:	eb 0c                	jmp    0x10111a89
10111a7d:	f3 0f 10 5c 24 14    	movss  xmm3,DWORD PTR [esp+0x14]
10111a83:	f3 0f 10 64 24 18    	movss  xmm4,DWORD PTR [esp+0x18]
10111a89:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10111a8c:	f3 0f 10 50 0c       	movss  xmm2,DWORD PTR [eax+0xc]
10111a91:	f3 0f 10 48 10       	movss  xmm1,DWORD PTR [eax+0x10]
10111a96:	f3 0f 58 d3          	addss  xmm2,xmm3
10111a9a:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10111a9f:	8d 44 24 30          	lea    eax,[esp+0x30]
10111aa3:	f3 0f 58 4c 24 08    	addss  xmm1,DWORD PTR [esp+0x8]
10111aa9:	f3 0f 58 c4          	addss  xmm0,xmm4
10111aad:	50                   	push   eax
10111aae:	57                   	push   edi
10111aaf:	f3 0f 11 54 24 3c    	movss  DWORD PTR [esp+0x3c],xmm2
10111ab5:	f3 0f 11 4c 24 40    	movss  DWORD PTR [esp+0x40],xmm1
10111abb:	f3 0f 11 44 24 38    	movss  DWORD PTR [esp+0x38],xmm0
10111ac1:	e8 1a 85 00 00       	call   0x10119fe0
10111ac6:	83 c4 08             	add    esp,0x8
10111ac9:	e9 e3 00 00 00       	jmp    0x10111bb1
10111ace:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
10111ad2:	8b cf                	mov    ecx,edi
10111ad4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10111ad7:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10111adc:	f3 0f 11 44 24 30    	movss  DWORD PTR [esp+0x30],xmm0
10111ae2:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
10111ae7:	f3 0f 11 44 24 34    	movss  DWORD PTR [esp+0x34],xmm0
10111aed:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
10111af2:	8b 07                	mov    eax,DWORD PTR [edi]
10111af4:	f3 0f 11 44 24 38    	movss  DWORD PTR [esp+0x38],xmm0
10111afa:	8b 80 d0 00 00 00    	mov    eax,DWORD PTR [eax+0xd0]
10111b00:	ff d0                	call   eax
10111b02:	f3 0f 10 44 24 38    	movss  xmm0,DWORD PTR [esp+0x38]
10111b08:	85 c0                	test   eax,eax
10111b0a:	74 0b                	je     0x10111b17
10111b0c:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10111b0f:	f3 0f 5c 80 e4 00 00 	subss  xmm0,DWORD PTR [eax+0xe4]
10111b16:	00 
10111b17:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10111b1e:	10 
10111b1f:	8d 44 24 30          	lea    eax,[esp+0x30]
10111b23:	50                   	push   eax
10111b24:	57                   	push   edi
10111b25:	f3 0f 11 44 24 40    	movss  DWORD PTR [esp+0x40],xmm0
10111b2b:	e8 b0 84 00 00       	call   0x10119fe0
10111b30:	8b 44 24 10          	mov    eax,DWORD PTR [esp+0x10]
10111b34:	83 c4 08             	add    esp,0x8
10111b37:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10111b3a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10111b3d:	f3 0f 7e 40 50       	movq   xmm0,QWORD PTR [eax+0x50]
10111b42:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
10111b47:	8b 40 58             	mov    eax,DWORD PTR [eax+0x58]
10111b4a:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
10111b4d:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10111b50:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
10111b57:	10 
10111b58:	66 0f d6 41 2c       	movq   QWORD PTR [ecx+0x2c],xmm0
10111b5d:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
10111b62:	89 41 34             	mov    DWORD PTR [ecx+0x34],eax
10111b65:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10111b68:	f3 0f 7e 41 2c       	movq   xmm0,QWORD PTR [ecx+0x2c]
10111b6d:	66 0f d6 41 20       	movq   QWORD PTR [ecx+0x20],xmm0
10111b72:	8b 41 34             	mov    eax,DWORD PTR [ecx+0x34]
10111b75:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
10111b78:	8b cf                	mov    ecx,edi
10111b7a:	8b 07                	mov    eax,DWORD PTR [edi]
10111b7c:	8b 80 d0 00 00 00    	mov    eax,DWORD PTR [eax+0xd0]
10111b82:	ff d0                	call   eax
10111b84:	85 c0                	test   eax,eax
10111b86:	74 29                	je     0x10111bb1
10111b88:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
10111b8c:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10111b8f:	83 c1 74             	add    ecx,0x74
10111b92:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10111b95:	f3 0f 7e 40 50       	movq   xmm0,QWORD PTR [eax+0x50]
10111b9a:	66 0f d6 01          	movq   QWORD PTR [ecx],xmm0
10111b9e:	8b 40 58             	mov    eax,DWORD PTR [eax+0x58]
10111ba1:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
10111ba4:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10111ba7:	c7 80 a0 00 00 00 01 	mov    DWORD PTR [eax+0xa0],0x1
10111bae:	00 00 00 
10111bb1:	8b 44 24 1c          	mov    eax,DWORD PTR [esp+0x1c]
10111bb5:	51                   	push   ecx
10111bb6:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10111bbd:	6a 03                	push   0x3
10111bbf:	81 a0 a8 01 00 00 ff 	and    DWORD PTR [eax+0x1a8],0xfffffdff
10111bc6:	fd ff ff 
10111bc9:	c7 80 a0 00 00 00 01 	mov    DWORD PTR [eax+0xa0],0x1
10111bd0:	00 00 00 
10111bd3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10111bd6:	56                   	push   esi
10111bd7:	57                   	push   edi
10111bd8:	8b 88 ec 01 00 00    	mov    ecx,DWORD PTR [eax+0x1ec]
10111bde:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10111be3:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10111be9:	51                   	push   ecx
10111bea:	e8 01 04 ff ff       	call   0x10101ff0
10111bef:	83 c4 14             	add    esp,0x14
10111bf2:	5f                   	pop    edi
10111bf3:	5e                   	pop    esi
10111bf4:	8b e5                	mov    esp,ebp
10111bf6:	5d                   	pop    ebp
10111bf7:	c2 04 00             	ret    0x4
