
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100870b0 <.text+0x860b0>:
100870b0:	55                   	push   ebp
100870b1:	8b ec                	mov    ebp,esp
100870b3:	83 e4 f8             	and    esp,0xfffffff8
100870b6:	83 ec 10             	sub    esp,0x10
100870b9:	56                   	push   esi
100870ba:	8b f1                	mov    esi,ecx
100870bc:	57                   	push   edi
100870bd:	80 be 68 03 00 00 00 	cmp    BYTE PTR [esi+0x368],0x0
100870c4:	0f 85 3f 01 00 00    	jne    0x10087209
100870ca:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
100870d0:	85 c0                	test   eax,eax
100870d2:	74 22                	je     0x100870f6
100870d4:	8b 80 2c 25 00 00    	mov    eax,DWORD PTR [eax+0x252c]
100870da:	85 c0                	test   eax,eax
100870dc:	74 18                	je     0x100870f6
100870de:	ff 70 04             	push   DWORD PTR [eax+0x4]
100870e1:	e8 5a 13 f9 ff       	call   0x10018440
100870e6:	83 c4 04             	add    esp,0x4
100870e9:	83 b8 f0 01 00 00 00 	cmp    DWORD PTR [eax+0x1f0],0x0
100870f0:	0f 85 13 01 00 00    	jne    0x10087209
100870f6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100870f9:	83 c0 50             	add    eax,0x50
100870fc:	50                   	push   eax
100870fd:	e8 1e 22 09 00       	call   0x10119320
10087102:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10087105:	83 c4 04             	add    esp,0x4
10087108:	f3 0f 10 80 64 02 00 	movss  xmm0,DWORD PTR [eax+0x264]
1008710f:	00 
10087110:	f3 0f 58 40 60       	addss  xmm0,DWORD PTR [eax+0x60]
10087115:	f3 0f 11 40 60       	movss  DWORD PTR [eax+0x60],xmm0
1008711a:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
1008711d:	f3 0f 10 4f 5c       	movss  xmm1,DWORD PTR [edi+0x5c]
10087122:	f3 0f 10 47 60       	movss  xmm0,DWORD PTR [edi+0x60]
10087127:	f3 0f 59 c0          	mulss  xmm0,xmm0
1008712b:	f3 0f 59 c9          	mulss  xmm1,xmm1
1008712f:	f3 0f 58 c8          	addss  xmm1,xmm0
10087133:	f3 0f 10 47 64       	movss  xmm0,DWORD PTR [edi+0x64]
10087138:	f3 0f 59 c0          	mulss  xmm0,xmm0
1008713c:	f3 0f 58 c8          	addss  xmm1,xmm0
10087140:	0f 5a c1             	cvtps2pd xmm0,xmm1
10087143:	0f 57 c9             	xorps  xmm1,xmm1
10087146:	66 0f 2e c8          	ucomisd xmm1,xmm0
1008714a:	77 06                	ja     0x10087152
1008714c:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10087150:	eb 05                	jmp    0x10087157
10087152:	e8 39 4d 0e 00       	call   0x1016be90
10087157:	f3 0f 10 a7 5c 02 00 	movss  xmm4,DWORD PTR [edi+0x25c]
1008715e:	00 
1008715f:	0f 57 d2             	xorps  xmm2,xmm2
10087162:	f2 0f 5a d0          	cvtsd2ss xmm2,xmm0
10087166:	0f 2f d4             	comiss xmm2,xmm4
10087169:	76 64                	jbe    0x100871cf
1008716b:	0f 57 c9             	xorps  xmm1,xmm1
1008716e:	0f 2e d1             	ucomiss xmm2,xmm1
10087171:	9f                   	lahf
10087172:	f6 c4 44             	test   ah,0x44
10087175:	7a 0d                	jp     0x10087184
10087177:	f3 0f 10 15 90 13 1a 	movss  xmm2,DWORD PTR ds:0x101a1390
1008717e:	10 
1008717f:	0f 57 db             	xorps  xmm3,xmm3
10087182:	eb 27                	jmp    0x100871ab
10087184:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
1008718b:	10 
1008718c:	f3 0f 5e c2          	divss  xmm0,xmm2
10087190:	f3 0f 10 4f 5c       	movss  xmm1,DWORD PTR [edi+0x5c]
10087195:	f3 0f 10 5f 60       	movss  xmm3,DWORD PTR [edi+0x60]
1008719a:	f3 0f 10 57 64       	movss  xmm2,DWORD PTR [edi+0x64]
1008719f:	f3 0f 59 c8          	mulss  xmm1,xmm0
100871a3:	f3 0f 59 d8          	mulss  xmm3,xmm0
100871a7:	f3 0f 59 d0          	mulss  xmm2,xmm0
100871ab:	f3 0f 59 cc          	mulss  xmm1,xmm4
100871af:	f3 0f 59 dc          	mulss  xmm3,xmm4
100871b3:	f3 0f 59 d4          	mulss  xmm2,xmm4
100871b7:	0f 14 cb             	unpcklps xmm1,xmm3
100871ba:	66 0f d6 4f 5c       	movq   QWORD PTR [edi+0x5c],xmm1
100871bf:	f3 0f 11 54 24 14    	movss  DWORD PTR [esp+0x14],xmm2
100871c5:	8b 44 24 14          	mov    eax,DWORD PTR [esp+0x14]
100871c9:	89 47 64             	mov    DWORD PTR [edi+0x64],eax
100871cc:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
100871cf:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100871d4:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100871d8:	0f 5a c0             	cvtps2pd xmm0,xmm0
100871db:	f2 0f 58 05 10 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e10
100871e2:	10 
100871e3:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100871e7:	f3 0f 11 86 78 03 00 	movss  DWORD PTR [esi+0x378],xmm0
100871ee:	00 
100871ef:	8b 87 4c 02 00 00    	mov    eax,DWORD PTR [edi+0x24c]
100871f5:	83 f8 01             	cmp    eax,0x1
100871f8:	74 0f                	je     0x10087209
100871fa:	83 f8 05             	cmp    eax,0x5
100871fd:	74 0a                	je     0x10087209
100871ff:	c7 87 4c 02 00 00 01 	mov    DWORD PTR [edi+0x24c],0x1
10087206:	00 00 00 
10087209:	5f                   	pop    edi
1008720a:	5e                   	pop    esi
1008720b:	8b e5                	mov    esp,ebp
1008720d:	5d                   	pop    ebp
1008720e:	c3                   	ret
