
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10021860 <.text+0x20860>:
10021860:	55                   	push   ebp
10021861:	8b ec                	mov    ebp,esp
10021863:	51                   	push   ecx
10021864:	56                   	push   esi
10021865:	8b f1                	mov    esi,ecx
10021867:	e8 b4 92 0f 00       	call   0x1011ab20
1002186c:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
10021873:	00 
10021874:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10021877:	0f 2f 45 fc          	comiss xmm0,DWORD PTR [ebp-0x4]
1002187b:	77 6a                	ja     0x100218e7
1002187d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10021882:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10021889:	00 
1002188a:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1002188e:	0f 2f c1             	comiss xmm0,xmm1
10021891:	77 54                	ja     0x100218e7
10021893:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1002189a:	00 
1002189b:	0f 2f c1             	comiss xmm0,xmm1
1002189e:	77 47                	ja     0x100218e7
100218a0:	8b 06                	mov    eax,DWORD PTR [esi]
100218a2:	8b ce                	mov    ecx,esi
100218a4:	6a 00                	push   0x0
100218a6:	6a 01                	push   0x1
100218a8:	6a 01                	push   0x1
100218aa:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100218b0:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100218b6:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100218b9:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
100218bf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100218c2:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100218c8:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100218ce:	83 c4 04             	add    esp,0x4
100218d1:	50                   	push   eax
100218d2:	e8 b9 da fe ff       	call   0x1000f390
100218d7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100218dc:	83 c4 08             	add    esp,0x8
100218df:	d8 00                	fadd   DWORD PTR [eax]
100218e1:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
100218e7:	5e                   	pop    esi
100218e8:	8b e5                	mov    esp,ebp
100218ea:	5d                   	pop    ebp
100218eb:	c3                   	ret
