
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10110290 <.text+0x10f290>:
10110290:	55                   	push   ebp
10110291:	8b ec                	mov    ebp,esp
10110293:	f3 0f 10 4d 08       	movss  xmm1,DWORD PTR [ebp+0x8]
10110298:	0f 57 c0             	xorps  xmm0,xmm0
1011029b:	0f 2e c8             	ucomiss xmm1,xmm0
1011029e:	57                   	push   edi
1011029f:	8b f9                	mov    edi,ecx
101102a1:	9f                   	lahf
101102a2:	f6 c4 44             	test   ah,0x44
101102a5:	0f 8b 82 00 00 00    	jnp    0x1011032d
101102ab:	0f 2e 0d d4 fe 1a 10 	ucomiss xmm1,DWORD PTR ds:0x101afed4
101102b2:	56                   	push   esi
101102b3:	8b 75 0c             	mov    esi,DWORD PTR [ebp+0xc]
101102b6:	51                   	push   ecx
101102b7:	8b 4d 10             	mov    ecx,DWORD PTR [ebp+0x10]
101102ba:	9f                   	lahf
101102bb:	f6 c4 44             	test   ah,0x44
101102be:	7a 32                	jp     0x101102f2
101102c0:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
101102c7:	56                   	push   esi
101102c8:	e8 a3 e8 ef ff       	call   0x1000eb70
101102cd:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101102d0:	dd d8                	fstp   st(0)
101102d2:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
101102d9:	74 51                	je     0x1011032c
101102db:	56                   	push   esi
101102dc:	68 24 16 1e 10       	push   0x101e1624
101102e1:	6a 01                	push   0x1
101102e3:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
101102e9:	83 c4 0c             	add    esp,0xc
101102ec:	5e                   	pop    esi
101102ed:	5f                   	pop    edi
101102ee:	5d                   	pop    ebp
101102ef:	c2 0c 00             	ret    0xc
101102f2:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
101102f7:	56                   	push   esi
101102f8:	e8 73 e8 ef ff       	call   0x1000eb70
101102fd:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10110300:	dd d8                	fstp   st(0)
10110302:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
10110309:	74 21                	je     0x1011032c
1011030b:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
10110310:	83 ec 08             	sub    esp,0x8
10110313:	0f 5a c0             	cvtps2pd xmm0,xmm0
10110316:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
1011031b:	56                   	push   esi
1011031c:	68 30 16 1e 10       	push   0x101e1630
10110321:	6a 01                	push   0x1
10110323:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10110329:	83 c4 14             	add    esp,0x14
1011032c:	5e                   	pop    esi
1011032d:	5f                   	pop    edi
1011032e:	5d                   	pop    ebp
1011032f:	c2 0c 00             	ret    0xc
