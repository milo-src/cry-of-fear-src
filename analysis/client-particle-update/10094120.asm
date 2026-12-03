
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10094120 <.text+0x93120>:
10094120:	55                   	push   ebp
10094121:	8b ec                	mov    ebp,esp
10094123:	83 ec 08             	sub    esp,0x8
10094126:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
1009412b:	f3 0f 5c 41 04       	subss  xmm0,DWORD PTR [ecx+0x4]
10094130:	89 4d f8             	mov    DWORD PTR [ebp-0x8],ecx
10094133:	f3 0f 5e 81 9c 00 00 	divss  xmm0,DWORD PTR [ecx+0x9c]
1009413a:	00 
1009413b:	0f 2f 05 f0 cc 13 10 	comiss xmm0,DWORD PTR ds:0x1013ccf0
10094142:	f3 0f 11 45 08       	movss  DWORD PTR [ebp+0x8],xmm0
10094147:	76 0b                	jbe    0x10094154
10094149:	b8 01 00 00 00       	mov    eax,0x1
1009414e:	8b e5                	mov    esp,ebp
10094150:	5d                   	pop    ebp
10094151:	c2 08 00             	ret    0x8
10094154:	56                   	push   esi
10094155:	68 50 1c 15 10       	push   0x10151c50
1009415a:	ff 15 08 26 1b 10    	call   DWORD PTR ds:0x101b2608
10094160:	8b f0                	mov    esi,eax
10094162:	83 c4 04             	add    esp,0x4
10094165:	85 f6                	test   esi,esi
10094167:	75 18                	jne    0x10094181
10094169:	68 64 1c 15 10       	push   0x10151c64
1009416e:	ff 15 a8 26 1b 10    	call   DWORD PTR ds:0x101b26a8
10094174:	83 c4 04             	add    esp,0x4
10094177:	8d 46 01             	lea    eax,[esi+0x1]
1009417a:	5e                   	pop    esi
1009417b:	8b e5                	mov    esp,ebp
1009417d:	5d                   	pop    ebp
1009417e:	c2 08 00             	ret    0x8
10094181:	57                   	push   edi
10094182:	6a 00                	push   0x0
10094184:	e8 97 fe ff ff       	call   0x10094020
10094189:	56                   	push   esi
1009418a:	ff 15 00 27 1b 10    	call   DWORD PTR ds:0x101b2700
10094190:	8b 0d 50 27 1b 10    	mov    ecx,DWORD PTR ds:0x101b2750
10094196:	8b f8                	mov    edi,eax
10094198:	6a 05                	push   0x5
1009419a:	66 0f 6e 47 48       	movd   xmm0,DWORD PTR [edi+0x48]
1009419f:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
100941a2:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100941a5:	f3 0f 59 45 08       	mulss  xmm0,DWORD PTR [ebp+0x8]
100941aa:	f3 0f 2c f0          	cvttss2si esi,xmm0
100941ae:	ff d1                	call   ecx
100941b0:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
100941b5:	56                   	push   esi
100941b6:	57                   	push   edi
100941b7:	8b 40 2c             	mov    eax,DWORD PTR [eax+0x2c]
100941ba:	ff d0                	call   eax
100941bc:	8b 75 f8             	mov    esi,DWORD PTR [ebp-0x8]
100941bf:	83 c4 04             	add    esp,0x4
100941c2:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
100941c7:	f3 0f 10 86 98 00 00 	movss  xmm0,DWORD PTR [esi+0x98]
100941ce:	00 
100941cf:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
100941d2:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
100941d8:	f3 0f 10 86 a8 00 00 	movss  xmm0,DWORD PTR [esi+0xa8]
100941df:	00 
100941e0:	f3 0f 11 44 24 08    	movss  DWORD PTR [esp+0x8],xmm0
100941e6:	f3 0f 10 86 a4 00 00 	movss  xmm0,DWORD PTR [esi+0xa4]
100941ed:	00 
100941ee:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
100941f4:	f3 0f 10 86 a0 00 00 	movss  xmm0,DWORD PTR [esi+0xa0]
100941fb:	00 
100941fc:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10094201:	ff d0                	call   eax
10094203:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
10094208:	6a 01                	push   0x1
1009420a:	8b 40 28             	mov    eax,DWORD PTR [eax+0x28]
1009420d:	ff d0                	call   eax
1009420f:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
10094214:	6a 02                	push   0x2
10094216:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
10094219:	ff d0                	call   eax
1009421b:	83 c4 18             	add    esp,0x18
1009421e:	bf 05 00 00 00       	mov    edi,0x5
10094223:	83 c6 0c             	add    esi,0xc
10094226:	66 66 0f 1f 84 00 00 	data16 nop WORD PTR [eax+eax*1+0x0]
1009422d:	00 00 00 
10094230:	f3 0f 10 46 18       	movss  xmm0,DWORD PTR [esi+0x18]
10094235:	8d 46 0c             	lea    eax,[esi+0xc]
10094238:	f3 0f 59 45 08       	mulss  xmm0,DWORD PTR [ebp+0x8]
1009423d:	56                   	push   esi
1009423e:	50                   	push   eax
1009423f:	51                   	push   ecx
10094240:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
10094245:	f3 0f 10 45 0c       	movss  xmm0,DWORD PTR [ebp+0xc]
1009424a:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1009424f:	56                   	push   esi
10094250:	e8 1b 05 00 00       	call   0x10094770
10094255:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
10094259:	83 c4 08             	add    esp,0x8
1009425c:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
10094261:	f3 0f 11 05 6c 6b 55 	movss  DWORD PTR ds:0x10556b6c,xmm0
10094268:	10 
10094269:	f3 0f 10 46 04       	movss  xmm0,DWORD PTR [esi+0x4]
1009426e:	f3 0f 11 05 7c 6b 55 	movss  DWORD PTR ds:0x10556b7c,xmm0
10094275:	10 
10094276:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
1009427b:	f3 0f 11 05 8c 6b 55 	movss  DWORD PTR ds:0x10556b8c,xmm0
10094282:	10 
10094283:	8b 40 18             	mov    eax,DWORD PTR [eax+0x18]
10094286:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1009428d:	00 
1009428e:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10094295:	ff d0                	call   eax
10094297:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1009429c:	83 c4 08             	add    esp,0x8
1009429f:	68 60 6b 55 10       	push   0x10556b60
100942a4:	83 ec 0c             	sub    esp,0xc
100942a7:	f3 0f 11 44 24 08    	movss  DWORD PTR [esp+0x8],xmm0
100942ad:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
100942b3:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100942ba:	e8 e1 01 00 00       	call   0x100944a0
100942bf:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
100942c4:	83 c4 08             	add    esp,0x8
100942c7:	8b 40 18             	mov    eax,DWORD PTR [eax+0x18]
100942ca:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
100942d1:	3f 
100942d2:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100942d9:	ff d0                	call   eax
100942db:	f3 0f 10 4d fc       	movss  xmm1,DWORD PTR [ebp-0x4]
100942e0:	83 c4 08             	add    esp,0x8
100942e3:	0f 28 c1             	movaps xmm0,xmm1
100942e6:	0f 57 05 30 e4 13 10 	xorps  xmm0,XMMWORD PTR ds:0x1013e430
100942ed:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
100942f2:	68 60 6b 55 10       	push   0x10556b60
100942f7:	83 ec 0c             	sub    esp,0xc
100942fa:	f3 0f 11 44 24 08    	movss  DWORD PTR [esp+0x8],xmm0
10094300:	f3 0f 11 4c 24 04    	movss  DWORD PTR [esp+0x4],xmm1
10094306:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1009430d:	e8 8e 01 00 00       	call   0x100944a0
10094312:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
10094317:	83 c4 08             	add    esp,0x8
1009431a:	8b 40 18             	mov    eax,DWORD PTR [eax+0x18]
1009431d:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
10094324:	3f 
10094325:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1009432c:	ff d0                	call   eax
1009432e:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
10094333:	83 c4 08             	add    esp,0x8
10094336:	68 60 6b 55 10       	push   0x10556b60
1009433b:	83 ec 0c             	sub    esp,0xc
1009433e:	f3 0f 11 44 24 08    	movss  DWORD PTR [esp+0x8],xmm0
10094344:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
1009434a:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10094351:	e8 4a 01 00 00       	call   0x100944a0
10094356:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
1009435b:	83 c4 08             	add    esp,0x8
1009435e:	8b 40 18             	mov    eax,DWORD PTR [eax+0x18]
10094361:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10094368:	00 
10094369:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10094370:	ff d0                	call   eax
10094372:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10094377:	83 c4 08             	add    esp,0x8
1009437a:	68 60 6b 55 10       	push   0x10556b60
1009437f:	83 ec 0c             	sub    esp,0xc
10094382:	f3 0f 11 44 24 08    	movss  DWORD PTR [esp+0x8],xmm0
10094388:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
1009438d:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
10094393:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1009439a:	e8 01 01 00 00       	call   0x100944a0
1009439f:	83 c4 10             	add    esp,0x10
100943a2:	83 c6 1c             	add    esi,0x1c
100943a5:	83 ef 01             	sub    edi,0x1
100943a8:	0f 85 82 fe ff ff    	jne    0x10094230
100943ae:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
100943b3:	8b 40 0c             	mov    eax,DWORD PTR [eax+0xc]
100943b6:	ff d0                	call   eax
100943b8:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
100943bd:	57                   	push   edi
100943be:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100943c1:	ff d0                	call   eax
100943c3:	83 c4 04             	add    esp,0x4
100943c6:	33 c0                	xor    eax,eax
100943c8:	5f                   	pop    edi
100943c9:	5e                   	pop    esi
100943ca:	8b e5                	mov    esp,ebp
100943cc:	5d                   	pop    ebp
100943cd:	c2 08 00             	ret    0x8
