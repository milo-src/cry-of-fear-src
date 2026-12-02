
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100718a0 <.text+0x708a0>:
100718a0:	55                   	push   ebp
100718a1:	8b ec                	mov    ebp,esp
100718a3:	51                   	push   ecx
100718a4:	56                   	push   esi
100718a5:	8b f1                	mov    esi,ecx
100718a7:	e8 74 92 0a 00       	call   0x1011ab20
100718ac:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
100718b3:	00 
100718b4:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
100718b7:	0f 2f 45 fc          	comiss xmm0,DWORD PTR [ebp-0x4]
100718bb:	77 73                	ja     0x10071930
100718bd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100718c2:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
100718c9:	00 
100718ca:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
100718ce:	0f 2f c1             	comiss xmm0,xmm1
100718d1:	77 5d                	ja     0x10071930
100718d3:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
100718da:	00 
100718db:	0f 2f c1             	comiss xmm0,xmm1
100718de:	77 50                	ja     0x10071930
100718e0:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
100718e7:	75 47                	jne    0x10071930
100718e9:	8b 06                	mov    eax,DWORD PTR [esi]
100718eb:	8b ce                	mov    ecx,esi
100718ed:	6a 00                	push   0x0
100718ef:	6a 01                	push   0x1
100718f1:	6a 02                	push   0x2
100718f3:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100718f9:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100718ff:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10071902:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10071908:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007190b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10071911:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10071917:	83 c4 04             	add    esp,0x4
1007191a:	50                   	push   eax
1007191b:	e8 70 da f9 ff       	call   0x1000f390
10071920:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10071925:	83 c4 08             	add    esp,0x8
10071928:	d8 00                	fadd   DWORD PTR [eax]
1007192a:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
10071930:	5e                   	pop    esi
10071931:	8b e5                	mov    esp,ebp
10071933:	5d                   	pop    ebp
10071934:	c3                   	ret
