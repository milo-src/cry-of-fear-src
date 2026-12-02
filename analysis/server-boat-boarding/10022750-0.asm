
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10022750 <.text+0x21750>:
10022750:	55                   	push   ebp
10022751:	8b ec                	mov    ebp,esp
10022753:	83 ec 0c             	sub    esp,0xc
10022756:	56                   	push   esi
10022757:	8b f1                	mov    esi,ecx
10022759:	8b 86 18 01 00 00    	mov    eax,DWORD PTR [esi+0x118]
1002275f:	85 c0                	test   eax,eax
10022761:	0f 84 09 02 00 00    	je     0x10022970
10022767:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
1002276e:	0f 84 fc 01 00 00    	je     0x10022970
10022774:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10022777:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002277d:	6a 00                	push   0x0
1002277f:	ff 35 40 66 22 10    	push   DWORD PTR ds:0x10226640
10022785:	6a 01                	push   0x1
10022787:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1002278d:	6a ff                	push   0xffffffff
1002278f:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10022795:	83 c4 14             	add    esp,0x14
10022798:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1002279e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100227a1:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
100227a8:	10 
100227a9:	6a 00                	push   0x0
100227ab:	68 ff 00 00 00       	push   0xff
100227b0:	66 0f d6 41 20       	movq   QWORD PTR [ecx+0x20],xmm0
100227b5:	83 ec 08             	sub    esp,0x8
100227b8:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
100227bd:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
100227c0:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100227c3:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
100227ca:	10 
100227cb:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
100227d2:	00 
100227d3:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100227da:	66 0f d6 41 5c       	movq   QWORD PTR [ecx+0x5c],xmm0
100227df:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
100227e4:	89 41 64             	mov    DWORD PTR [ecx+0x64],eax
100227e7:	8d 45 f4             	lea    eax,[ebp-0xc]
100227ea:	50                   	push   eax
100227eb:	ff b6 18 01 00 00    	push   DWORD PTR [esi+0x118]
100227f1:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
100227f8:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
100227ff:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
10022806:	e8 f5 73 0f 00       	call   0x10119c00
1002280b:	8b 86 10 01 00 00    	mov    eax,DWORD PTR [esi+0x110]
10022811:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10022814:	83 c0 08             	add    eax,0x8
10022817:	50                   	push   eax
10022818:	ff b6 18 01 00 00    	push   DWORD PTR [esi+0x118]
1002281e:	e8 bd 77 0f 00       	call   0x10119fe0
10022823:	8b 86 10 01 00 00    	mov    eax,DWORD PTR [esi+0x110]
10022829:	83 c4 14             	add    esp,0x14
1002282c:	8b cc                	mov    ecx,esp
1002282e:	8b 50 04             	mov    edx,DWORD PTR [eax+0x4]
10022831:	8b 42 50             	mov    eax,DWORD PTR [edx+0x50]
10022834:	89 01                	mov    DWORD PTR [ecx],eax
10022836:	8b 42 54             	mov    eax,DWORD PTR [edx+0x54]
10022839:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
1002283c:	8b 42 58             	mov    eax,DWORD PTR [edx+0x58]
1002283f:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
10022842:	ff b6 18 01 00 00    	push   DWORD PTR [esi+0x118]
10022848:	e8 93 20 0a 00       	call   0x100c48e0
1002284d:	8b 86 10 01 00 00    	mov    eax,DWORD PTR [esi+0x110]
10022853:	83 c4 10             	add    esp,0x10
10022856:	8b ce                	mov    ecx,esi
10022858:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1002285b:	68 10 a6 1a 10       	push   0x101aa610
10022860:	66 0f 6e 80 48 02 00 	movd   xmm0,DWORD PTR [eax+0x248]
10022867:	00 
10022868:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002286b:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1002286e:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10022873:	8b 86 10 01 00 00    	mov    eax,DWORD PTR [esi+0x110]
10022879:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1002287c:	66 0f 6e 80 4c 02 00 	movd   xmm0,DWORD PTR [eax+0x24c]
10022883:	00 
10022884:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10022887:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1002288a:	f3 0f 11 40 0c       	movss  DWORD PTR [eax+0xc],xmm0
1002288f:	8b 86 10 01 00 00    	mov    eax,DWORD PTR [esi+0x110]
10022895:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10022898:	66 0f 6e 80 50 02 00 	movd   xmm0,DWORD PTR [eax+0x250]
1002289f:	00 
100228a0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100228a3:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100228a6:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
100228ab:	8b 86 10 01 00 00    	mov    eax,DWORD PTR [esi+0x110]
100228b1:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100228b4:	66 0f 6e 80 54 02 00 	movd   xmm0,DWORD PTR [eax+0x254]
100228bb:	00 
100228bc:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100228bf:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100228c2:	f3 0f 11 40 54       	movss  DWORD PTR [eax+0x54],xmm0
100228c7:	e8 64 08 00 00       	call   0x10023130
100228cc:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100228cf:	6a 01                	push   0x1
100228d1:	c7 80 14 01 00 00 01 	mov    DWORD PTR [eax+0x114],0x1
100228d8:	00 00 00 
100228db:	8b 8e 18 01 00 00    	mov    ecx,DWORD PTR [esi+0x118]
100228e1:	e8 0a c7 0b 00       	call   0x100deff0
100228e6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100228e9:	83 b8 50 02 00 00 01 	cmp    DWORD PTR [eax+0x250],0x1
100228f0:	75 1d                	jne    0x1002290f
100228f2:	51                   	push   ecx
100228f3:	c7 80 50 02 00 00 02 	mov    DWORD PTR [eax+0x250],0x2
100228fa:	00 00 00 
100228fd:	8b 8e 18 01 00 00    	mov    ecx,DWORD PTR [esi+0x118]
10022903:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1002290a:	e8 f1 7c 0c 00       	call   0x100ea600
1002290f:	8b 86 18 01 00 00    	mov    eax,DWORD PTR [esi+0x118]
10022915:	6a 00                	push   0x0
10022917:	83 a0 00 25 00 00 f7 	and    DWORD PTR [eax+0x2500],0xfffffff7
1002291e:	8b 8e 18 01 00 00    	mov    ecx,DWORD PTR [esi+0x118]
10022924:	81 c1 80 03 00 00    	add    ecx,0x380
1002292a:	e8 11 4e ff ff       	call   0x10017740
1002292f:	8b 06                	mov    eax,DWORD PTR [esi]
10022931:	51                   	push   ecx
10022932:	8b ce                	mov    ecx,esi
10022934:	c7 86 18 01 00 00 00 	mov    DWORD PTR [esi+0x118],0x0
1002293b:	00 00 00 
1002293e:	c7 86 10 01 00 00 00 	mov    DWORD PTR [esi+0x110],0x0
10022945:	00 00 00 
10022948:	c7 86 80 00 00 00 90 	mov    DWORD PTR [esi+0x80],0x10022690
1002294f:	26 02 10 
10022952:	c7 46 78 40 1c 02 10 	mov    DWORD PTR [esi+0x78],0x10021c40
10022959:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10022960:	ff 50 08             	call   DWORD PTR [eax+0x8]
10022963:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10022966:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
1002296d:	00 00 00 
10022970:	5e                   	pop    esi
10022971:	8b e5                	mov    esp,ebp
10022973:	5d                   	pop    ebp
10022974:	c3                   	ret
