
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100852a0 <.text+0x842a0>:
100852a0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100852a5:	ba 98 e3 1b 10       	mov    edx,0x101be398
100852aa:	56                   	push   esi
100852ab:	8b f1                	mov    esi,ecx
100852ad:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
100852b3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100852b6:	89 10                	mov    DWORD PTR [eax],edx
100852b8:	8b 06                	mov    eax,DWORD PTR [esi]
100852ba:	ff 50 30             	call   DWORD PTR [eax+0x30]
100852bd:	8b 8e 70 01 00 00    	mov    ecx,DWORD PTR [esi+0x170]
100852c3:	85 c9                	test   ecx,ecx
100852c5:	74 10                	je     0x100852d7
100852c7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100852cc:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100852d2:	03 c1                	add    eax,ecx
100852d4:	50                   	push   eax
100852d5:	eb 05                	jmp    0x100852dc
100852d7:	68 a4 e3 1b 10       	push   0x101be3a4
100852dc:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100852df:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100852e5:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
100852eb:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100852ee:	83 c4 08             	add    esp,0x8
100852f1:	c7 86 68 01 00 00 13 	mov    DWORD PTR [esi+0x168],0x13
100852f8:	00 00 00 
100852fb:	c7 86 58 01 00 00 0e 	mov    DWORD PTR [esi+0x158],0xe
10085302:	00 00 00 
10085305:	c7 86 5c 01 00 00 9a 	mov    DWORD PTR [esi+0x15c],0x29a
1008530c:	02 00 00 
1008530f:	f3 0f 10 82 68 01 00 	movss  xmm0,DWORD PTR [edx+0x168]
10085316:	00 
10085317:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
1008531e:	76 06                	jbe    0x10085326
10085320:	f3 0f 2c c0          	cvttss2si eax,xmm0
10085324:	eb 1c                	jmp    0x10085342
10085326:	0f 2e 05 60 1f 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1f60
1008532d:	9f                   	lahf
1008532e:	f6 c4 44             	test   ah,0x44
10085331:	7a 0a                	jp     0x1008533d
10085333:	c7 86 e4 01 00 00 66 	mov    DWORD PTR [esi+0x1e4],0xfffffd66
1008533a:	fd ff ff 
1008533d:	b8 12 00 00 00       	mov    eax,0x12
10085342:	89 86 f4 01 00 00    	mov    DWORD PTR [esi+0x1f4],eax
10085348:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
1008534f:	c7 86 98 01 00 00 00 	mov    DWORD PTR [esi+0x198],0x3f400000
10085356:	00 40 3f 
10085359:	75 1d                	jne    0x10085378
1008535b:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
10085360:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10085365:	b9 c4 e3 1b 10       	mov    ecx,0x101be3c4
1008536a:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10085370:	89 8e 10 01 00 00    	mov    DWORD PTR [esi+0x110],ecx
10085376:	74 e8                	je     0x10085360
10085378:	8b 86 74 01 00 00    	mov    eax,DWORD PTR [esi+0x174]
1008537e:	85 c0                	test   eax,eax
10085380:	74 06                	je     0x10085388
10085382:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
10085388:	c7 82 60 01 00 00 63 	mov    DWORD PTR [edx+0x160],0x63
1008538f:	00 00 00 
10085392:	b9 a4 e3 1b 10       	mov    ecx,0x101be3a4
10085397:	c6 86 3c 01 00 00 01 	mov    BYTE PTR [esi+0x13c],0x1
1008539e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100853a3:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
100853a9:	89 8e 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],ecx
100853af:	8b ce                	mov    ecx,esi
100853b1:	5e                   	pop    esi
100853b2:	e9 99 7d 09 00       	jmp    0x1011d150
