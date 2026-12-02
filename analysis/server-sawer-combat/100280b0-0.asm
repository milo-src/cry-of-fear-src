
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100280b0 <.text+0x270b0>:
100280b0:	53                   	push   ebx
100280b1:	8b dc                	mov    ebx,esp
100280b3:	83 ec 08             	sub    esp,0x8
100280b6:	83 e4 f0             	and    esp,0xfffffff0
100280b9:	83 c4 04             	add    esp,0x4
100280bc:	55                   	push   ebp
100280bd:	8b 6b 04             	mov    ebp,DWORD PTR [ebx+0x4]
100280c0:	89 6c 24 04          	mov    DWORD PTR [esp+0x4],ebp
100280c4:	8b ec                	mov    ebp,esp
100280c6:	83 ec 3c             	sub    esp,0x3c
100280c9:	56                   	push   esi
100280ca:	8b f1                	mov    esi,ecx
100280cc:	8b 06                	mov    eax,DWORD PTR [esi]
100280ce:	ff 50 30             	call   DWORD PTR [eax+0x30]
100280d1:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100280d4:	8b 91 b8 00 00 00    	mov    edx,DWORD PTR [ecx+0xb8]
100280da:	85 d2                	test   edx,edx
100280dc:	74 10                	je     0x100280ee
100280de:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100280e3:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100280e9:	03 c2                	add    eax,edx
100280eb:	50                   	push   eax
100280ec:	eb 05                	jmp    0x100280f3
100280ee:	68 5c bf 1a 10       	push   0x101abf5c
100280f3:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100280f9:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
100280ff:	83 c4 08             	add    esp,0x8
10028102:	c7 45 f4 00 00 80 41 	mov    DWORD PTR [ebp-0xc],0x41800000
10028109:	8d 45 f4             	lea    eax,[ebp-0xc]
1002810c:	c7 45 f8 00 00 80 41 	mov    DWORD PTR [ebp-0x8],0x41800000
10028113:	0f 57 c0             	xorps  xmm0,xmm0
10028116:	c7 45 fc 00 00 c8 42 	mov    DWORD PTR [ebp-0x4],0x42c80000
1002811d:	c7 45 e8 00 00 80 c1 	mov    DWORD PTR [ebp-0x18],0xc1800000
10028124:	50                   	push   eax
10028125:	8d 45 e8             	lea    eax,[ebp-0x18]
10028128:	c7 45 ec 00 00 80 c1 	mov    DWORD PTR [ebp-0x14],0xc1800000
1002812f:	50                   	push   eax
10028130:	ff 76 04             	push   DWORD PTR [esi+0x4]
10028133:	0f 29 45 d0          	movaps XMMWORD PTR [ebp-0x30],xmm0
10028137:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
1002813e:	e8 ed 1e 0f 00       	call   0x1011a030
10028143:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10028146:	83 c4 0c             	add    esp,0xc
10028149:	0f 28 4d d0          	movaps xmm1,XMMWORD PTR [ebp-0x30]
1002814d:	c7 80 0c 01 00 00 03 	mov    DWORD PTR [eax+0x10c],0x3
10028154:	00 00 00 
10028157:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002815a:	c7 80 08 01 00 00 04 	mov    DWORD PTR [eax+0x108],0x4
10028161:	00 00 00 
10028164:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10028167:	c7 86 1c 03 00 00 f7 	mov    DWORD PTR [esi+0x31c],0xf7
1002816e:	00 00 00 
10028171:	f3 0f 10 81 64 01 00 	movss  xmm0,DWORD PTR [ecx+0x164]
10028178:	00 
10028179:	0f 2e c1             	ucomiss xmm0,xmm1
1002817c:	9f                   	lahf
1002817d:	f6 c4 44             	test   ah,0x44
10028180:	7a 13                	jp     0x10028195
10028182:	f3 0f 10 05 34 67 22 	movss  xmm0,DWORD PTR ds:0x10226734
10028189:	10 
1002818a:	f3 0f 11 81 64 01 00 	movss  DWORD PTR [ecx+0x164],xmm0
10028191:	00 
10028192:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10028195:	0f 14 c9             	unpcklps xmm1,xmm1
10028198:	66 0f d6 89 78 01 00 	movq   QWORD PTR [ecx+0x178],xmm1
1002819f:	00 
100281a0:	c7 45 f0 00 00 e0 41 	mov    DWORD PTR [ebp-0x10],0x41e00000
100281a7:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
100281aa:	89 81 80 01 00 00    	mov    DWORD PTR [ecx+0x180],eax
100281b0:	8b ce                	mov    ecx,esi
100281b2:	8b 06                	mov    eax,DWORD PTR [esi]
100281b4:	c7 86 08 02 00 00 00 	mov    DWORD PTR [esi+0x208],0x3f000000
100281bb:	00 00 3f 
100281be:	c7 86 24 02 00 00 00 	mov    DWORD PTR [esi+0x224],0x0
100281c5:	00 00 00 
100281c8:	c7 86 04 03 00 00 c0 	mov    DWORD PTR [esi+0x304],0x7c0
100281cf:	07 00 00 
100281d2:	ff 90 3c 01 00 00    	call   DWORD PTR [eax+0x13c]
100281d8:	c7 86 7c 03 00 00 00 	mov    DWORD PTR [esi+0x37c],0x0
100281df:	00 00 00 
100281e2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100281e7:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100281eb:	f3 0f 58 05 80 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1380
100281f2:	10 
100281f3:	c6 86 68 03 00 00 00 	mov    BYTE PTR [esi+0x368],0x0
100281fa:	f3 0f 11 86 6c 03 00 	movss  DWORD PTR [esi+0x36c],xmm0
10028201:	00 
10028202:	5e                   	pop    esi
10028203:	8b e5                	mov    esp,ebp
10028205:	5d                   	pop    ebp
10028206:	8b e3                	mov    esp,ebx
10028208:	5b                   	pop    ebx
10028209:	c3                   	ret
