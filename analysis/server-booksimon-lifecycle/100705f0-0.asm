
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100705f0 <.text+0x6f5f0>:
100705f0:	55                   	push   ebp
100705f1:	8b ec                	mov    ebp,esp
100705f3:	51                   	push   ecx
100705f4:	56                   	push   esi
100705f5:	8b f1                	mov    esi,ecx
100705f7:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100705fa:	f3 0f 10 82 68 01 00 	movss  xmm0,DWORD PTR [edx+0x168]
10070601:	00 
10070602:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
10070609:	9f                   	lahf
1007060a:	f6 c4 44             	test   ah,0x44
1007060d:	7b 16                	jnp    0x10070625
1007060f:	33 c0                	xor    eax,eax
10070611:	5e                   	pop    esi
10070612:	66 0f 6e c0          	movd   xmm0,eax
10070616:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10070619:	f3 0f 11 82 b0 00 00 	movss  DWORD PTR [edx+0xb0],xmm0
10070620:	00 
10070621:	8b e5                	mov    esp,ebp
10070623:	5d                   	pop    ebp
10070624:	c3                   	ret
10070625:	68 1c af 1a 10       	push   0x101aaf1c
1007062a:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
10070630:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10070633:	83 c4 04             	add    esp,0x4
10070636:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10070639:	f3 0f 2c 4d fc       	cvttss2si ecx,DWORD PTR [ebp-0x4]
1007063e:	5e                   	pop    esi
1007063f:	66 0f 6e c1          	movd   xmm0,ecx
10070643:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10070646:	f3 0f 11 80 b0 00 00 	movss  DWORD PTR [eax+0xb0],xmm0
1007064d:	00 
1007064e:	8b e5                	mov    esp,ebp
10070650:	5d                   	pop    ebp
10070651:	c3                   	ret
