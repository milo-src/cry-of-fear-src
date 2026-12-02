
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10085600 <.text+0x84600>:
10085600:	55                   	push   ebp
10085601:	8b ec                	mov    ebp,esp
10085603:	51                   	push   ecx
10085604:	68 a8 ed 14 10       	push   0x1014eda8
10085609:	ff 15 44 26 1b 10    	call   DWORD PTR ds:0x101b2644
1008560f:	f3 0f 10 05 e0 e3 13 	movss  xmm0,DWORD PTR ds:0x1013e3e0
10085616:	10 
10085617:	83 c4 04             	add    esp,0x4
1008561a:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1008561d:	0f 2f 45 fc          	comiss xmm0,DWORD PTR [ebp-0x4]
10085621:	0f 87 0e 01 00 00    	ja     0x10085735
10085627:	81 3d 4c 50 54 10 a0 	cmp    DWORD PTR ds:0x1054504c,0xfa0
1008562e:	0f 00 00 
10085631:	7c 12                	jl     0x10085645
10085633:	68 e0 0f 15 10       	push   0x10150fe0
10085638:	ff 15 a8 26 1b 10    	call   DWORD PTR ds:0x101b26a8
1008563e:	83 c4 04             	add    esp,0x4
10085641:	8b e5                	mov    esp,ebp
10085643:	5d                   	pop    ebp
10085644:	c3                   	ret
10085645:	a1 48 02 19 10       	mov    eax,ds:0x10190248
1008564a:	56                   	push   esi
1008564b:	3b 05 40 02 19 10    	cmp    eax,DWORD PTR ds:0x10190240
10085651:	0f 84 cf 00 00 00    	je     0x10085726
10085657:	8b 0d 3c 02 19 10    	mov    ecx,DWORD PTR ds:0x1019023c
1008565d:	6b d0 34             	imul   edx,eax,0x34
10085660:	8b 01                	mov    eax,DWORD PTR [ecx]
10085662:	8b 34 0a             	mov    esi,DWORD PTR [edx+ecx*1]
10085665:	89 04 0a             	mov    DWORD PTR [edx+ecx*1],eax
10085668:	a1 3c 02 19 10       	mov    eax,ds:0x1019023c
1008566d:	8b 0d 48 02 19 10    	mov    ecx,DWORD PTR ds:0x10190248
10085673:	89 08                	mov    DWORD PTR [eax],ecx
10085675:	8b 0d 3c 02 19 10    	mov    ecx,DWORD PTR ds:0x1019023c
1008567b:	89 35 48 02 19 10    	mov    DWORD PTR ds:0x10190248,esi
10085681:	6b 01 34             	imul   eax,DWORD PTR [ecx],0x34
10085684:	8d 71 04             	lea    esi,[ecx+0x4]
10085687:	03 f0                	add    esi,eax
10085689:	0f 84 97 00 00 00    	je     0x10085726
1008568f:	c7 46 14 00 00 80 3f 	mov    DWORD PTR [esi+0x14],0x3f800000
10085696:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
1008569c:	83 ec 08             	sub    esp,0x8
1008569f:	d9 1e                	fstp   DWORD PTR [esi]
100856a1:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
100856a8:	3f 
100856a9:	c7 04 24 33 33 33 3f 	mov    DWORD PTR [esp],0x3f333333
100856b0:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
100856b6:	f3 0f 2c 45 14       	cvttss2si eax,DWORD PTR [ebp+0x14]
100856bb:	c7 46 18 03 00 00 00 	mov    DWORD PTR [esi+0x18],0x3
100856c2:	c7 46 1c 00 00 00 00 	mov    DWORD PTR [esi+0x1c],0x0
100856c9:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
100856d0:	3f 
100856d1:	c7 04 24 00 00 80 bf 	mov    DWORD PTR [esp],0xbf800000
100856d8:	d9 5e 04             	fstp   DWORD PTR [esi+0x4]
100856db:	89 46 20             	mov    DWORD PTR [esi+0x20],eax
100856de:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
100856e3:	f3 0f 11 46 08       	movss  DWORD PTR [esi+0x8],xmm0
100856e8:	f3 0f 10 45 0c       	movss  xmm0,DWORD PTR [ebp+0xc]
100856ed:	f3 0f 11 46 0c       	movss  DWORD PTR [esi+0xc],xmm0
100856f2:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
100856f7:	f3 0f 11 46 10       	movss  DWORD PTR [esi+0x10],xmm0
100856fc:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
10085702:	d8 46 10             	fadd   DWORD PTR [esi+0x10]
10085705:	83 c4 08             	add    esp,0x8
10085708:	d9 5e 10             	fstp   DWORD PTR [esi+0x10]
1008570b:	f3 0f 7e 46 08       	movq   xmm0,QWORD PTR [esi+0x8]
10085710:	8b 46 10             	mov    eax,DWORD PTR [esi+0x10]
10085713:	66 0f d6 46 24       	movq   QWORD PTR [esi+0x24],xmm0
10085718:	89 46 2c             	mov    DWORD PTR [esi+0x2c],eax
1008571b:	ff 05 4c 50 54 10    	inc    DWORD PTR ds:0x1054504c
10085721:	5e                   	pop    esi
10085722:	8b e5                	mov    esp,ebp
10085724:	5d                   	pop    ebp
10085725:	c3                   	ret
10085726:	68 00 10 15 10       	push   0x10151000
1008572b:	ff 15 a8 26 1b 10    	call   DWORD PTR ds:0x101b26a8
10085731:	83 c4 04             	add    esp,0x4
10085734:	5e                   	pop    esi
10085735:	8b e5                	mov    esp,ebp
10085737:	5d                   	pop    ebp
10085738:	c3                   	ret
