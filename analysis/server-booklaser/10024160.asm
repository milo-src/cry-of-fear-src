
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10024160 <.text+0x23160>:
10024160:	55                   	push   ebp
10024161:	8b ec                	mov    ebp,esp
10024163:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10024168:	83 ec 0c             	sub    esp,0xc
1002416b:	56                   	push   esi
1002416c:	8b f1                	mov    esi,ecx
1002416e:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10024175:	00 
10024176:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
10024179:	0f 87 80 02 00 00    	ja     0x100243ff
1002417f:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10024186:	0f 85 73 02 00 00    	jne    0x100243ff
1002418c:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10024193:	0f 85 66 02 00 00    	jne    0x100243ff
10024199:	80 be f8 01 00 00 00 	cmp    BYTE PTR [esi+0x1f8],0x0
100241a0:	0f 85 59 02 00 00    	jne    0x100243ff
100241a6:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100241ac:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100241af:	83 c0 74             	add    eax,0x74
100241b2:	50                   	push   eax
100241b3:	e8 68 51 0f 00       	call   0x10119320
100241b8:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100241be:	8d 55 f4             	lea    edx,[ebp-0xc]
100241c1:	83 c4 04             	add    esp,0x4
100241c4:	8b 01                	mov    eax,DWORD PTR [ecx]
100241c6:	52                   	push   edx
100241c7:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
100241cd:	6a 00                	push   0x0
100241cf:	6a 40                	push   0x40
100241d1:	83 ec 08             	sub    esp,0x8
100241d4:	c7 45 f4 00 00 7f 43 	mov    DWORD PTR [ebp-0xc],0x437f0000
100241db:	8d 45 f4             	lea    eax,[ebp-0xc]
100241de:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
100241e5:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
100241ec:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
100241f3:	00 
100241f4:	c7 04 24 cd cc 4c 3e 	mov    DWORD PTR [esp],0x3e4ccccd
100241fb:	50                   	push   eax
100241fc:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10024202:	e8 f9 59 0f 00       	call   0x10119c00
10024207:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1002420d:	8d 55 f4             	lea    edx,[ebp-0xc]
10024210:	83 c4 08             	add    esp,0x8
10024213:	8b 01                	mov    eax,DWORD PTR [ecx]
10024215:	c7 44 24 0c 00 00 c8 	mov    DWORD PTR [esp+0xc],0x41c80000
1002421c:	41 
1002421d:	c7 44 24 08 cd cc 4c 	mov    DWORD PTR [esp+0x8],0x3e4ccccd
10024224:	3e 
10024225:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x3f000000
1002422c:	3f 
1002422d:	c7 04 24 00 00 a0 40 	mov    DWORD PTR [esp],0x40a00000
10024234:	52                   	push   edx
10024235:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
1002423b:	50                   	push   eax
1002423c:	e8 9f 5b 0f 00       	call   0x10119de0
10024241:	8b 06                	mov    eax,DWORD PTR [esi]
10024243:	83 c4 14             	add    esp,0x14
10024246:	8b ce                	mov    ecx,esi
10024248:	6a 00                	push   0x0
1002424a:	6a 01                	push   0x1
1002424c:	6a 01                	push   0x1
1002424e:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10024254:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10024259:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1002425d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10024263:	0f 5a c0             	cvtps2pd xmm0,xmm0
10024266:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
1002426d:	10 
1002426e:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10024272:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10024279:	00 
1002427a:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10024281:	00 
10024282:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10024285:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1002428b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002428e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10024294:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1002429a:	83 c4 04             	add    esp,0x4
1002429d:	50                   	push   eax
1002429e:	e8 ed b0 fe ff       	call   0x1000f390
100242a3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100242a8:	83 c4 08             	add    esp,0x8
100242ab:	d8 00                	fadd   DWORD PTR [eax]
100242ad:	6a 64                	push   0x64
100242af:	6a 00                	push   0x0
100242b1:	83 ec 08             	sub    esp,0x8
100242b4:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
100242ba:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100242bf:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100242c6:	3f 
100242c7:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100242ce:	68 20 ac 1a 10       	push   0x101aac20
100242d3:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100242d7:	f3 0f 58 05 80 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1380
100242de:	10 
100242df:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100242e2:	6a 01                	push   0x1
100242e4:	f3 0f 11 80 58 02 00 	movss  DWORD PTR [eax+0x258],xmm0
100242eb:	00 
100242ec:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100242f1:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100242f5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100242f8:	0f 5a c0             	cvtps2pd xmm0,xmm0
100242fb:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
10024302:	10 
10024303:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10024307:	f3 0f 11 80 5c 02 00 	movss  DWORD PTR [eax+0x25c],xmm0
1002430e:	00 
1002430f:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10024315:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10024318:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002431e:	e8 cd 86 0d 00       	call   0x100fc9f0
10024323:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10024329:	83 c4 1c             	add    esp,0x1c
1002432c:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1002432f:	6a 64                	push   0x64
10024331:	6a 00                	push   0x0
10024333:	83 ec 08             	sub    esp,0x8
10024336:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1002433d:	3f 
1002433e:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10024345:	68 70 ac 1a 10       	push   0x101aac70
1002434a:	6a 00                	push   0x0
1002434c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10024352:	e8 99 86 0d 00       	call   0x100fc9f0
10024357:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1002435d:	c6 86 f8 01 00 00 01 	mov    BYTE PTR [esi+0x1f8],0x1
10024364:	83 88 d0 05 00 00 10 	or     DWORD PTR [eax+0x5d0],0x10
1002436b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10024371:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10024374:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002437a:	6a 00                	push   0x0
1002437c:	ff 35 60 66 22 10    	push   DWORD PTR ds:0x10226660
10024382:	6a 08                	push   0x8
10024384:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1002438a:	6a 01                	push   0x1
1002438c:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10024392:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10024398:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1002439e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100243a1:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100243a7:	6a 00                	push   0x0
100243a9:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
100243af:	6a 01                	push   0x1
100243b1:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100243b7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100243ba:	83 c4 40             	add    esp,0x40
100243bd:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100243c3:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100243c9:	50                   	push   eax
100243ca:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100243d0:	68 9c ac 1a 10       	push   0x101aac9c
100243d5:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100243db:	6a 01                	push   0x1
100243dd:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100243e3:	68 e0 ab 1a 10       	push   0x101aabe0
100243e8:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100243ee:	6a 00                	push   0x0
100243f0:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100243f6:	83 c4 18             	add    esp,0x18
100243f9:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100243ff:	5e                   	pop    esi
10024400:	8b e5                	mov    esp,ebp
10024402:	5d                   	pop    ebp
10024403:	c3                   	ret
