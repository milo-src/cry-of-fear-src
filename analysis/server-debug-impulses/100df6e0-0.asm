
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100df6e0 <.text+0xde6e0>:
100df6e0:	55                   	push   ebp
100df6e1:	8b ec                	mov    ebp,esp
100df6e3:	83 ec 50             	sub    esp,0x50
100df6e6:	56                   	push   esi
100df6e7:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100df6ea:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100df6ed:	83 c0 74             	add    eax,0x74
100df6f0:	50                   	push   eax
100df6f1:	e8 2a 9c 03 00       	call   0x10119320
100df6f6:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100df6f9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100df6fe:	f3 0f 10 15 b8 54 1d 	movss  xmm2,DWORD PTR ds:0x101d54b8
100df705:	10 
100df706:	f3 0f 10 89 78 01 00 	movss  xmm1,DWORD PTR [ecx+0x178]
100df70d:	00 
100df70e:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [eax+0x30]
100df713:	f3 0f 58 49 08       	addss  xmm1,DWORD PTR [ecx+0x8]
100df718:	f3 0f 10 78 2c       	movss  xmm7,DWORD PTR [eax+0x2c]
100df71d:	f3 0f 10 99 7c 01 00 	movss  xmm3,DWORD PTR [ecx+0x17c]
100df724:	00 
100df725:	f3 0f 10 69 0c       	movss  xmm5,DWORD PTR [ecx+0xc]
100df72a:	f3 0f 10 b1 80 01 00 	movss  xmm6,DWORD PTR [ecx+0x180]
100df731:	00 
100df732:	f3 0f 58 eb          	addss  xmm5,xmm3
100df736:	f3 0f 10 61 10       	movss  xmm4,DWORD PTR [ecx+0x10]
100df73b:	8b 91 0c 02 00 00    	mov    edx,DWORD PTR [ecx+0x20c]
100df741:	f3 0f 58 f4          	addss  xmm6,xmm4
100df745:	f3 0f 11 45 08       	movss  DWORD PTR [ebp+0x8],xmm0
100df74a:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
100df74f:	8d 45 b0             	lea    eax,[ebp-0x50]
100df752:	f3 0f 59 c2          	mulss  xmm0,xmm2
100df756:	50                   	push   eax
100df757:	f3 0f 59 fa          	mulss  xmm7,xmm2
100df75b:	8d 45 f4             	lea    eax,[ebp-0xc]
100df75e:	52                   	push   edx
100df75f:	f3 0f 58 c8          	addss  xmm1,xmm0
100df763:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
100df768:	f3 0f 59 c2          	mulss  xmm0,xmm2
100df76c:	6a 00                	push   0x0
100df76e:	f3 0f 58 ef          	addss  xmm5,xmm7
100df772:	50                   	push   eax
100df773:	f3 0f 58 f0          	addss  xmm6,xmm0
100df777:	f3 0f 11 4d f4       	movss  DWORD PTR [ebp-0xc],xmm1
100df77c:	8d 45 e8             	lea    eax,[ebp-0x18]
100df77f:	50                   	push   eax
100df780:	f3 0f 11 6d f8       	movss  DWORD PTR [ebp-0x8],xmm5
100df785:	f3 0f 11 75 fc       	movss  DWORD PTR [ebp-0x4],xmm6
100df78a:	f3 0f 10 91 7c 01 00 	movss  xmm2,DWORD PTR [ecx+0x17c]
100df791:	00 
100df792:	f3 0f 10 89 80 01 00 	movss  xmm1,DWORD PTR [ecx+0x180]
100df799:	00 
100df79a:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
100df79f:	f3 0f 58 51 0c       	addss  xmm2,DWORD PTR [ecx+0xc]
100df7a4:	f3 0f 58 49 10       	addss  xmm1,DWORD PTR [ecx+0x10]
100df7a9:	f3 0f 58 81 78 01 00 	addss  xmm0,DWORD PTR [ecx+0x178]
100df7b0:	00 
100df7b1:	f3 0f 11 55 ec       	movss  DWORD PTR [ebp-0x14],xmm2
100df7b6:	f3 0f 11 4d f0       	movss  DWORD PTR [ebp-0x10],xmm1
100df7bb:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
100df7c0:	e8 3b b0 03 00       	call   0x1011a800
100df7c5:	f3 0f 10 45 c0       	movss  xmm0,DWORD PTR [ebp-0x40]
100df7ca:	83 c4 18             	add    esp,0x18
100df7cd:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
100df7d4:	5e                   	pop    esi
100df7d5:	9f                   	lahf
100df7d6:	f6 c4 44             	test   ah,0x44
100df7d9:	7b 31                	jnp    0x100df80c
100df7db:	8b 45 e0             	mov    eax,DWORD PTR [ebp-0x20]
100df7de:	85 c0                	test   eax,eax
100df7e0:	74 2a                	je     0x100df80c
100df7e2:	50                   	push   eax
100df7e3:	ff 15 60 30 22 10    	call   DWORD PTR ds:0x10223060
100df7e9:	83 c4 04             	add    esp,0x4
100df7ec:	85 c0                	test   eax,eax
100df7ee:	74 1c                	je     0x100df80c
100df7f0:	8b 45 e0             	mov    eax,DWORD PTR [ebp-0x20]
100df7f3:	85 c0                	test   eax,eax
100df7f5:	75 0e                	jne    0x100df805
100df7f7:	50                   	push   eax
100df7f8:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100df7fe:	83 c4 04             	add    esp,0x4
100df801:	85 c0                	test   eax,eax
100df803:	74 07                	je     0x100df80c
100df805:	8b 40 7c             	mov    eax,DWORD PTR [eax+0x7c]
100df808:	8b e5                	mov    esp,ebp
100df80a:	5d                   	pop    ebp
100df80b:	c3                   	ret
100df80c:	33 c0                	xor    eax,eax
100df80e:	8b e5                	mov    esp,ebp
100df810:	5d                   	pop    ebp
100df811:	c3                   	ret
