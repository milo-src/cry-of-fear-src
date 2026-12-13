
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10050700 <.text+0x4f700>:
10050700:	55                   	push   ebp
10050701:	8b ec                	mov    ebp,esp
10050703:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10050708:	83 ec 50             	sub    esp,0x50
1005070b:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1005070f:	56                   	push   esi
10050710:	8b f1                	mov    esi,ecx
10050712:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10050719:	00 
1005071a:	0f 2f c1             	comiss xmm0,xmm1
1005071d:	0f 87 0e 02 00 00    	ja     0x10050931
10050723:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1005072a:	00 
1005072b:	0f 2f c1             	comiss xmm0,xmm1
1005072e:	0f 87 fd 01 00 00    	ja     0x10050931
10050734:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1005073b:	0f 85 f0 01 00 00    	jne    0x10050931
10050741:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10050748:	0f 85 e3 01 00 00    	jne    0x10050931
1005074e:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10050754:	53                   	push   ebx
10050755:	51                   	push   ecx
10050756:	c7 04 24 9a 99 99 3e 	mov    DWORD PTR [esp],0x3e99999a
1005075d:	8b 01                	mov    eax,DWORD PTR [ecx]
1005075f:	ff 50 08             	call   DWORD PTR [eax+0x8]
10050762:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10050768:	6a 00                	push   0x0
1005076a:	68 84 f1 1a 10       	push   0x101af184
1005076f:	c7 40 78 90 97 0f 10 	mov    DWORD PTR [eax+0x78],0x100f9790
10050776:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1005077c:	e8 bf 9a 09 00       	call   0x100ea240
10050781:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10050787:	32 db                	xor    bl,bl
10050789:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005078c:	83 c0 74             	add    eax,0x74
1005078f:	50                   	push   eax
10050790:	e8 8b 8b 0c 00       	call   0x10119320
10050795:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1005079b:	8d 55 f4             	lea    edx,[ebp-0xc]
1005079e:	83 c4 04             	add    esp,0x4
100507a1:	8b 01                	mov    eax,DWORD PTR [ecx]
100507a3:	52                   	push   edx
100507a4:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
100507aa:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100507af:	f3 0f 10 0d 28 97 1a 	movss  xmm1,DWORD PTR ds:0x101a9728
100507b6:	10 
100507b7:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
100507bc:	f3 0f 10 58 30       	movss  xmm3,DWORD PTR [eax+0x30]
100507c1:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
100507c6:	8d 45 b0             	lea    eax,[ebp-0x50]
100507c9:	50                   	push   eax
100507ca:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100507d0:	f3 0f 59 c1          	mulss  xmm0,xmm1
100507d4:	f3 0f 59 d1          	mulss  xmm2,xmm1
100507d8:	f3 0f 58 45 f4       	addss  xmm0,DWORD PTR [ebp-0xc]
100507dd:	f3 0f 59 d9          	mulss  xmm3,xmm1
100507e1:	f3 0f 58 55 f8       	addss  xmm2,DWORD PTR [ebp-0x8]
100507e6:	f3 0f 58 5d fc       	addss  xmm3,DWORD PTR [ebp-0x4]
100507eb:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
100507f0:	f3 0f 11 55 ec       	movss  DWORD PTR [ebp-0x14],xmm2
100507f5:	f3 0f 11 5d f0       	movss  DWORD PTR [ebp-0x10],xmm3
100507fa:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100507fd:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10050803:	8d 45 e8             	lea    eax,[ebp-0x18]
10050806:	6a 00                	push   0x0
10050808:	50                   	push   eax
10050809:	8d 45 f4             	lea    eax,[ebp-0xc]
1005080c:	50                   	push   eax
1005080d:	e8 ee 9f 0c 00       	call   0x1011a800
10050812:	f3 0f 10 45 c0       	movss  xmm0,DWORD PTR [ebp-0x40]
10050817:	83 c4 14             	add    esp,0x14
1005081a:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
10050821:	10 
10050822:	0f 2f c1             	comiss xmm0,xmm1
10050825:	72 3b                	jb     0x10050862
10050827:	8d 45 b0             	lea    eax,[ebp-0x50]
1005082a:	50                   	push   eax
1005082b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10050831:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10050834:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005083a:	8d 45 e8             	lea    eax,[ebp-0x18]
1005083d:	6a 03                	push   0x3
1005083f:	6a 00                	push   0x0
10050841:	50                   	push   eax
10050842:	8d 45 f4             	lea    eax,[ebp-0xc]
10050845:	50                   	push   eax
10050846:	e8 95 9f 0c 00       	call   0x1011a7e0
1005084b:	f3 0f 10 45 c0       	movss  xmm0,DWORD PTR [ebp-0x40]
10050850:	83 c4 18             	add    esp,0x18
10050853:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
1005085a:	10 
1005085b:	0f 2f c8             	comiss xmm1,xmm0
1005085e:	76 31                	jbe    0x10050891
10050860:	b3 01                	mov    bl,0x1
10050862:	0f 2f c8             	comiss xmm1,xmm0
10050865:	76 2a                	jbe    0x10050891
10050867:	8b 45 e0             	mov    eax,DWORD PTR [ebp-0x20]
1005086a:	85 c0                	test   eax,eax
1005086c:	75 0e                	jne    0x1005087c
1005086e:	50                   	push   eax
1005086f:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
10050875:	83 c4 04             	add    esp,0x4
10050878:	85 c0                	test   eax,eax
1005087a:	74 15                	je     0x10050891
1005087c:	83 78 7c 00          	cmp    DWORD PTR [eax+0x7c],0x0
10050880:	74 0f                	je     0x10050891
10050882:	8b 06                	mov    eax,DWORD PTR [esi]
10050884:	6a 00                	push   0x0
10050886:	6a 01                	push   0x1
10050888:	05 98 01 00 00       	add    eax,0x198
1005088d:	6a 03                	push   0x3
1005088f:	eb 19                	jmp    0x100508aa
10050891:	8b 06                	mov    eax,DWORD PTR [esi]
10050893:	05 98 01 00 00       	add    eax,0x198
10050898:	84 db                	test   bl,bl
1005089a:	74 08                	je     0x100508a4
1005089c:	6a 00                	push   0x0
1005089e:	6a 01                	push   0x1
100508a0:	6a 03                	push   0x3
100508a2:	eb 06                	jmp    0x100508aa
100508a4:	6a 00                	push   0x0
100508a6:	6a 01                	push   0x1
100508a8:	6a 07                	push   0x7
100508aa:	8b ce                	mov    ecx,esi
100508ac:	ff 10                	call   DWORD PTR [eax]
100508ae:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100508b3:	83 ec 0c             	sub    esp,0xc
100508b6:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100508bc:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100508c0:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100508c7:	10 
100508c8:	c7 44 24 08 00 00 00 	mov    DWORD PTR [esp+0x8],0x41000000
100508cf:	41 
100508d0:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
100508d7:	3f 
100508d8:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100508df:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
100508e6:	00 
100508e7:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
100508ee:	00 
100508ef:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
100508f6:	00 
100508f7:	e8 b4 88 0a 00       	call   0x100f91b0
100508fc:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10050902:	6a 64                	push   0x64
10050904:	6a 00                	push   0x0
10050906:	83 ec 08             	sub    esp,0x8
10050909:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005090c:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10050913:	3f 
10050914:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1005091b:	68 30 8b 1a 10       	push   0x101a8b30
10050920:	6a 00                	push   0x0
10050922:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10050928:	e8 c3 c0 0a 00       	call   0x100fc9f0
1005092d:	83 c4 1c             	add    esp,0x1c
10050930:	5b                   	pop    ebx
10050931:	5e                   	pop    esi
10050932:	8b e5                	mov    esp,ebp
10050934:	5d                   	pop    ebp
10050935:	c3                   	ret
