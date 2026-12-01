
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b9020 <.text+0xb8020>:
100b9020:	55                   	push   ebp
100b9021:	8b ec                	mov    ebp,esp
100b9023:	83 e4 f8             	and    esp,0xfffffff8
100b9026:	83 ec 10             	sub    esp,0x10
100b9029:	56                   	push   esi
100b902a:	57                   	push   edi
100b902b:	8b f9                	mov    edi,ecx
100b902d:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
100b9030:	f6 86 a4 01 00 00 01 	test   BYTE PTR [esi+0x1a4],0x1
100b9037:	0f 84 b1 00 00 00    	je     0x100b90ee
100b903d:	f3 0f 10 4d 10       	movss  xmm1,DWORD PTR [ebp+0x10]
100b9042:	f3 0f 10 45 14       	movss  xmm0,DWORD PTR [ebp+0x14]
100b9047:	f3 0f 59 c0          	mulss  xmm0,xmm0
100b904b:	f3 0f 59 c9          	mulss  xmm1,xmm1
100b904f:	f3 0f 58 c8          	addss  xmm1,xmm0
100b9053:	f3 0f 10 45 18       	movss  xmm0,DWORD PTR [ebp+0x18]
100b9058:	f3 0f 59 c0          	mulss  xmm0,xmm0
100b905c:	f3 0f 58 c8          	addss  xmm1,xmm0
100b9060:	0f 5a c1             	cvtps2pd xmm0,xmm1
100b9063:	0f 57 c9             	xorps  xmm1,xmm1
100b9066:	66 0f 2e c8          	ucomisd xmm1,xmm0
100b906a:	77 06                	ja     0x100b9072
100b906c:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100b9070:	eb 05                	jmp    0x100b9077
100b9072:	e8 19 2e 0b 00       	call   0x1016be90
100b9077:	0f 57 d2             	xorps  xmm2,xmm2
100b907a:	f2 0f 5a d0          	cvtsd2ss xmm2,xmm0
100b907e:	0f 57 c0             	xorps  xmm0,xmm0
100b9081:	0f 2e d0             	ucomiss xmm2,xmm0
100b9084:	9f                   	lahf
100b9085:	f6 c4 44             	test   ah,0x44
100b9088:	7a 1a                	jp     0x100b90a4
100b908a:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x0
100b9091:	00 
100b9092:	c7 44 24 10 00 00 00 	mov    DWORD PTR [esp+0x10],0x0
100b9099:	00 
100b909a:	c7 44 24 14 00 00 80 	mov    DWORD PTR [esp+0x14],0x3f800000
100b90a1:	3f 
100b90a2:	eb 38                	jmp    0x100b90dc
100b90a4:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
100b90ab:	10 
100b90ac:	f3 0f 5e ca          	divss  xmm1,xmm2
100b90b0:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
100b90b5:	f3 0f 59 c1          	mulss  xmm0,xmm1
100b90b9:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
100b90bf:	0f 28 c1             	movaps xmm0,xmm1
100b90c2:	f3 0f 59 45 14       	mulss  xmm0,DWORD PTR [ebp+0x14]
100b90c7:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
100b90cd:	f3 0f 10 45 18       	movss  xmm0,DWORD PTR [ebp+0x18]
100b90d2:	f3 0f 59 c1          	mulss  xmm0,xmm1
100b90d6:	f3 0f 11 44 24 14    	movss  DWORD PTR [esp+0x14],xmm0
100b90dc:	f3 0f 7e 44 24 0c    	movq   xmm0,QWORD PTR [esp+0xc]
100b90e2:	8b 44 24 14          	mov    eax,DWORD PTR [esp+0x14]
100b90e6:	66 0f d6 45 10       	movq   QWORD PTR [ebp+0x10],xmm0
100b90eb:	89 45 18             	mov    DWORD PTR [ebp+0x18],eax
100b90ee:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b90f3:	8b 8e ec 01 00 00    	mov    ecx,DWORD PTR [esi+0x1ec]
100b90f9:	8b 75 0c             	mov    esi,DWORD PTR [ebp+0xc]
100b90fc:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100b9102:	51                   	push   ecx
100b9103:	56                   	push   esi
100b9104:	e8 d7 f0 ff ff       	call   0x100b81e0
100b9109:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b910e:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100b9111:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
100b9115:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b911b:	03 81 d8 01 00 00    	add    eax,DWORD PTR [ecx+0x1d8]
100b9121:	50                   	push   eax
100b9122:	56                   	push   esi
100b9123:	8d 44 24 1c          	lea    eax,[esp+0x1c]
100b9127:	57                   	push   edi
100b9128:	50                   	push   eax
100b9129:	e8 12 f1 ff ff       	call   0x100b8240
100b912e:	f3 0f 10 4c 24 20    	movss  xmm1,DWORD PTR [esp+0x20]
100b9134:	83 c4 18             	add    esp,0x18
100b9137:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
100b913c:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100b913f:	f3 0f 59 c1          	mulss  xmm0,xmm1
100b9143:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100b9146:	f3 0f 58 44 24 0c    	addss  xmm0,DWORD PTR [esp+0xc]
100b914c:	f6 81 a4 01 00 00 02 	test   BYTE PTR [ecx+0x1a4],0x2
100b9153:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100b9157:	f3 0f 10 45 14       	movss  xmm0,DWORD PTR [ebp+0x14]
100b915c:	f3 0f 59 c1          	mulss  xmm0,xmm1
100b9160:	f3 0f 58 44 24 10    	addss  xmm0,DWORD PTR [esp+0x10]
100b9166:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100b916b:	f3 0f 10 45 18       	movss  xmm0,DWORD PTR [ebp+0x18]
100b9170:	f3 0f 59 c1          	mulss  xmm0,xmm1
100b9174:	f3 0f 58 44 24 14    	addss  xmm0,DWORD PTR [esp+0x14]
100b917a:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100b917f:	74 0c                	je     0x100b918d
100b9181:	0f 57 05 e0 13 1a 10 	xorps  xmm0,XMMWORD PTR ds:0x101a13e0
100b9188:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100b918d:	5f                   	pop    edi
100b918e:	5e                   	pop    esi
100b918f:	8b e5                	mov    esp,ebp
100b9191:	5d                   	pop    ebp
100b9192:	c2 14 00             	ret    0x14
