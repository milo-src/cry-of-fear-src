
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005c240 <.text+0x5b240>:
1005c240:	55                   	push   ebp
1005c241:	8b ec                	mov    ebp,esp
1005c243:	51                   	push   ecx
1005c244:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005c249:	56                   	push   esi
1005c24a:	8b f1                	mov    esi,ecx
1005c24c:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1005c250:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1005c257:	00 
1005c258:	0f 2f c1             	comiss xmm0,xmm1
1005c25b:	0f 87 95 00 00 00    	ja     0x1005c2f6
1005c261:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1005c268:	00 
1005c269:	0f 2f c1             	comiss xmm0,xmm1
1005c26c:	0f 87 84 00 00 00    	ja     0x1005c2f6
1005c272:	f3 0f 10 86 d4 01 00 	movss  xmm0,DWORD PTR [esi+0x1d4]
1005c279:	00 
1005c27a:	0f 2f c1             	comiss xmm0,xmm1
1005c27d:	77 77                	ja     0x1005c2f6
1005c27f:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1005c286:	75 6e                	jne    0x1005c2f6
1005c288:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1005c28f:	75 65                	jne    0x1005c2f6
1005c291:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005c297:	f6 80 b0 22 00 00 40 	test   BYTE PTR [eax+0x22b0],0x40
1005c29e:	74 56                	je     0x1005c2f6
1005c2a0:	68 8c ec 1a 10       	push   0x101aec8c
1005c2a5:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
1005c2ab:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1005c2ae:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1005c2b3:	83 c4 04             	add    esp,0x4
1005c2b6:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
1005c2bd:	9f                   	lahf
1005c2be:	f6 c4 44             	test   ah,0x44
1005c2c1:	7a 09                	jp     0x1005c2cc
1005c2c3:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1005c2ca:	75 2a                	jne    0x1005c2f6
1005c2cc:	8a 8e 78 01 00 00    	mov    cl,BYTE PTR [esi+0x178]
1005c2d2:	84 c9                	test   cl,cl
1005c2d4:	0f 94 c0             	sete   al
1005c2d7:	84 c9                	test   cl,cl
1005c2d9:	88 86 78 01 00 00    	mov    BYTE PTR [esi+0x178],al
1005c2df:	8b ce                	mov    ecx,esi
1005c2e1:	8b 06                	mov    eax,DWORD PTR [esi]
1005c2e3:	75 0b                	jne    0x1005c2f0
1005c2e5:	ff 90 2c 01 00 00    	call   DWORD PTR [eax+0x12c]
1005c2eb:	5e                   	pop    esi
1005c2ec:	8b e5                	mov    esp,ebp
1005c2ee:	5d                   	pop    ebp
1005c2ef:	c3                   	ret
1005c2f0:	ff 90 30 01 00 00    	call   DWORD PTR [eax+0x130]
1005c2f6:	5e                   	pop    esi
1005c2f7:	8b e5                	mov    esp,ebp
1005c2f9:	5d                   	pop    ebp
1005c2fa:	c3                   	ret
