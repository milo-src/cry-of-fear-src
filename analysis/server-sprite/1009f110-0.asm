
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009f110 <.text+0x9e110>:
1009f110:	56                   	push   esi
1009f111:	8b f1                	mov    esi,ecx
1009f113:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009f116:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1009f11d:	00 00 00 
1009f120:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009f123:	c7 80 08 01 00 00 00 	mov    DWORD PTR [eax+0x108],0x0
1009f12a:	00 00 00 
1009f12d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009f130:	c7 80 18 01 00 00 00 	mov    DWORD PTR [eax+0x118],0x0
1009f137:	00 00 00 
1009f13a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009f13d:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
1009f144:	00 00 00 
1009f147:	8b 06                	mov    eax,DWORD PTR [esi]
1009f149:	ff 50 30             	call   DWORD PTR [eax+0x30]
1009f14c:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1009f14f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009f154:	8b 8a b8 00 00 00    	mov    ecx,DWORD PTR [edx+0xb8]
1009f15a:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1009f160:	51                   	push   ecx
1009f161:	ff b2 0c 02 00 00    	push   DWORD PTR [edx+0x20c]
1009f167:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1009f16d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009f170:	ff b0 b4 00 00 00    	push   DWORD PTR [eax+0xb4]
1009f176:	ff 15 58 2f 22 10    	call   DWORD PTR ds:0x10222f58
1009f17c:	83 c4 0c             	add    esp,0xc
1009f17f:	66 0f 6e c0          	movd   xmm0,eax
1009f183:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009f186:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1009f189:	f3 0f 5c 05 90 13 1a 	subss  xmm0,DWORD PTR ds:0x101a1390
1009f190:	10 
1009f191:	f3 0f 11 86 e0 00 00 	movss  DWORD PTR [esi+0xe0],xmm0
1009f198:	00 
1009f199:	83 b8 d0 01 00 00 00 	cmp    DWORD PTR [eax+0x1d0],0x0
1009f1a0:	74 12                	je     0x1009f1b4
1009f1a2:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
1009f1a9:	75 09                	jne    0x1009f1b4
1009f1ab:	8b ce                	mov    ecx,esi
1009f1ad:	e8 ae 27 00 00       	call   0x100a1960
1009f1b2:	eb 07                	jmp    0x1009f1bb
1009f1b4:	8b ce                	mov    ecx,esi
1009f1b6:	e8 65 29 00 00       	call   0x100a1b20
1009f1bb:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009f1be:	0f 57 d2             	xorps  xmm2,xmm2
1009f1c1:	f3 0f 10 49 54       	movss  xmm1,DWORD PTR [ecx+0x54]
1009f1c6:	0f 2e ca             	ucomiss xmm1,xmm2
1009f1c9:	9f                   	lahf
1009f1ca:	f6 c4 44             	test   ah,0x44
1009f1cd:	7b 1d                	jnp    0x1009f1ec
1009f1cf:	f3 0f 10 41 58       	movss  xmm0,DWORD PTR [ecx+0x58]
1009f1d4:	0f 2e c2             	ucomiss xmm0,xmm2
1009f1d7:	9f                   	lahf
1009f1d8:	f6 c4 44             	test   ah,0x44
1009f1db:	7a 0f                	jp     0x1009f1ec
1009f1dd:	f3 0f 11 49 58       	movss  DWORD PTR [ecx+0x58],xmm1
1009f1e2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009f1e5:	c7 40 54 00 00 00 00 	mov    DWORD PTR [eax+0x54],0x0
1009f1ec:	5e                   	pop    esi
1009f1ed:	c3                   	ret
