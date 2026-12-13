
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003d280 <.text+0x3c280>:
1003d280:	55                   	push   ebp
1003d281:	8b ec                	mov    ebp,esp
1003d283:	51                   	push   ecx
1003d284:	56                   	push   esi
1003d285:	68 1c af 1a 10       	push   0x101aaf1c
1003d28a:	8b f1                	mov    esi,ecx
1003d28c:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
1003d292:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1003d295:	f3 0f 2c 45 fc       	cvttss2si eax,DWORD PTR [ebp-0x4]
1003d29a:	83 c4 04             	add    esp,0x4
1003d29d:	66 0f 6e c0          	movd   xmm0,eax
1003d2a1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003d2a4:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1003d2a7:	5e                   	pop    esi
1003d2a8:	f3 0f 11 80 b0 00 00 	movss  DWORD PTR [eax+0xb0],xmm0
1003d2af:	00 
1003d2b0:	8b e5                	mov    esp,ebp
1003d2b2:	5d                   	pop    ebp
1003d2b3:	c3                   	ret
