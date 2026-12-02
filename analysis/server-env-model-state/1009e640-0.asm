
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009e640 <.text+0x9d640>:
1009e640:	55                   	push   ebp
1009e641:	8b ec                	mov    ebp,esp
1009e643:	83 ec 18             	sub    esp,0x18
1009e646:	56                   	push   esi
1009e647:	57                   	push   edi
1009e648:	8b f9                	mov    edi,ecx
1009e64a:	8b 07                	mov    eax,DWORD PTR [edi]
1009e64c:	ff 50 30             	call   DWORD PTR [eax+0x30]
1009e64f:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
1009e652:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009e657:	8b 96 b8 00 00 00    	mov    edx,DWORD PTR [esi+0xb8]
1009e65d:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
1009e663:	52                   	push   edx
1009e664:	ff b6 0c 02 00 00    	push   DWORD PTR [esi+0x20c]
1009e66a:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1009e670:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009e673:	83 c0 08             	add    eax,0x8
1009e676:	50                   	push   eax
1009e677:	57                   	push   edi
1009e678:	e8 63 b9 07 00       	call   0x10119fe0
1009e67d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009e680:	83 c4 10             	add    esp,0x10
1009e683:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
1009e689:	85 c9                	test   ecx,ecx
1009e68b:	74 2c                	je     0x1009e6b9
1009e68d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009e692:	68 78 11 1c 10       	push   0x101c1178
1009e697:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009e69d:	03 c1                	add    eax,ecx
1009e69f:	50                   	push   eax
1009e6a0:	e8 4b 0f 0a 00       	call   0x1013f5f0
1009e6a5:	83 c4 08             	add    esp,0x8
1009e6a8:	85 c0                	test   eax,eax
1009e6aa:	74 0d                	je     0x1009e6b9
1009e6ac:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009e6af:	c7 80 60 01 00 00 5e 	mov    DWORD PTR [eax+0x160],0x5e
1009e6b6:	00 00 00 
1009e6b9:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009e6bc:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
1009e6c3:	74 4a                	je     0x1009e70f
1009e6c5:	c7 80 0c 01 00 00 03 	mov    DWORD PTR [eax+0x10c],0x3
1009e6cc:	00 00 00 
1009e6cf:	8d 45 f4             	lea    eax,[ebp-0xc]
1009e6d2:	50                   	push   eax
1009e6d3:	8d 45 e8             	lea    eax,[ebp-0x18]
1009e6d6:	c7 45 f4 00 00 20 41 	mov    DWORD PTR [ebp-0xc],0x41200000
1009e6dd:	50                   	push   eax
1009e6de:	ff 77 04             	push   DWORD PTR [edi+0x4]
1009e6e1:	c7 45 f8 00 00 20 41 	mov    DWORD PTR [ebp-0x8],0x41200000
1009e6e8:	c7 45 fc 00 00 20 41 	mov    DWORD PTR [ebp-0x4],0x41200000
1009e6ef:	c7 45 e8 00 00 20 c1 	mov    DWORD PTR [ebp-0x18],0xc1200000
1009e6f6:	c7 45 ec 00 00 20 c1 	mov    DWORD PTR [ebp-0x14],0xc1200000
1009e6fd:	c7 45 f0 00 00 20 c1 	mov    DWORD PTR [ebp-0x10],0xc1200000
1009e704:	e8 27 b9 07 00       	call   0x1011a030
1009e709:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009e70c:	83 c4 0c             	add    esp,0xc
1009e70f:	f6 80 a4 01 00 00 02 	test   BYTE PTR [eax+0x1a4],0x2
1009e716:	74 27                	je     0x1009e73f
1009e718:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1009e71d:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1009e724:	10 
1009e725:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
1009e72a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009e72d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1009e733:	ff 15 b0 2f 22 10    	call   DWORD PTR ds:0x10222fb0
1009e739:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009e73c:	83 c4 04             	add    esp,0x4
1009e73f:	83 b8 60 01 00 00 00 	cmp    DWORD PTR [eax+0x160],0x0
1009e746:	75 36                	jne    0x1009e77e
1009e748:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
1009e74e:	85 c9                	test   ecx,ecx
1009e750:	74 2c                	je     0x1009e77e
1009e752:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009e757:	68 84 11 1c 10       	push   0x101c1184
1009e75c:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009e762:	03 c1                	add    eax,ecx
1009e764:	50                   	push   eax
1009e765:	e8 86 0e 0a 00       	call   0x1013f5f0
1009e76a:	83 c4 08             	add    esp,0x8
1009e76d:	85 c0                	test   eax,eax
1009e76f:	75 0d                	jne    0x1009e77e
1009e771:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009e774:	c7 80 60 01 00 00 5c 	mov    DWORD PTR [eax+0x160],0x5c
1009e77b:	00 00 00 
1009e77e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009e781:	51                   	push   ecx
1009e782:	8b cf                	mov    ecx,edi
1009e784:	f3 0f 10 80 58 02 00 	movss  xmm0,DWORD PTR [eax+0x258]
1009e78b:	00 
1009e78c:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1009e791:	6a 00                	push   0x0
1009e793:	e8 d8 03 f7 ff       	call   0x1000eb70
1009e798:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009e79b:	dd d8                	fstp   st(0)
1009e79d:	51                   	push   ecx
1009e79e:	8b cf                	mov    ecx,edi
1009e7a0:	f3 0f 10 80 5c 02 00 	movss  xmm0,DWORD PTR [eax+0x25c]
1009e7a7:	00 
1009e7a8:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1009e7ad:	6a 01                	push   0x1
1009e7af:	e8 bc 03 f7 ff       	call   0x1000eb70
1009e7b4:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009e7b7:	dd d8                	fstp   st(0)
1009e7b9:	51                   	push   ecx
1009e7ba:	8b cf                	mov    ecx,edi
1009e7bc:	f3 0f 10 80 60 02 00 	movss  xmm0,DWORD PTR [eax+0x260]
1009e7c3:	00 
1009e7c4:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1009e7c9:	6a 02                	push   0x2
1009e7cb:	e8 a0 03 f7 ff       	call   0x1000eb70
1009e7d0:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009e7d3:	dd d8                	fstp   st(0)
1009e7d5:	51                   	push   ecx
1009e7d6:	8b cf                	mov    ecx,edi
1009e7d8:	f3 0f 10 80 64 02 00 	movss  xmm0,DWORD PTR [eax+0x264]
1009e7df:	00 
1009e7e0:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1009e7e5:	6a 03                	push   0x3
1009e7e7:	e8 84 03 f7 ff       	call   0x1000eb70
1009e7ec:	8b cf                	mov    ecx,edi
1009e7ee:	dd d8                	fstp   st(0)
1009e7f0:	e8 db d6 ff ff       	call   0x1009bed0
1009e7f5:	8b 07                	mov    eax,DWORD PTR [edi]
1009e7f7:	51                   	push   ecx
1009e7f8:	8b cf                	mov    ecx,edi
1009e7fa:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
1009e801:	ff 50 08             	call   DWORD PTR [eax+0x8]
1009e804:	6a 08                	push   0x8
1009e806:	6a 00                	push   0x0
1009e808:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1009e80e:	6a 08                	push   0x8
1009e810:	6a 00                	push   0x0
1009e812:	89 87 08 01 00 00    	mov    DWORD PTR [edi+0x108],eax
1009e818:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1009e81e:	83 c4 10             	add    esp,0x10
1009e821:	89 87 0c 01 00 00    	mov    DWORD PTR [edi+0x10c],eax
1009e827:	83 bf 04 01 00 00 00 	cmp    DWORD PTR [edi+0x104],0x0
1009e82e:	74 1e                	je     0x1009e84e
1009e830:	ff b7 08 01 00 00    	push   DWORD PTR [edi+0x108]
1009e836:	8b cf                	mov    ecx,edi
1009e838:	6a 01                	push   0x1
1009e83a:	e8 01 03 f7 ff       	call   0x1000eb40
1009e83f:	ff b7 0c 01 00 00    	push   DWORD PTR [edi+0x10c]
1009e845:	8b cf                	mov    ecx,edi
1009e847:	6a 02                	push   0x2
1009e849:	e8 f2 02 f7 ff       	call   0x1000eb40
1009e84e:	5f                   	pop    edi
1009e84f:	5e                   	pop    esi
1009e850:	8b e5                	mov    esp,ebp
1009e852:	5d                   	pop    ebp
1009e853:	c3                   	ret
