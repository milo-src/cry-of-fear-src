
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100453b0 <.text+0x443b0>:
100453b0:	55                   	push   ebp
100453b1:	8b ec                	mov    ebp,esp
100453b3:	51                   	push   ecx
100453b4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100453b9:	56                   	push   esi
100453ba:	8b f1                	mov    esi,ecx
100453bc:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
100453c0:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
100453c7:	00 
100453c8:	0f 2f c1             	comiss xmm0,xmm1
100453cb:	0f 87 95 00 00 00    	ja     0x10045466
100453d1:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
100453d8:	00 
100453d9:	0f 2f c1             	comiss xmm0,xmm1
100453dc:	0f 87 84 00 00 00    	ja     0x10045466
100453e2:	f3 0f 10 86 d4 01 00 	movss  xmm0,DWORD PTR [esi+0x1d4]
100453e9:	00 
100453ea:	0f 2f c1             	comiss xmm0,xmm1
100453ed:	77 77                	ja     0x10045466
100453ef:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
100453f6:	75 6e                	jne    0x10045466
100453f8:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
100453ff:	75 65                	jne    0x10045466
10045401:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10045407:	f6 80 b0 22 00 00 40 	test   BYTE PTR [eax+0x22b0],0x40
1004540e:	74 56                	je     0x10045466
10045410:	68 8c ec 1a 10       	push   0x101aec8c
10045415:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
1004541b:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1004541e:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10045423:	83 c4 04             	add    esp,0x4
10045426:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
1004542d:	9f                   	lahf
1004542e:	f6 c4 44             	test   ah,0x44
10045431:	7a 09                	jp     0x1004543c
10045433:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1004543a:	75 2a                	jne    0x10045466
1004543c:	8a 8e 78 01 00 00    	mov    cl,BYTE PTR [esi+0x178]
10045442:	84 c9                	test   cl,cl
10045444:	0f 94 c0             	sete   al
10045447:	84 c9                	test   cl,cl
10045449:	88 86 78 01 00 00    	mov    BYTE PTR [esi+0x178],al
1004544f:	8b ce                	mov    ecx,esi
10045451:	8b 06                	mov    eax,DWORD PTR [esi]
10045453:	75 0b                	jne    0x10045460
10045455:	ff 90 2c 01 00 00    	call   DWORD PTR [eax+0x12c]
1004545b:	5e                   	pop    esi
1004545c:	8b e5                	mov    esp,ebp
1004545e:	5d                   	pop    ebp
1004545f:	c3                   	ret
10045460:	ff 90 30 01 00 00    	call   DWORD PTR [eax+0x130]
10045466:	5e                   	pop    esi
10045467:	8b e5                	mov    esp,ebp
10045469:	5d                   	pop    ebp
1004546a:	c3                   	ret
