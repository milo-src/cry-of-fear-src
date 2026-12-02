
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001e570 <.text+0x1d570>:
1001e570:	55                   	push   ebp
1001e571:	8b ec                	mov    ebp,esp
1001e573:	51                   	push   ecx
1001e574:	68 e0 96 1a 10       	push   0x101a96e0
1001e579:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
1001e57f:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1001e582:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1001e587:	83 c4 04             	add    esp,0x4
1001e58a:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
1001e591:	9f                   	lahf
1001e592:	f6 c4 44             	test   ah,0x44
1001e595:	7b 06                	jnp    0x1001e59d
1001e597:	33 c0                	xor    eax,eax
1001e599:	8b e5                	mov    esp,ebp
1001e59b:	5d                   	pop    ebp
1001e59c:	c3                   	ret
1001e59d:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1001e5a0:	68 f0 96 1a 10       	push   0x101a96f0
1001e5a5:	ff 75 10             	push   DWORD PTR [ebp+0x10]
1001e5a8:	e8 b3 0b 00 00       	call   0x1001f160
1001e5ad:	83 c4 0c             	add    esp,0xc
1001e5b0:	b8 01 00 00 00       	mov    eax,0x1
1001e5b5:	8b e5                	mov    esp,ebp
1001e5b7:	5d                   	pop    ebp
1001e5b8:	c3                   	ret
