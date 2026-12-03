
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100586c0 <.text+0x576c0>:
100586c0:	c7 05 58 f3 1b 10 00 	mov    DWORD PTR ds:0x101bf358,0x0
100586c7:	00 00 00 
100586ca:	c7 05 5c f3 1b 10 00 	mov    DWORD PTR ds:0x101bf35c,0x0
100586d1:	00 00 00 
100586d4:	e8 e7 f5 ff ff       	call   0x10057cc0
100586d9:	83 3d 48 f3 1b 10 00 	cmp    DWORD PTR ds:0x101bf348,0x0
100586e0:	75 0d                	jne    0x100586ef
100586e2:	83 3d 4c f3 1b 10 00 	cmp    DWORD PTR ds:0x101bf34c,0x0
100586e9:	0f 84 dd 00 00 00    	je     0x100587cc
100586ef:	a1 60 f3 1b 10       	mov    eax,ds:0x101bf360
100586f4:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
100586f9:	0f 2e 05 ec cc 13 10 	ucomiss xmm0,DWORD PTR ds:0x1013ccec
10058700:	9f                   	lahf
10058701:	f6 c4 44             	test   ah,0x44
10058704:	0f 8b c2 00 00 00    	jnp    0x100587cc
1005870a:	56                   	push   esi
1005870b:	57                   	push   edi
1005870c:	68 e2 0b 00 00       	push   0xbe2
10058711:	ff 15 98 e6 1b 10    	call   DWORD PTR ds:0x101be698
10058717:	68 00 03 00 00       	push   0x300
1005871c:	68 06 03 00 00       	push   0x306
10058721:	ff 15 50 e6 1b 10    	call   DWORD PTR ds:0x101be650
10058727:	6a 00                	push   0x0
10058729:	ff 15 7c e6 1b 10    	call   DWORD PTR ds:0x101be67c
1005872f:	83 ec 08             	sub    esp,0x8
10058732:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0xbf800000
10058739:	bf 
1005873a:	c7 04 24 00 00 80 bf 	mov    DWORD PTR [esp],0xbf800000
10058741:	ff 15 ec e6 1b 10    	call   DWORD PTR ds:0x101be6ec
10058747:	68 37 80 00 00       	push   0x8037
1005874c:	ff 15 98 e6 1b 10    	call   DWORD PTR ds:0x101be698
10058752:	6a 00                	push   0x0
10058754:	6a 00                	push   0x0
10058756:	6a 00                	push   0x0
10058758:	6a 01                	push   0x1
1005875a:	e8 b1 a7 00 00       	call   0x10062f10
1005875f:	33 f6                	xor    esi,esi
10058761:	83 c4 10             	add    esp,0x10
10058764:	39 35 48 f3 1b 10    	cmp    DWORD PTR ds:0x101bf348,esi
1005876a:	7e 24                	jle    0x10058790
1005876c:	bf 68 13 1c 10       	mov    edi,0x101c1368
10058771:	57                   	push   edi
10058772:	e8 59 00 00 00       	call   0x100587d0
10058777:	83 c4 04             	add    esp,0x4
1005877a:	85 c0                	test   eax,eax
1005877c:	74 06                	je     0x10058784
1005877e:	ff 05 58 f3 1b 10    	inc    DWORD PTR ds:0x101bf358
10058784:	46                   	inc    esi
10058785:	83 c7 20             	add    edi,0x20
10058788:	3b 35 48 f3 1b 10    	cmp    esi,DWORD PTR ds:0x101bf348
1005878e:	7c e1                	jl     0x10058771
10058790:	33 f6                	xor    esi,esi
10058792:	39 35 4c f3 1b 10    	cmp    DWORD PTR ds:0x101bf34c,esi
10058798:	7e 25                	jle    0x100587bf
1005879a:	bf 68 f3 1b 10       	mov    edi,0x101bf368
1005879f:	90                   	nop
100587a0:	57                   	push   edi
100587a1:	e8 2a 00 00 00       	call   0x100587d0
100587a6:	83 c4 04             	add    esp,0x4
100587a9:	85 c0                	test   eax,eax
100587ab:	74 06                	je     0x100587b3
100587ad:	ff 05 5c f3 1b 10    	inc    DWORD PTR ds:0x101bf35c
100587b3:	46                   	inc    esi
100587b4:	83 c7 20             	add    edi,0x20
100587b7:	3b 35 4c f3 1b 10    	cmp    esi,DWORD PTR ds:0x101bf34c
100587bd:	7c e1                	jl     0x100587a0
100587bf:	68 37 80 00 00       	push   0x8037
100587c4:	ff 15 88 e6 1b 10    	call   DWORD PTR ds:0x101be688
100587ca:	5f                   	pop    edi
100587cb:	5e                   	pop    esi
100587cc:	c3                   	ret
