
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10024f70 <.text+0x23f70>:
10024f70:	55                   	push   ebp
10024f71:	8b ec                	mov    ebp,esp
10024f73:	83 e4 f0             	and    esp,0xfffffff0
10024f76:	83 ec 28             	sub    esp,0x28
10024f79:	83 7d 14 02          	cmp    DWORD PTR [ebp+0x14],0x2
10024f7d:	0f 57 c0             	xorps  xmm0,xmm0
10024f80:	56                   	push   esi
10024f81:	57                   	push   edi
10024f82:	8b f9                	mov    edi,ecx
10024f84:	0f 29 44 24 20       	movaps XMMWORD PTR [esp+0x20],xmm0
10024f89:	0f 85 84 01 00 00    	jne    0x10025113
10024f8f:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
10024f92:	f3 0f 10 0d d8 1d 1a 	movss  xmm1,DWORD PTR ds:0x101a1dd8
10024f99:	10 
10024f9a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10024f9d:	f3 0f 10 81 d0 00 00 	movss  xmm0,DWORD PTR [ecx+0xd0]
10024fa4:	00 
10024fa5:	f3 0f 58 81 c4 00 00 	addss  xmm0,DWORD PTR [ecx+0xc4]
10024fac:	00 
10024fad:	f3 0f 10 60 08       	movss  xmm4,DWORD PTR [eax+0x8]
10024fb2:	f3 0f 10 58 0c       	movss  xmm3,DWORD PTR [eax+0xc]
10024fb7:	f3 0f 10 50 10       	movss  xmm2,DWORD PTR [eax+0x10]
10024fbc:	f3 0f 59 c1          	mulss  xmm0,xmm1
10024fc0:	f3 0f 5c e0          	subss  xmm4,xmm0
10024fc4:	f3 0f 10 81 d4 00 00 	movss  xmm0,DWORD PTR [ecx+0xd4]
10024fcb:	00 
10024fcc:	f3 0f 58 81 c8 00 00 	addss  xmm0,DWORD PTR [ecx+0xc8]
10024fd3:	00 
10024fd4:	f3 0f 11 64 24 1c    	movss  DWORD PTR [esp+0x1c],xmm4
10024fda:	f3 0f 59 c1          	mulss  xmm0,xmm1
10024fde:	f3 0f 5c d8          	subss  xmm3,xmm0
10024fe2:	f3 0f 10 81 d8 00 00 	movss  xmm0,DWORD PTR [ecx+0xd8]
10024fe9:	00 
10024fea:	f3 0f 58 81 cc 00 00 	addss  xmm0,DWORD PTR [ecx+0xcc]
10024ff1:	00 
10024ff2:	f3 0f 11 5c 24 14    	movss  DWORD PTR [esp+0x14],xmm3
10024ff8:	f3 0f 59 c1          	mulss  xmm0,xmm1
10024ffc:	0f 28 cb             	movaps xmm1,xmm3
10024fff:	f3 0f 59 cb          	mulss  xmm1,xmm3
10025003:	f3 0f 5c d0          	subss  xmm2,xmm0
10025007:	0f 28 c4             	movaps xmm0,xmm4
1002500a:	f3 0f 59 c4          	mulss  xmm0,xmm4
1002500e:	f3 0f 58 c8          	addss  xmm1,xmm0
10025012:	f3 0f 11 54 24 18    	movss  DWORD PTR [esp+0x18],xmm2
10025018:	0f 28 c2             	movaps xmm0,xmm2
1002501b:	f3 0f 59 c2          	mulss  xmm0,xmm2
1002501f:	f3 0f 58 c8          	addss  xmm1,xmm0
10025023:	0f 5a c1             	cvtps2pd xmm0,xmm1
10025026:	0f 57 c9             	xorps  xmm1,xmm1
10025029:	66 0f 2e c8          	ucomisd xmm1,xmm0
1002502d:	77 06                	ja     0x10025035
1002502f:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10025033:	eb 05                	jmp    0x1002503a
10025035:	e8 56 6e 14 00       	call   0x1016be90
1002503a:	0f 57 c9             	xorps  xmm1,xmm1
1002503d:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
10025041:	0f 28 44 24 20       	movaps xmm0,XMMWORD PTR [esp+0x20]
10025046:	0f 2e c8             	ucomiss xmm1,xmm0
10025049:	9f                   	lahf
1002504a:	f6 c4 44             	test   ah,0x44
1002504d:	7a 13                	jp     0x10025062
1002504f:	0f 28 c8             	movaps xmm1,xmm0
10025052:	f3 0f 11 4c 24 14    	movss  DWORD PTR [esp+0x14],xmm1
10025058:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
1002505f:	10 
10025060:	eb 35                	jmp    0x10025097
10025062:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
10025069:	10 
1002506a:	f3 0f 5e c1          	divss  xmm0,xmm1
1002506e:	f3 0f 10 4c 24 1c    	movss  xmm1,DWORD PTR [esp+0x1c]
10025074:	f3 0f 59 c8          	mulss  xmm1,xmm0
10025078:	0f 29 4c 24 20       	movaps XMMWORD PTR [esp+0x20],xmm1
1002507d:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
10025083:	f3 0f 59 c8          	mulss  xmm1,xmm0
10025087:	f3 0f 11 4c 24 14    	movss  DWORD PTR [esp+0x14],xmm1
1002508d:	f3 0f 10 4c 24 18    	movss  xmm1,DWORD PTR [esp+0x18]
10025093:	f3 0f 59 c8          	mulss  xmm1,xmm0
10025097:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
1002509c:	51                   	push   ecx
1002509d:	8b cf                	mov    ecx,edi
1002509f:	f3 0f 11 4c 24 1c    	movss  DWORD PTR [esp+0x1c],xmm1
100250a5:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100250aa:	e8 f1 2c 06 00       	call   0x10087da0
100250af:	0f 28 4c 24 20       	movaps xmm1,XMMWORD PTR [esp+0x20]
100250b4:	f3 0f 10 5c 24 14    	movss  xmm3,DWORD PTR [esp+0x14]
100250ba:	f3 0f 10 54 24 18    	movss  xmm2,DWORD PTR [esp+0x18]
100250c0:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100250c3:	d9 5c 24 1c          	fstp   DWORD PTR [esp+0x1c]
100250c7:	f3 0f 10 44 24 1c    	movss  xmm0,DWORD PTR [esp+0x1c]
100250cd:	f3 0f 59 c8          	mulss  xmm1,xmm0
100250d1:	f3 0f 59 d8          	mulss  xmm3,xmm0
100250d5:	f3 0f 58 49 20       	addss  xmm1,DWORD PTR [ecx+0x20]
100250da:	f3 0f 59 d0          	mulss  xmm2,xmm0
100250de:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
100250e3:	f3 0f 58 59 24       	addss  xmm3,DWORD PTR [ecx+0x24]
100250e8:	f3 0f 58 51 28       	addss  xmm2,DWORD PTR [ecx+0x28]
100250ed:	0f 5a c0             	cvtps2pd xmm0,xmm0
100250f0:	0f 14 cb             	unpcklps xmm1,xmm3
100250f3:	f2 0f 59 05 78 13 1a 	mulsd  xmm0,QWORD PTR ds:0x101a1378
100250fa:	10 
100250fb:	f3 0f 11 54 24 28    	movss  DWORD PTR [esp+0x28],xmm2
10025101:	8b 44 24 28          	mov    eax,DWORD PTR [esp+0x28]
10025105:	66 0f d6 49 20       	movq   QWORD PTR [ecx+0x20],xmm1
1002510a:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1002510d:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10025111:	eb 05                	jmp    0x10025118
10025113:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
10025118:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002511b:	f3 0f 11 44 24 18    	movss  DWORD PTR [esp+0x18],xmm0
10025121:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
10025127:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002512c:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10025132:	51                   	push   ecx
10025133:	6a 00                	push   0x0
10025135:	e8 56 34 0f 00       	call   0x10118590
1002513a:	8b f0                	mov    esi,eax
1002513c:	83 c4 08             	add    esp,0x8
1002513f:	85 f6                	test   esi,esi
10025141:	0f 84 b9 00 00 00    	je     0x10025200
10025147:	8b 16                	mov    edx,DWORD PTR [esi]
10025149:	8b ce                	mov    ecx,esi
1002514b:	8b 52 78             	mov    edx,DWORD PTR [edx+0x78]
1002514e:	ff d2                	call   edx
10025150:	68 30 21 1a 10       	push   0x101a2130
10025155:	6a 00                	push   0x0
10025157:	89 44 24 24          	mov    DWORD PTR [esp+0x24],eax
1002515b:	e8 00 33 0f 00       	call   0x10118460
10025160:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10025163:	83 c4 08             	add    esp,0x8
10025166:	f3 0f 10 44 24 18    	movss  xmm0,DWORD PTR [esp+0x18]
1002516c:	89 44 24 14          	mov    DWORD PTR [esp+0x14],eax
10025170:	8b c1                	mov    eax,ecx
10025172:	0f 2f 81 64 01 00 00 	comiss xmm0,DWORD PTR [ecx+0x164]
10025179:	72 60                	jb     0x100251db
1002517b:	8b 54 24 1c          	mov    edx,DWORD PTR [esp+0x1c]
1002517f:	85 d2                	test   edx,edx
10025181:	74 58                	je     0x100251db
10025183:	83 7c 24 14 00       	cmp    DWORD PTR [esp+0x14],0x0
10025188:	74 51                	je     0x100251db
1002518a:	8b 92 34 03 00 00    	mov    edx,DWORD PTR [edx+0x334]
10025190:	85 d2                	test   edx,edx
10025192:	74 47                	je     0x100251db
10025194:	8b 44 24 14          	mov    eax,DWORD PTR [esp+0x14]
10025198:	51                   	push   ecx
10025199:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100251a0:	6a 03                	push   0x3
100251a2:	50                   	push   eax
100251a3:	50                   	push   eax
100251a4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100251a9:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100251af:	03 c2                	add    eax,edx
100251b1:	50                   	push   eax
100251b2:	e8 39 ce 0d 00       	call   0x10101ff0
100251b7:	8b 44 24 30          	mov    eax,DWORD PTR [esp+0x30]
100251bb:	83 c4 14             	add    esp,0x14
100251be:	f3 0f 10 44 24 18    	movss  xmm0,DWORD PTR [esp+0x18]
100251c4:	c7 80 30 03 00 00 00 	mov    DWORD PTR [eax+0x330],0x0
100251cb:	00 00 00 
100251ce:	c7 80 34 03 00 00 00 	mov    DWORD PTR [eax+0x334],0x0
100251d5:	00 00 00 
100251d8:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100251db:	ff 75 14             	push   DWORD PTR [ebp+0x14]
100251de:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100251e1:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100251e7:	51                   	push   ecx
100251e8:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100251ed:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
100251f0:	89 81 9c 01 00 00    	mov    DWORD PTR [ecx+0x19c],eax
100251f6:	8b ce                	mov    ecx,esi
100251f8:	8b 06                	mov    eax,DWORD PTR [esi]
100251fa:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100251fd:	ff 50 64             	call   DWORD PTR [eax+0x64]
10025200:	ff 75 14             	push   DWORD PTR [ebp+0x14]
10025203:	f3 0f 10 44 24 1c    	movss  xmm0,DWORD PTR [esp+0x1c]
10025209:	51                   	push   ecx
1002520a:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002520f:	8b cf                	mov    ecx,edi
10025211:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10025214:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10025217:	e8 34 6a 06 00       	call   0x1008bc50
1002521c:	5f                   	pop    edi
1002521d:	5e                   	pop    esi
1002521e:	8b e5                	mov    esp,ebp
10025220:	5d                   	pop    ebp
10025221:	c2 10 00             	ret    0x10
