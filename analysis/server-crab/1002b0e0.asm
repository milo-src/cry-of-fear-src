
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002b0e0 <.text+0x2a0e0>:
1002b0e0:	53                   	push   ebx
1002b0e1:	8b dc                	mov    ebx,esp
1002b0e3:	83 ec 08             	sub    esp,0x8
1002b0e6:	83 e4 f0             	and    esp,0xfffffff0
1002b0e9:	83 c4 04             	add    esp,0x4
1002b0ec:	55                   	push   ebp
1002b0ed:	8b 6b 04             	mov    ebp,DWORD PTR [ebx+0x4]
1002b0f0:	89 6c 24 04          	mov    DWORD PTR [esp+0x4],ebp
1002b0f4:	8b ec                	mov    ebp,esp
1002b0f6:	83 ec 3c             	sub    esp,0x3c
1002b0f9:	56                   	push   esi
1002b0fa:	8b f1                	mov    esi,ecx
1002b0fc:	8b 06                	mov    eax,DWORD PTR [esi]
1002b0fe:	ff 50 30             	call   DWORD PTR [eax+0x30]
1002b101:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1002b104:	8b 91 b8 00 00 00    	mov    edx,DWORD PTR [ecx+0xb8]
1002b10a:	85 d2                	test   edx,edx
1002b10c:	74 10                	je     0x1002b11e
1002b10e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002b113:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1002b119:	03 c2                	add    eax,edx
1002b11b:	50                   	push   eax
1002b11c:	eb 05                	jmp    0x1002b123
1002b11e:	68 e4 c7 1a 10       	push   0x101ac7e4
1002b123:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1002b129:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1002b12f:	83 c4 08             	add    esp,0x8
1002b132:	68 80 af 1a 10       	push   0x101aaf80
1002b137:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
1002b13d:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1002b140:	f3 0f 2c 45 fc       	cvttss2si eax,DWORD PTR [ebp-0x4]
1002b145:	c7 45 f8 00 00 10 42 	mov    DWORD PTR [ebp-0x8],0x42100000
1002b14c:	c7 45 ec 00 00 00 00 	mov    DWORD PTR [ebp-0x14],0x0
1002b153:	66 0f 6e c0          	movd   xmm0,eax
1002b157:	f7 d8                	neg    eax
1002b159:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1002b15c:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
1002b161:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
1002b166:	66 0f 6e c0          	movd   xmm0,eax
1002b16a:	8d 45 f0             	lea    eax,[ebp-0x10]
1002b16d:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1002b170:	50                   	push   eax
1002b171:	8d 45 e4             	lea    eax,[ebp-0x1c]
1002b174:	50                   	push   eax
1002b175:	ff 76 04             	push   DWORD PTR [esi+0x4]
1002b178:	f3 0f 11 45 e4       	movss  DWORD PTR [ebp-0x1c],xmm0
1002b17d:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
1002b182:	0f 57 c0             	xorps  xmm0,xmm0
1002b185:	0f 29 45 d0          	movaps XMMWORD PTR [ebp-0x30],xmm0
1002b189:	e8 a2 ee 0e 00       	call   0x1011a030
1002b18e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002b191:	83 c4 10             	add    esp,0x10
1002b194:	0f 28 4d d0          	movaps xmm1,XMMWORD PTR [ebp-0x30]
1002b198:	c7 80 0c 01 00 00 03 	mov    DWORD PTR [eax+0x10c],0x3
1002b19f:	00 00 00 
1002b1a2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002b1a5:	c7 80 08 01 00 00 04 	mov    DWORD PTR [eax+0x108],0x4
1002b1ac:	00 00 00 
1002b1af:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1002b1b2:	c7 86 1c 03 00 00 f7 	mov    DWORD PTR [esi+0x31c],0xf7
1002b1b9:	00 00 00 
1002b1bc:	f3 0f 10 81 64 01 00 	movss  xmm0,DWORD PTR [ecx+0x164]
1002b1c3:	00 
1002b1c4:	0f 2e c1             	ucomiss xmm0,xmm1
1002b1c7:	9f                   	lahf
1002b1c8:	f6 c4 44             	test   ah,0x44
1002b1cb:	7a 13                	jp     0x1002b1e0
1002b1cd:	f3 0f 10 05 18 68 22 	movss  xmm0,DWORD PTR ds:0x10226818
1002b1d4:	10 
1002b1d5:	f3 0f 11 81 64 01 00 	movss  DWORD PTR [ecx+0x164],xmm0
1002b1dc:	00 
1002b1dd:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1002b1e0:	0f 14 c9             	unpcklps xmm1,xmm1
1002b1e3:	66 0f d6 89 78 01 00 	movq   QWORD PTR [ecx+0x178],xmm1
1002b1ea:	00 
1002b1eb:	c7 45 ec 00 00 e0 41 	mov    DWORD PTR [ebp-0x14],0x41e00000
1002b1f2:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
1002b1f5:	89 81 80 01 00 00    	mov    DWORD PTR [ecx+0x180],eax
1002b1fb:	8b ce                	mov    ecx,esi
1002b1fd:	8b 06                	mov    eax,DWORD PTR [esi]
1002b1ff:	c7 86 08 02 00 00 00 	mov    DWORD PTR [esi+0x208],0x3f000000
1002b206:	00 00 3f 
1002b209:	c7 86 24 02 00 00 00 	mov    DWORD PTR [esi+0x224],0x0
1002b210:	00 00 00 
1002b213:	c7 86 04 03 00 00 40 	mov    DWORD PTR [esi+0x304],0x340
1002b21a:	03 00 00 
1002b21d:	ff 90 3c 01 00 00    	call   DWORD PTR [eax+0x13c]
1002b223:	5e                   	pop    esi
1002b224:	8b e5                	mov    esp,ebp
1002b226:	5d                   	pop    ebp
1002b227:	8b e3                	mov    esp,ebx
1002b229:	5b                   	pop    ebx
1002b22a:	c3                   	ret
