
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

101128b0 <.text+0x1118b0>:
101128b0:	55                   	push   ebp
101128b1:	8b ec                	mov    ebp,esp
101128b3:	81 ec 04 01 00 00    	sub    esp,0x104
101128b9:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
101128be:	33 c5                	xor    eax,ebp
101128c0:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
101128c3:	56                   	push   esi
101128c4:	8b f1                	mov    esi,ecx
101128c6:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
101128c9:	f7 81 a4 01 00 00 00 	test   DWORD PTR [ecx+0x1a4],0x80000
101128d0:	00 08 00 
101128d3:	74 47                	je     0x1011291c
101128d5:	8b 89 d4 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d4]
101128db:	8d 86 dc 00 00 00    	lea    eax,[esi+0xdc]
101128e1:	50                   	push   eax
101128e2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101128e7:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
101128ed:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
101128f3:	51                   	push   ecx
101128f4:	68 64 41 1e 10       	push   0x101e4164
101128f9:	50                   	push   eax
101128fa:	e8 61 c8 f0 ff       	call   0x1001f160
101128ff:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
10112905:	50                   	push   eax
10112906:	ff 15 e4 2f 22 10    	call   DWORD PTR ds:0x10222fe4
1011290c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1011290f:	83 c4 14             	add    esp,0x14
10112912:	81 a0 a4 01 00 00 ff 	and    DWORD PTR [eax+0x1a4],0xfff7ffff
10112919:	ff f7 ff 
1011291c:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1011291f:	33 cd                	xor    ecx,ebp
10112921:	5e                   	pop    esi
10112922:	e8 8c b2 02 00       	call   0x1013dbb3
10112927:	8b e5                	mov    esp,ebp
10112929:	5d                   	pop    ebp
1011292a:	c3                   	ret
