
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10041fd0 <.text+0x40fd0>:
10041fd0:	55                   	push   ebp
10041fd1:	8b ec                	mov    ebp,esp
10041fd3:	83 e4 f8             	and    esp,0xfffffff8
10041fd6:	83 ec 0c             	sub    esp,0xc
10041fd9:	53                   	push   ebx
10041fda:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
10041fdd:	56                   	push   esi
10041fde:	57                   	push   edi
10041fdf:	8b f9                	mov    edi,ecx
10041fe1:	8b 03                	mov    eax,DWORD PTR [ebx]
10041fe3:	83 c0 f7             	add    eax,0xfffffff7
10041fe6:	83 f8 4e             	cmp    eax,0x4e
10041fe9:	0f 87 84 02 00 00    	ja     0x10042273
10041fef:	0f b6 80 c4 22 04 10 	movzx  eax,BYTE PTR [eax+0x100422c4]
10041ff6:	ff 24 85 ac 22 04 10 	jmp    DWORD PTR [eax*4+0x100422ac]
10041ffd:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
10042000:	f3 0f 10 8f f4 02 00 	movss  xmm1,DWORD PTR [edi+0x2f4]
10042007:	00 
10042008:	f3 0f 10 97 f8 02 00 	movss  xmm2,DWORD PTR [edi+0x2f8]
1004200f:	00 
10042010:	f3 0f 10 87 fc 02 00 	movss  xmm0,DWORD PTR [edi+0x2fc]
10042017:	00 
10042018:	f3 0f 5c 56 0c       	subss  xmm2,DWORD PTR [esi+0xc]
1004201d:	f3 0f 5c 4e 08       	subss  xmm1,DWORD PTR [esi+0x8]
10042022:	f3 0f 5c 46 10       	subss  xmm0,DWORD PTR [esi+0x10]
10042027:	f3 0f 59 d2          	mulss  xmm2,xmm2
1004202b:	f3 0f 59 c9          	mulss  xmm1,xmm1
1004202f:	f3 0f 59 c0          	mulss  xmm0,xmm0
10042033:	f3 0f 58 d1          	addss  xmm2,xmm1
10042037:	0f 57 c9             	xorps  xmm1,xmm1
1004203a:	f3 0f 58 d0          	addss  xmm2,xmm0
1004203e:	0f 5a c2             	cvtps2pd xmm0,xmm2
10042041:	66 0f 2e c8          	ucomisd xmm1,xmm0
10042045:	77 06                	ja     0x1004204d
10042047:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1004204b:	eb 05                	jmp    0x10042052
1004204d:	e8 3e 9e 12 00       	call   0x1016be90
10042052:	8b 86 78 01 00 00    	mov    eax,DWORD PTR [esi+0x178]
10042058:	83 ec 14             	sub    esp,0x14
1004205b:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1004205f:	8b cc                	mov    ecx,esp
10042061:	f3 0f 58 05 d4 fe 1a 	addss  xmm0,DWORD PTR ds:0x101afed4
10042068:	10 
10042069:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
1004206f:	f3 0f 10 43 04       	movss  xmm0,DWORD PTR [ebx+0x4]
10042074:	89 01                	mov    DWORD PTR [ecx],eax
10042076:	8b 86 7c 01 00 00    	mov    eax,DWORD PTR [esi+0x17c]
1004207c:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
1004207f:	8b 86 80 01 00 00    	mov    eax,DWORD PTR [esi+0x180]
10042085:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
10042088:	8b 87 f4 02 00 00    	mov    eax,DWORD PTR [edi+0x2f4]
1004208e:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
10042094:	83 ec 0c             	sub    esp,0xc
10042097:	8b cc                	mov    ecx,esp
10042099:	89 01                	mov    DWORD PTR [ecx],eax
1004209b:	8b 87 f8 02 00 00    	mov    eax,DWORD PTR [edi+0x2f8]
100420a1:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100420a4:	8b 87 fc 02 00 00    	mov    eax,DWORD PTR [edi+0x2fc]
100420aa:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100420ad:	8b cf                	mov    ecx,edi
100420af:	8b 07                	mov    eax,DWORD PTR [edi]
100420b1:	ff 90 c4 01 00 00    	call   DWORD PTR [eax+0x1c4]
100420b7:	85 c0                	test   eax,eax
100420b9:	0f 85 cd 01 00 00    	jne    0x1004228c
100420bf:	68 d8 20 1a 10       	push   0x101a20d8
100420c4:	6a 02                	push   0x2
100420c6:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100420cc:	83 c4 08             	add    esp,0x8
100420cf:	81 8f 80 01 00 00 00 	or     DWORD PTR [edi+0x180],0x40000000
100420d6:	00 00 40 
100420d9:	5f                   	pop    edi
100420da:	5e                   	pop    esi
100420db:	5b                   	pop    ebx
100420dc:	8b e5                	mov    esp,ebp
100420de:	5d                   	pop    ebp
100420df:	c2 04 00             	ret    0x4
100420e2:	8d 8f 84 01 00 00    	lea    ecx,[edi+0x184]
100420e8:	e8 a3 56 fd ff       	call   0x10017790
100420ed:	89 44 24 10          	mov    DWORD PTR [esp+0x10],eax
100420f1:	85 c0                	test   eax,eax
100420f3:	74 da                	je     0x100420cf
100420f5:	8b 37                	mov    esi,DWORD PTR [edi]
100420f7:	8d 8f 84 01 00 00    	lea    ecx,[edi+0x184]
100420fd:	e8 8e 56 fd ff       	call   0x10017790
10042102:	8d 4c 24 14          	lea    ecx,[esp+0x14]
10042106:	51                   	push   ecx
10042107:	50                   	push   eax
10042108:	8d 8f 84 01 00 00    	lea    ecx,[edi+0x184]
1004210e:	e8 8d 56 fd ff       	call   0x100177a0
10042113:	8b cf                	mov    ecx,edi
10042115:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10042118:	83 c0 08             	add    eax,0x8
1004211b:	50                   	push   eax
1004211c:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1004211f:	83 c0 08             	add    eax,0x8
10042122:	50                   	push   eax
10042123:	ff 96 58 01 00 00    	call   DWORD PTR [esi+0x158]
10042129:	83 f8 02             	cmp    eax,0x2
1004212c:	75 6d                	jne    0x1004219b
1004212e:	8b cf                	mov    ecx,edi
10042130:	e8 7b f9 07 00       	call   0x100c1ab0
10042135:	8d 8f 84 01 00 00    	lea    ecx,[edi+0x184]
1004213b:	e8 60 56 fd ff       	call   0x100177a0
10042140:	6a 02                	push   0x2
10042142:	8b cf                	mov    ecx,edi
10042144:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10042147:	f3 0f 7e 40 08       	movq   xmm0,QWORD PTR [eax+0x8]
1004214c:	66 0f d6 87 c4 02 00 	movq   QWORD PTR [edi+0x2c4],xmm0
10042153:	00 
10042154:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
10042157:	89 87 cc 02 00 00    	mov    DWORD PTR [edi+0x2cc],eax
1004215d:	e8 be f8 07 00       	call   0x100c1a20
10042162:	8d 8f 84 01 00 00    	lea    ecx,[edi+0x184]
10042168:	89 87 b8 02 00 00    	mov    DWORD PTR [edi+0x2b8],eax
1004216e:	e8 2d 56 fd ff       	call   0x100177a0
10042173:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10042176:	f3 0f 7e 40 08       	movq   xmm0,QWORD PTR [eax+0x8]
1004217b:	66 0f d6 87 38 02 00 	movq   QWORD PTR [edi+0x238],xmm0
10042182:	00 
10042183:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
10042186:	89 87 40 02 00 00    	mov    DWORD PTR [edi+0x240],eax
1004218c:	c7 87 44 02 00 00 82 	mov    DWORD PTR [edi+0x244],0x82
10042193:	00 00 00 
10042196:	e9 f1 00 00 00       	jmp    0x1004228c
1004219b:	8b 74 24 10          	mov    esi,DWORD PTR [esp+0x10]
1004219f:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100421a2:	8b 76 04             	mov    esi,DWORD PTR [esi+0x4]
100421a5:	f3 0f 10 46 0c       	movss  xmm0,DWORD PTR [esi+0xc]
100421aa:	f3 0f 10 56 08       	movss  xmm2,DWORD PTR [esi+0x8]
100421af:	f3 0f 5c 50 08       	subss  xmm2,DWORD PTR [eax+0x8]
100421b4:	f3 0f 5c 40 0c       	subss  xmm0,DWORD PTR [eax+0xc]
100421b9:	f3 0f 10 4e 10       	movss  xmm1,DWORD PTR [esi+0x10]
100421be:	f3 0f 5c 48 10       	subss  xmm1,DWORD PTR [eax+0x10]
100421c3:	f3 0f 59 d2          	mulss  xmm2,xmm2
100421c7:	f3 0f 59 c0          	mulss  xmm0,xmm0
100421cb:	f3 0f 59 c9          	mulss  xmm1,xmm1
100421cf:	f3 0f 58 d0          	addss  xmm2,xmm0
100421d3:	f3 0f 58 d1          	addss  xmm2,xmm1
100421d7:	0f 57 c9             	xorps  xmm1,xmm1
100421da:	0f 5a c2             	cvtps2pd xmm0,xmm2
100421dd:	66 0f 2e c8          	ucomisd xmm1,xmm0
100421e1:	77 06                	ja     0x100421e9
100421e3:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100421e7:	eb 05                	jmp    0x100421ee
100421e9:	e8 a2 9c 12 00       	call   0x1016be90
100421ee:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100421f2:	83 ec 14             	sub    esp,0x14
100421f5:	8b c3                	mov    eax,ebx
100421f7:	8b cc                	mov    ecx,esp
100421f9:	f3 0f 58 05 d4 fe 1a 	addss  xmm0,DWORD PTR ds:0x101afed4
10042200:	10 
10042201:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
10042207:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [eax+0x4]
1004220c:	8b 86 78 01 00 00    	mov    eax,DWORD PTR [esi+0x178]
10042212:	89 01                	mov    DWORD PTR [ecx],eax
10042214:	8b 86 7c 01 00 00    	mov    eax,DWORD PTR [esi+0x17c]
1004221a:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
1004221d:	8b 86 80 01 00 00    	mov    eax,DWORD PTR [esi+0x180]
10042223:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
10042226:	8b 46 08             	mov    eax,DWORD PTR [esi+0x8]
10042229:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
1004222f:	83 ec 0c             	sub    esp,0xc
10042232:	8b cc                	mov    ecx,esp
10042234:	89 01                	mov    DWORD PTR [ecx],eax
10042236:	8b 46 0c             	mov    eax,DWORD PTR [esi+0xc]
10042239:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
1004223c:	8b 46 10             	mov    eax,DWORD PTR [esi+0x10]
1004223f:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
10042242:	8b cf                	mov    ecx,edi
10042244:	8b 07                	mov    eax,DWORD PTR [edi]
10042246:	ff 90 c4 01 00 00    	call   DWORD PTR [eax+0x1c4]
1004224c:	85 c0                	test   eax,eax
1004224e:	75 3c                	jne    0x1004228c
10042250:	68 f4 20 1a 10       	push   0x101a20f4
10042255:	e9 6a fe ff ff       	jmp    0x100420c4
1004225a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1004225d:	f3 0f 7e 40 08       	movq   xmm0,QWORD PTR [eax+0x8]
10042262:	66 0f d6 87 c4 02 00 	movq   QWORD PTR [edi+0x2c4],xmm0
10042269:	00 
1004226a:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
1004226d:	89 87 cc 02 00 00    	mov    DWORD PTR [edi+0x2cc],eax
10042273:	53                   	push   ebx
10042274:	e8 e7 99 fc ff       	call   0x1000bc60
10042279:	5f                   	pop    edi
1004227a:	5e                   	pop    esi
1004227b:	5b                   	pop    ebx
1004227c:	8b e5                	mov    esp,ebp
1004227e:	5d                   	pop    ebp
1004227f:	c2 04 00             	ret    0x4
10042282:	c7 87 d0 02 00 00 05 	mov    DWORD PTR [edi+0x2d0],0x5
10042289:	00 00 00 
1004228c:	f7 87 80 01 00 00 00 	test   DWORD PTR [edi+0x180],0x40000000
10042293:	00 00 40 
10042296:	75 e1                	jne    0x10042279
10042298:	c7 87 2c 02 00 00 04 	mov    DWORD PTR [edi+0x22c],0x4
1004229f:	00 00 00 
100422a2:	5f                   	pop    edi
100422a3:	5e                   	pop    esi
100422a4:	5b                   	pop    ebx
100422a5:	8b e5                	mov    esp,ebp
100422a7:	5d                   	pop    ebp
100422a8:	c2 04 00             	ret    0x4
