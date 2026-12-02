
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10085700 <.text+0x84700>:
10085700:	55                   	push   ebp
10085701:	8b ec                	mov    ebp,esp
10085703:	51                   	push   ecx
10085704:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10085709:	56                   	push   esi
1008570a:	8b f1                	mov    esi,ecx
1008570c:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10085710:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10085717:	00 
10085718:	0f 2f c1             	comiss xmm0,xmm1
1008571b:	0f 87 95 00 00 00    	ja     0x100857b6
10085721:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10085728:	00 
10085729:	0f 2f c1             	comiss xmm0,xmm1
1008572c:	0f 87 84 00 00 00    	ja     0x100857b6
10085732:	f3 0f 10 86 d4 01 00 	movss  xmm0,DWORD PTR [esi+0x1d4]
10085739:	00 
1008573a:	0f 2f c1             	comiss xmm0,xmm1
1008573d:	77 77                	ja     0x100857b6
1008573f:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10085746:	75 6e                	jne    0x100857b6
10085748:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1008574f:	75 65                	jne    0x100857b6
10085751:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10085757:	f6 80 b0 22 00 00 40 	test   BYTE PTR [eax+0x22b0],0x40
1008575e:	74 56                	je     0x100857b6
10085760:	68 8c ec 1a 10       	push   0x101aec8c
10085765:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
1008576b:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1008576e:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10085773:	83 c4 04             	add    esp,0x4
10085776:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
1008577d:	9f                   	lahf
1008577e:	f6 c4 44             	test   ah,0x44
10085781:	7a 09                	jp     0x1008578c
10085783:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1008578a:	75 2a                	jne    0x100857b6
1008578c:	8a 8e 78 01 00 00    	mov    cl,BYTE PTR [esi+0x178]
10085792:	84 c9                	test   cl,cl
10085794:	0f 94 c0             	sete   al
10085797:	84 c9                	test   cl,cl
10085799:	88 86 78 01 00 00    	mov    BYTE PTR [esi+0x178],al
1008579f:	8b ce                	mov    ecx,esi
100857a1:	8b 06                	mov    eax,DWORD PTR [esi]
100857a3:	75 0b                	jne    0x100857b0
100857a5:	ff 90 2c 01 00 00    	call   DWORD PTR [eax+0x12c]
100857ab:	5e                   	pop    esi
100857ac:	8b e5                	mov    esp,ebp
100857ae:	5d                   	pop    ebp
100857af:	c3                   	ret
100857b0:	ff 90 30 01 00 00    	call   DWORD PTR [eax+0x130]
100857b6:	5e                   	pop    esi
100857b7:	8b e5                	mov    esp,ebp
100857b9:	5d                   	pop    ebp
100857ba:	c3                   	ret
