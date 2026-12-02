
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005d400 <.text+0x5c400>:
1005d400:	55                   	push   ebp
1005d401:	8b ec                	mov    ebp,esp
1005d403:	51                   	push   ecx
1005d404:	56                   	push   esi
1005d405:	8b f1                	mov    esi,ecx
1005d407:	e8 14 d7 0b 00       	call   0x1011ab20
1005d40c:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
1005d413:	00 
1005d414:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1005d417:	0f 2f 45 fc          	comiss xmm0,DWORD PTR [ebp-0x4]
1005d41b:	77 6a                	ja     0x1005d487
1005d41d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005d422:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1005d429:	00 
1005d42a:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1005d42e:	0f 2f c1             	comiss xmm0,xmm1
1005d431:	77 54                	ja     0x1005d487
1005d433:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1005d43a:	00 
1005d43b:	0f 2f c1             	comiss xmm0,xmm1
1005d43e:	77 47                	ja     0x1005d487
1005d440:	8b 06                	mov    eax,DWORD PTR [esi]
1005d442:	8b ce                	mov    ecx,esi
1005d444:	6a 00                	push   0x0
1005d446:	6a 01                	push   0x1
1005d448:	6a 00                	push   0x0
1005d44a:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005d450:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005d456:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005d459:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1005d45f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005d462:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005d468:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1005d46e:	83 c4 04             	add    esp,0x4
1005d471:	50                   	push   eax
1005d472:	e8 19 1f fb ff       	call   0x1000f390
1005d477:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005d47c:	83 c4 08             	add    esp,0x8
1005d47f:	d8 00                	fadd   DWORD PTR [eax]
1005d481:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
1005d487:	5e                   	pop    esi
1005d488:	8b e5                	mov    esp,ebp
1005d48a:	5d                   	pop    ebp
1005d48b:	c3                   	ret
