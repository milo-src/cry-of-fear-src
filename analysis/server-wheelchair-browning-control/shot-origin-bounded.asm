
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10026640 <.text+0x25640>:
10026640:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10026646:	8d 55 bc             	lea    edx,[ebp-0x44]
10026649:	83 c4 04             	add    esp,0x4
1002664c:	8b 01                	mov    eax,DWORD PTR [ecx]
1002664e:	52                   	push   edx
1002664f:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
10026655:	51                   	push   ecx
10026656:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1002665c:	8d 45 c8             	lea    eax,[ebp-0x38]
1002665f:	c7 04 24 d4 d0 31 3e 	mov    DWORD PTR [esp],0x3e31d0d4
10026666:	50                   	push   eax
10026667:	e8 34 98 0b 00       	call   0x100dfea0
1002666c:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10026672:	81 c1 90 03 00 00    	add    ecx,0x390
10026678:	e8 03 11 ff ff       	call   0x10017780
1002667d:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10026683:	8b 91 88 22 00 00    	mov    edx,DWORD PTR [ecx+0x2288]
10026689:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
1002668c:	52                   	push   edx
1002668d:	51                   	push   ecx
1002668e:	6a 0a                	push   0xa
10026690:	6a 02                	push   0x2
10026692:	6a 03                	push   0x3
10026694:	83 ec 10             	sub    esp,0x10
10026697:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x46000000
1002669e:	46 
1002669f:	85 c0                	test   eax,eax
100266a1:	74 7c                	je     0x1002671f
100266a3:	f3 0f 10 9e 8c 01 00 	movss  xmm3,DWORD PTR [esi+0x18c]
100266aa:	00 
100266ab:	8b c4                	mov    eax,esp
100266ad:	f3 0f 10 96 90 01 00 	movss  xmm2,DWORD PTR [esi+0x190]
100266b4:	00 
100266b5:	83 ec 0c             	sub    esp,0xc
100266b8:	f3 0f 10 8e 94 01 00 	movss  xmm1,DWORD PTR [esi+0x194]
100266bf:	00 
100266c0:	8b cc                	mov    ecx,esp
100266c2:	f3 0f 10 05 64 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab664
100266c9:	10 
100266ca:	83 ec 0c             	sub    esp,0xc
100266cd:	f3 0f 58 d8          	addss  xmm3,xmm0
100266d1:	f3 0f 58 d0          	addss  xmm2,xmm0
100266d5:	f3 0f 58 c8          	addss  xmm1,xmm0
100266d9:	f3 0f 11 18          	movss  DWORD PTR [eax],xmm3
100266dd:	f3 0f 11 50 04       	movss  DWORD PTR [eax+0x4],xmm2
100266e2:	f3 0f 11 48 08       	movss  DWORD PTR [eax+0x8],xmm1
100266e7:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100266ed:	8b 50 04             	mov    edx,DWORD PTR [eax+0x4]
100266f0:	8b 42 74             	mov    eax,DWORD PTR [edx+0x74]
100266f3:	89 01                	mov    DWORD PTR [ecx],eax
100266f5:	8b 42 78             	mov    eax,DWORD PTR [edx+0x78]
100266f8:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100266fb:	8b 42 7c             	mov    eax,DWORD PTR [edx+0x7c]
100266fe:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
10026701:	8b cc                	mov    ecx,esp
10026703:	8b 86 00 02 00 00    	mov    eax,DWORD PTR [esi+0x200]
10026709:	89 01                	mov    DWORD PTR [ecx],eax
1002670b:	8b 86 04 02 00 00    	mov    eax,DWORD PTR [esi+0x204]
10026711:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
10026714:	8b 86 08 02 00 00    	mov    eax,DWORD PTR [esi+0x208]
1002671a:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1002671d:	eb 60                	jmp    0x1002677f
1002671f:	8b 86 8c 01 00 00    	mov    eax,DWORD PTR [esi+0x18c]
10026725:	8b cc                	mov    ecx,esp
10026727:	83 ec 0c             	sub    esp,0xc
1002672a:	89 01                	mov    DWORD PTR [ecx],eax
1002672c:	8b 86 90 01 00 00    	mov    eax,DWORD PTR [esi+0x190]
10026732:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
10026735:	8b 86 94 01 00 00    	mov    eax,DWORD PTR [esi+0x194]
1002673b:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1002673e:	8b c4                	mov    eax,esp
10026740:	f3 0f 10 45 c8       	movss  xmm0,DWORD PTR [ebp-0x38]
10026745:	83 ec 0c             	sub    esp,0xc
10026748:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1002674c:	f3 0f 10 45 cc       	movss  xmm0,DWORD PTR [ebp-0x34]
10026751:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10026756:	f3 0f 10 45 d0       	movss  xmm0,DWORD PTR [ebp-0x30]
1002675b:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10026760:	8b c4                	mov    eax,esp
10026762:	f3 0f 10 45 bc       	movss  xmm0,DWORD PTR [ebp-0x44]
10026767:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1002676b:	f3 0f 10 45 c0       	movss  xmm0,DWORD PTR [ebp-0x40]
10026770:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10026775:	f3 0f 10 45 c4       	movss  xmm0,DWORD PTR [ebp-0x3c]
1002677a:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1002677f:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10026785:	8d 45 d4             	lea    eax,[ebp-0x2c]
10026788:	6a 01                	push   0x1
1002678a:	50                   	push   eax
1002678b:	e8 10 25 06 00       	call   0x10088ca0
