
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ad150 <.text+0xac150>:
100ad150:	55                   	push   ebp
100ad151:	8b ec                	mov    ebp,esp
100ad153:	83 e4 f8             	and    esp,0xfffffff8
100ad156:	83 ec 0c             	sub    esp,0xc
100ad159:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
100ad15c:	53                   	push   ebx
100ad15d:	56                   	push   esi
100ad15e:	57                   	push   edi
100ad15f:	8b 7a 04             	mov    edi,DWORD PTR [edx+0x4]
100ad162:	8b f1                	mov    esi,ecx
100ad164:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x0
100ad16b:	00 
100ad16c:	f7 87 a8 01 00 00 00 	test   DWORD PTR [edi+0x1a8],0x200
100ad173:	02 00 00 
100ad176:	74 5c                	je     0x100ad1d4
100ad178:	8b 87 a0 01 00 00    	mov    eax,DWORD PTR [edi+0x1a0]
100ad17e:	85 c0                	test   eax,eax
100ad180:	74 52                	je     0x100ad1d4
100ad182:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100ad185:	83 e8 80             	sub    eax,0xffffff80
100ad188:	3b c1                	cmp    eax,ecx
100ad18a:	75 48                	jne    0x100ad1d4
100ad18c:	83 b9 c4 01 00 00 00 	cmp    DWORD PTR [ecx+0x1c4],0x0
100ad193:	0f 8e 2b 02 00 00    	jle    0x100ad3c4
100ad199:	83 b9 c8 01 00 00 ef 	cmp    DWORD PTR [ecx+0x1c8],0xffffffef
100ad1a0:	0f 8e 1e 02 00 00    	jle    0x100ad3c4
100ad1a6:	f3 0f 10 4f 28       	movss  xmm1,DWORD PTR [edi+0x28]
100ad1ab:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
100ad1b0:	0f 5a c9             	cvtps2pd xmm1,xmm1
100ad1b3:	0f 5a c0             	cvtps2pd xmm0,xmm0
100ad1b6:	f2 0f 59 0d f8 1d 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1df8
100ad1bd:	10 
100ad1be:	f2 0f 58 c8          	addsd  xmm1,xmm0
100ad1c2:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
100ad1c6:	f3 0f 11 41 28       	movss  DWORD PTR [ecx+0x28],xmm0
100ad1cb:	5f                   	pop    edi
100ad1cc:	5e                   	pop    esi
100ad1cd:	5b                   	pop    ebx
100ad1ce:	8b e5                	mov    esp,ebp
100ad1d0:	5d                   	pop    ebp
100ad1d1:	c2 08 00             	ret    0x8
100ad1d4:	8b 02                	mov    eax,DWORD PTR [edx]
100ad1d6:	8b ca                	mov    ecx,edx
100ad1d8:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100ad1de:	8b 5d 0c             	mov    ebx,DWORD PTR [ebp+0xc]
100ad1e1:	85 c0                	test   eax,eax
100ad1e3:	74 56                	je     0x100ad23b
100ad1e5:	85 db                	test   ebx,ebx
100ad1e7:	74 0d                	je     0x100ad1f6
100ad1e9:	f6 87 84 01 00 00 28 	test   BYTE PTR [edi+0x184],0x28
100ad1f0:	0f 84 ce 01 00 00    	je     0x100ad3c4
100ad1f6:	f7 87 a8 01 00 00 00 	test   DWORD PTR [edi+0x1a8],0x200
100ad1fd:	02 00 00 
100ad200:	c7 44 24 0c 01 00 00 	mov    DWORD PTR [esp+0xc],0x1
100ad207:	00 
100ad208:	75 27                	jne    0x100ad231
100ad20a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ad20d:	83 b8 c4 01 00 00 01 	cmp    DWORD PTR [eax+0x1c4],0x1
100ad214:	0f 8c aa 01 00 00    	jl     0x100ad3c4
100ad21a:	83 b8 c8 01 00 00 ef 	cmp    DWORD PTR [eax+0x1c8],0xffffffef
100ad221:	0f 8e 9d 01 00 00    	jle    0x100ad3c4
100ad227:	f3 0f 10 0d cc 1d 1a 	movss  xmm1,DWORD PTR ds:0x101a1dcc
100ad22e:	10 
100ad22f:	eb 12                	jmp    0x100ad243
100ad231:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
100ad238:	10 
100ad239:	eb 08                	jmp    0x100ad243
100ad23b:	f3 0f 10 0d 74 e0 1a 	movss  xmm1,DWORD PTR ds:0x101ae074
100ad242:	10 
100ad243:	85 db                	test   ebx,ebx
100ad245:	75 0f                	jne    0x100ad256
100ad247:	0f 5a c1             	cvtps2pd xmm0,xmm1
100ad24a:	f2 0f 59 05 48 1e 1a 	mulsd  xmm0,QWORD PTR ds:0x101a1e48
100ad251:	10 
100ad252:	66 0f 5a c8          	cvtpd2ps xmm1,xmm0
100ad256:	f3 0f 10 47 20       	movss  xmm0,DWORD PTR [edi+0x20]
100ad25b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ad25e:	f3 0f 59 c1          	mulss  xmm0,xmm1
100ad262:	f3 0f 58 40 20       	addss  xmm0,DWORD PTR [eax+0x20]
100ad267:	f3 0f 11 40 20       	movss  DWORD PTR [eax+0x20],xmm0
100ad26c:	f3 0f 10 47 24       	movss  xmm0,DWORD PTR [edi+0x24]
100ad271:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ad274:	f3 0f 59 c1          	mulss  xmm0,xmm1
100ad278:	f3 0f 58 40 24       	addss  xmm0,DWORD PTR [eax+0x24]
100ad27d:	f3 0f 11 40 24       	movss  DWORD PTR [eax+0x24],xmm0
100ad282:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ad285:	f3 0f 10 50 20       	movss  xmm2,DWORD PTR [eax+0x20]
100ad28a:	f3 0f 10 48 24       	movss  xmm1,DWORD PTR [eax+0x24]
100ad28f:	0f 28 c2             	movaps xmm0,xmm2
100ad292:	f3 0f 59 c2          	mulss  xmm0,xmm2
100ad296:	f3 0f 59 c9          	mulss  xmm1,xmm1
100ad29a:	f3 0f 11 54 24 10    	movss  DWORD PTR [esp+0x10],xmm2
100ad2a0:	f3 0f 58 c1          	addss  xmm0,xmm1
100ad2a4:	0f 57 c9             	xorps  xmm1,xmm1
100ad2a7:	0f 5a c0             	cvtps2pd xmm0,xmm0
100ad2aa:	66 0f 2e c8          	ucomisd xmm1,xmm0
100ad2ae:	77 06                	ja     0x100ad2b6
100ad2b0:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100ad2b4:	eb 05                	jmp    0x100ad2bb
100ad2b6:	e8 d5 eb 0b 00       	call   0x1016be90
100ad2bb:	0f 57 c9             	xorps  xmm1,xmm1
100ad2be:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
100ad2c2:	85 db                	test   ebx,ebx
100ad2c4:	74 3c                	je     0x100ad302
100ad2c6:	f3 0f 10 96 20 01 00 	movss  xmm2,DWORD PTR [esi+0x120]
100ad2cd:	00 
100ad2ce:	0f 2f ca             	comiss xmm1,xmm2
100ad2d1:	76 2f                	jbe    0x100ad302
100ad2d3:	f3 0f 10 44 24 10    	movss  xmm0,DWORD PTR [esp+0x10]
100ad2d9:	f3 0f 59 c2          	mulss  xmm0,xmm2
100ad2dd:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ad2e0:	f3 0f 5e c1          	divss  xmm0,xmm1
100ad2e4:	f3 0f 11 40 20       	movss  DWORD PTR [eax+0x20],xmm0
100ad2e9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ad2ec:	f3 0f 10 40 24       	movss  xmm0,DWORD PTR [eax+0x24]
100ad2f1:	f3 0f 59 86 20 01 00 	mulss  xmm0,DWORD PTR [esi+0x120]
100ad2f8:	00 
100ad2f9:	f3 0f 5e c1          	divss  xmm0,xmm1
100ad2fd:	f3 0f 11 40 24       	movss  DWORD PTR [eax+0x24],xmm0
100ad302:	83 7c 24 0c 00       	cmp    DWORD PTR [esp+0xc],0x0
100ad307:	0f 84 b7 00 00 00    	je     0x100ad3c4
100ad30d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ad310:	8b 40 20             	mov    eax,DWORD PTR [eax+0x20]
100ad313:	89 47 20             	mov    DWORD PTR [edi+0x20],eax
100ad316:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ad319:	8b 40 24             	mov    eax,DWORD PTR [eax+0x24]
100ad31c:	89 47 24             	mov    DWORD PTR [edi+0x24],eax
100ad31f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ad324:	f3 0f 10 10          	movss  xmm2,DWORD PTR [eax]
100ad328:	0f 28 c2             	movaps xmm0,xmm2
100ad32b:	f3 0f 5c 86 24 01 00 	subss  xmm0,DWORD PTR [esi+0x124]
100ad332:	00 
100ad333:	0f 5a c0             	cvtps2pd xmm0,xmm0
100ad336:	66 0f 2f 05 58 1e 1a 	comisd xmm0,QWORD PTR ds:0x101a1e58
100ad33d:	10 
100ad33e:	0f 86 80 00 00 00    	jbe    0x100ad3c4
100ad344:	0f 57 c0             	xorps  xmm0,xmm0
100ad347:	f3 0f 11 96 24 01 00 	movss  DWORD PTR [esi+0x124],xmm2
100ad34e:	00 
100ad34f:	0f 2f c8             	comiss xmm1,xmm0
100ad352:	76 3a                	jbe    0x100ad38e
100ad354:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ad357:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x200
100ad35e:	02 00 00 
100ad361:	74 2b                	je     0x100ad38e
100ad363:	6a 02                	push   0x2
100ad365:	6a 00                	push   0x0
100ad367:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100ad36d:	83 c4 08             	add    esp,0x8
100ad370:	89 86 1c 01 00 00    	mov    DWORD PTR [esi+0x11c],eax
100ad376:	6a 64                	push   0x64
100ad378:	6a 00                	push   0x0
100ad37a:	83 ec 08             	sub    esp,0x8
100ad37d:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100ad384:	3f 
100ad385:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
100ad38c:	eb 1c                	jmp    0x100ad3aa
100ad38e:	8b 86 1c 01 00 00    	mov    eax,DWORD PTR [esi+0x11c]
100ad394:	6a 64                	push   0x64
100ad396:	6a 20                	push   0x20
100ad398:	83 ec 08             	sub    esp,0x8
100ad39b:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
100ad3a2:	00 
100ad3a3:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100ad3aa:	ff 34 85 1c 45 21 10 	push   DWORD PTR [eax*4+0x1021451c]
100ad3b1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ad3b4:	6a 01                	push   0x1
100ad3b6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ad3bc:	e8 2f f6 04 00       	call   0x100fc9f0
100ad3c1:	83 c4 1c             	add    esp,0x1c
100ad3c4:	5f                   	pop    edi
100ad3c5:	5e                   	pop    esi
100ad3c6:	5b                   	pop    ebx
100ad3c7:	8b e5                	mov    esp,ebp
100ad3c9:	5d                   	pop    ebp
100ad3ca:	c2 08 00             	ret    0x8
