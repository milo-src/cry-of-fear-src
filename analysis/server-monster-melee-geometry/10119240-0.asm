
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10119240 <.text+0x118240>:
10119240:	55                   	push   ebp
10119241:	8b ec                	mov    ebp,esp
10119243:	83 ec 10             	sub    esp,0x10
10119246:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
1011924b:	33 c5                	xor    eax,ebp
1011924d:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10119250:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10119253:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [eax+0x4]
10119258:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
1011925d:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10119262:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
10119267:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1011926b:	8d 45 f0             	lea    eax,[ebp-0x10]
1011926e:	0f 57 05 e0 13 1a 10 	xorps  xmm0,XMMWORD PTR ds:0x101a13e0
10119275:	50                   	push   eax
10119276:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
1011927b:	ff 15 94 2f 22 10    	call   DWORD PTR ds:0x10222f94
10119281:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
10119284:	83 c4 04             	add    esp,0x4
10119287:	33 cd                	xor    ecx,ebp
10119289:	e8 25 49 02 00       	call   0x1013dbb3
1011928e:	8b e5                	mov    esp,ebp
10119290:	5d                   	pop    ebp
10119291:	c3                   	ret
