
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003c880 <.text+0x3b880>:
1003c880:	55                   	push   ebp
1003c881:	8b ec                	mov    ebp,esp
1003c883:	51                   	push   ecx
1003c884:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003c889:	56                   	push   esi
1003c88a:	8b f1                	mov    esi,ecx
1003c88c:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1003c890:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1003c897:	00 
1003c898:	0f 2f c1             	comiss xmm0,xmm1
1003c89b:	0f 87 95 00 00 00    	ja     0x1003c936
1003c8a1:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1003c8a8:	00 
1003c8a9:	0f 2f c1             	comiss xmm0,xmm1
1003c8ac:	0f 87 84 00 00 00    	ja     0x1003c936
1003c8b2:	f3 0f 10 86 d4 01 00 	movss  xmm0,DWORD PTR [esi+0x1d4]
1003c8b9:	00 
1003c8ba:	0f 2f c1             	comiss xmm0,xmm1
1003c8bd:	77 77                	ja     0x1003c936
1003c8bf:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1003c8c6:	75 6e                	jne    0x1003c936
1003c8c8:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1003c8cf:	75 65                	jne    0x1003c936
1003c8d1:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003c8d7:	f6 80 b0 22 00 00 40 	test   BYTE PTR [eax+0x22b0],0x40
1003c8de:	74 56                	je     0x1003c936
1003c8e0:	68 8c ec 1a 10       	push   0x101aec8c
1003c8e5:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
1003c8eb:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1003c8ee:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1003c8f3:	83 c4 04             	add    esp,0x4
1003c8f6:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
1003c8fd:	9f                   	lahf
1003c8fe:	f6 c4 44             	test   ah,0x44
1003c901:	7a 09                	jp     0x1003c90c
1003c903:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1003c90a:	75 2a                	jne    0x1003c936
1003c90c:	8a 8e 78 01 00 00    	mov    cl,BYTE PTR [esi+0x178]
1003c912:	84 c9                	test   cl,cl
1003c914:	0f 94 c0             	sete   al
1003c917:	84 c9                	test   cl,cl
1003c919:	88 86 78 01 00 00    	mov    BYTE PTR [esi+0x178],al
1003c91f:	8b ce                	mov    ecx,esi
1003c921:	8b 06                	mov    eax,DWORD PTR [esi]
1003c923:	75 0b                	jne    0x1003c930
1003c925:	ff 90 2c 01 00 00    	call   DWORD PTR [eax+0x12c]
1003c92b:	5e                   	pop    esi
1003c92c:	8b e5                	mov    esp,ebp
1003c92e:	5d                   	pop    ebp
1003c92f:	c3                   	ret
1003c930:	ff 90 30 01 00 00    	call   DWORD PTR [eax+0x130]
1003c936:	5e                   	pop    esi
1003c937:	8b e5                	mov    esp,ebp
1003c939:	5d                   	pop    ebp
1003c93a:	c3                   	ret
