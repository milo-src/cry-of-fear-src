
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003f6c0 <.text+0x3e6c0>:
1003f6c0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003f6c5:	56                   	push   esi
1003f6c6:	8b f1                	mov    esi,ecx
1003f6c8:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1003f6cc:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1003f6d3:	00 
1003f6d4:	0f 2f c1             	comiss xmm0,xmm1
1003f6d7:	0f 87 94 00 00 00    	ja     0x1003f771
1003f6dd:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1003f6e4:	00 
1003f6e5:	0f 2f c1             	comiss xmm0,xmm1
1003f6e8:	0f 87 83 00 00 00    	ja     0x1003f771
1003f6ee:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
1003f6f5:	00 
1003f6f6:	0f 2f c1             	comiss xmm0,xmm1
1003f6f9:	77 76                	ja     0x1003f771
1003f6fb:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1003f702:	75 6d                	jne    0x1003f771
1003f704:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1003f70b:	75 64                	jne    0x1003f771
1003f70d:	68 57 02 00 00       	push   0x257
1003f712:	6a 00                	push   0x0
1003f714:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003f71a:	83 c4 08             	add    esp,0x8
1003f71d:	83 f8 32             	cmp    eax,0x32
1003f720:	75 4f                	jne    0x1003f771
1003f722:	6a 02                	push   0x2
1003f724:	6a 00                	push   0x0
1003f726:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003f72c:	83 c4 08             	add    esp,0x8
1003f72f:	83 e8 00             	sub    eax,0x0
1003f732:	74 2d                	je     0x1003f761
1003f734:	83 e8 01             	sub    eax,0x1
1003f737:	74 16                	je     0x1003f74f
1003f739:	83 e8 01             	sub    eax,0x1
1003f73c:	75 33                	jne    0x1003f771
1003f73e:	50                   	push   eax
1003f73f:	8b 06                	mov    eax,DWORD PTR [esi]
1003f741:	8b ce                	mov    ecx,esi
1003f743:	6a 01                	push   0x1
1003f745:	6a 09                	push   0x9
1003f747:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003f74d:	5e                   	pop    esi
1003f74e:	c3                   	ret
1003f74f:	8b 06                	mov    eax,DWORD PTR [esi]
1003f751:	8b ce                	mov    ecx,esi
1003f753:	6a 00                	push   0x0
1003f755:	6a 01                	push   0x1
1003f757:	6a 08                	push   0x8
1003f759:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003f75f:	5e                   	pop    esi
1003f760:	c3                   	ret
1003f761:	8b 06                	mov    eax,DWORD PTR [esi]
1003f763:	8b ce                	mov    ecx,esi
1003f765:	6a 00                	push   0x0
1003f767:	6a 01                	push   0x1
1003f769:	6a 07                	push   0x7
1003f76b:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003f771:	5e                   	pop    esi
1003f772:	c3                   	ret
