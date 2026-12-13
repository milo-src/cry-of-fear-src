
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007b700 <.text+0x7a700>:
1007b700:	55                   	push   ebp
1007b701:	8b ec                	mov    ebp,esp
1007b703:	51                   	push   ecx
1007b704:	56                   	push   esi
1007b705:	8b f1                	mov    esi,ecx
1007b707:	e8 14 f4 09 00       	call   0x1011ab20
1007b70c:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
1007b713:	00 
1007b714:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1007b717:	0f 2f 45 fc          	comiss xmm0,DWORD PTR [ebp-0x4]
1007b71b:	77 73                	ja     0x1007b790
1007b71d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007b722:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1007b729:	00 
1007b72a:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1007b72e:	0f 2f c1             	comiss xmm0,xmm1
1007b731:	77 5d                	ja     0x1007b790
1007b733:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1007b73a:	00 
1007b73b:	0f 2f c1             	comiss xmm0,xmm1
1007b73e:	77 50                	ja     0x1007b790
1007b740:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1007b747:	75 47                	jne    0x1007b790
1007b749:	8b 06                	mov    eax,DWORD PTR [esi]
1007b74b:	8b ce                	mov    ecx,esi
1007b74d:	6a 00                	push   0x0
1007b74f:	6a 01                	push   0x1
1007b751:	6a 00                	push   0x0
1007b753:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1007b759:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1007b75f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007b762:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1007b768:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007b76b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007b771:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1007b777:	83 c4 04             	add    esp,0x4
1007b77a:	50                   	push   eax
1007b77b:	e8 10 3c f9 ff       	call   0x1000f390
1007b780:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007b785:	83 c4 08             	add    esp,0x8
1007b788:	d8 00                	fadd   DWORD PTR [eax]
1007b78a:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
1007b790:	5e                   	pop    esi
1007b791:	8b e5                	mov    esp,ebp
1007b793:	5d                   	pop    ebp
1007b794:	c3                   	ret
