
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ac290 <.text+0xab290>:
100ac290:	55                   	push   ebp
100ac291:	8b ec                	mov    ebp,esp
100ac293:	83 ec 20             	sub    esp,0x20
100ac296:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
100ac29b:	33 c5                	xor    eax,ebp
100ac29d:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100ac2a0:	53                   	push   ebx
100ac2a1:	56                   	push   esi
100ac2a2:	57                   	push   edi
100ac2a3:	8b d9                	mov    ebx,ecx
100ac2a5:	6a 02                	push   0x2
100ac2a7:	6a 00                	push   0x0
100ac2a9:	8b bb ec 00 00 00    	mov    edi,DWORD PTR [ebx+0xec]
100ac2af:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100ac2b5:	83 c4 08             	add    esp,0x8
100ac2b8:	85 c0                	test   eax,eax
100ac2ba:	74 07                	je     0x100ac2c3
100ac2bc:	be 64 00 00 00       	mov    esi,0x64
100ac2c1:	eb 10                	jmp    0x100ac2d3
100ac2c3:	6a 22                	push   0x22
100ac2c5:	6a 00                	push   0x0
100ac2c7:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100ac2cd:	83 c4 08             	add    esp,0x8
100ac2d0:	8d 70 5f             	lea    esi,[eax+0x5f]
100ac2d3:	83 ec 08             	sub    esp,0x8
100ac2d6:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
100ac2dd:	3f 
100ac2de:	c7 04 24 00 00 40 3f 	mov    DWORD PTR [esp],0x3f400000
100ac2e5:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100ac2eb:	83 c4 08             	add    esp,0x8
100ac2ee:	d9 5d e0             	fstp   DWORD PTR [ebp-0x20]
100ac2f1:	83 ff 06             	cmp    edi,0x6
100ac2f4:	75 30                	jne    0x100ac326
100ac2f6:	6a 01                	push   0x1
100ac2f8:	6a 00                	push   0x0
100ac2fa:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100ac300:	83 c4 08             	add    esp,0x8
100ac303:	85 c0                	test   eax,eax
100ac305:	74 28                	je     0x100ac32f
100ac307:	c7 45 e4 90 af 1c 10 	mov    DWORD PTR [ebp-0x1c],0x101caf90
100ac30e:	b8 02 00 00 00       	mov    eax,0x2
100ac313:	c7 45 e8 b8 af 1c 10 	mov    DWORD PTR [ebp-0x18],0x101cafb8
100ac31a:	c7 45 ec a4 af 1c 10 	mov    DWORD PTR [ebp-0x14],0x101cafa4
100ac321:	e9 9c 00 00 00       	jmp    0x100ac3c2
100ac326:	83 ff 08             	cmp    edi,0x8
100ac329:	0f 87 8c 00 00 00    	ja     0x100ac3bb
100ac32f:	ff 24 bd 10 c4 0a 10 	jmp    DWORD PTR [edi*4+0x100ac410]
