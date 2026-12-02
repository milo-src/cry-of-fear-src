
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1007b913 <.text+0x7a913>:
1007b913:	80 3d 7c d2 18 10 00 	cmp    BYTE PTR ds:0x1018d27c,0x0
1007b91a:	f3 0f 10 15 3c ef 13 	movss  xmm2,DWORD PTR ds:0x1013ef3c
1007b921:	10 
1007b922:	f3 0f 10 1d 48 ef 13 	movss  xmm3,DWORD PTR ds:0x1013ef48
1007b929:	10 
1007b92a:	75 26                	jne    0x1007b952
1007b92c:	83 3d d8 36 54 10 00 	cmp    DWORD PTR ds:0x105436d8,0x0
1007b933:	75 2a                	jne    0x1007b95f
1007b935:	8d 45 ec             	lea    eax,[ebp-0x14]
1007b938:	50                   	push   eax
1007b939:	ff 15 94 26 1b 10    	call   DWORD PTR ds:0x101b2694
1007b93f:	f3 0f 10 1d 48 ef 13 	movss  xmm3,DWORD PTR ds:0x1013ef48
1007b946:	10 
1007b947:	83 c4 04             	add    esp,0x4
1007b94a:	f3 0f 10 15 3c ef 13 	movss  xmm2,DWORD PTR ds:0x1013ef3c
1007b951:	10 
1007b952:	83 3d d8 36 54 10 00 	cmp    DWORD PTR ds:0x105436d8,0x0
1007b959:	0f 84 b7 00 00 00    	je     0x1007ba16
1007b95f:	66 0f 6e 0d 74 35 54 	movd   xmm1,DWORD PTR ds:0x10543574
1007b966:	10 
1007b967:	a1 4c 33 54 10       	mov    eax,ds:0x1054334c
1007b96c:	66 0f 6e 05 70 35 54 	movd   xmm0,DWORD PTR ds:0x10543570
1007b973:	10 
1007b974:	0f 5b c9             	cvtdq2ps xmm1,xmm1
1007b977:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1007b97a:	f3 0f 59 48 0c       	mulss  xmm1,DWORD PTR [eax+0xc]
1007b97f:	a1 50 33 54 10       	mov    eax,ds:0x10543350
1007b984:	f3 0f 58 0d 04 95 55 	addss  xmm1,DWORD PTR ds:0x10559504
1007b98b:	10 
1007b98c:	0f 2f ca             	comiss xmm1,xmm2
1007b98f:	f3 0f 11 0d 04 95 55 	movss  DWORD PTR ds:0x10559504,xmm1
1007b996:	10 
1007b997:	f3 0f 59 40 0c       	mulss  xmm0,DWORD PTR [eax+0xc]
1007b99c:	f3 0f 58 05 08 95 55 	addss  xmm0,DWORD PTR ds:0x10559508
1007b9a3:	10 
1007b9a4:	f3 0f 11 05 08 95 55 	movss  DWORD PTR ds:0x10559508,xmm0
1007b9ab:	10 
1007b9ac:	76 0d                	jbe    0x1007b9bb
1007b9ae:	0f 28 ca             	movaps xmm1,xmm2
1007b9b1:	f3 0f 10 15 54 01 15 	movss  xmm2,DWORD PTR ds:0x10150154
1007b9b8:	10 
1007b9b9:	eb 10                	jmp    0x1007b9cb
1007b9bb:	f3 0f 10 15 54 01 15 	movss  xmm2,DWORD PTR ds:0x10150154
1007b9c2:	10 
1007b9c3:	0f 2f d1             	comiss xmm2,xmm1
1007b9c6:	76 0b                	jbe    0x1007b9d3
1007b9c8:	0f 28 ca             	movaps xmm1,xmm2
1007b9cb:	f3 0f 11 0d 04 95 55 	movss  DWORD PTR ds:0x10559504,xmm1
1007b9d2:	10 
1007b9d3:	0f 2f c3             	comiss xmm0,xmm3
1007b9d6:	76 0d                	jbe    0x1007b9e5
1007b9d8:	c7 05 08 95 55 10 00 	mov    DWORD PTR ds:0x10559508,0x42700000
1007b9df:	00 70 42 
1007b9e2:	0f 28 c3             	movaps xmm0,xmm3
1007b9e5:	0f 2f d0             	comiss xmm2,xmm0
1007b9e8:	76 0d                	jbe    0x1007b9f7
1007b9ea:	c7 05 08 95 55 10 00 	mov    DWORD PTR ds:0x10559508,0xc2700000
1007b9f1:	00 70 c2 
1007b9f4:	0f 28 c2             	movaps xmm0,xmm2
1007b9f7:	f3 0f 59 05 28 e4 13 	mulss  xmm0,DWORD PTR ds:0x1013e428
1007b9fe:	10 
1007b9ff:	8d 45 e0             	lea    eax,[ebp-0x20]
1007ba02:	50                   	push   eax
1007ba03:	f3 0f 11 4d e0       	movss  DWORD PTR [ebp-0x20],xmm1
1007ba08:	f3 0f 11 45 e4       	movss  DWORD PTR [ebp-0x1c],xmm0
1007ba0d:	ff 15 94 26 1b 10    	call   DWORD PTR ds:0x101b2694
1007ba13:	83 c4 04             	add    esp,0x4
