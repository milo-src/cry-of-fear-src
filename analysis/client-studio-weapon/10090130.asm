
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10090130 <.text+0x8f130>:
10090130:	53                   	push   ebx
10090131:	8b dc                	mov    ebx,esp
10090133:	83 ec 08             	sub    esp,0x8
10090136:	83 e4 f0             	and    esp,0xfffffff0
10090139:	83 c4 04             	add    esp,0x4
1009013c:	55                   	push   ebp
1009013d:	8b 6b 04             	mov    ebp,DWORD PTR [ebx+0x4]
10090140:	89 6c 24 04          	mov    DWORD PTR [esp+0x4],ebp
10090144:	8b ec                	mov    ebp,esp
10090146:	81 ec a8 00 00 00    	sub    esp,0xa8
1009014c:	a1 00 06 19 10       	mov    eax,ds:0x10190600
10090151:	33 c5                	xor    eax,ebp
10090153:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10090156:	8b 43 0c             	mov    eax,DWORD PTR [ebx+0xc]
10090159:	89 45 b4             	mov    DWORD PTR [ebp-0x4c],eax
1009015c:	8b 41 44             	mov    eax,DWORD PTR [ecx+0x44]
1009015f:	56                   	push   esi
10090160:	8b 73 08             	mov    esi,DWORD PTR [ebx+0x8]
10090163:	57                   	push   edi
10090164:	8b 90 d4 00 00 00    	mov    edx,DWORD PTR [eax+0xd4]
1009016a:	89 4d c8             	mov    DWORD PTR [ebp-0x38],ecx
1009016d:	89 75 b8             	mov    DWORD PTR [ebp-0x48],esi
10090170:	83 fa 04             	cmp    edx,0x4
10090173:	0f 8f 5a 04 00 00    	jg     0x100905d3
10090179:	8b b8 d8 00 00 00    	mov    edi,DWORD PTR [eax+0xd8]
1009017f:	83 c7 28             	add    edi,0x28
10090182:	c7 45 c4 00 00 00 00 	mov    DWORD PTR [ebp-0x3c],0x0
10090189:	85 d2                	test   edx,edx
1009018b:	7e 40                	jle    0x100901cd
1009018d:	8d 75 cc             	lea    esi,[ebp-0x34]
10090190:	03 f8                	add    edi,eax
10090192:	8b 47 fc             	mov    eax,DWORD PTR [edi-0x4]
10090195:	56                   	push   esi
10090196:	8d 04 40             	lea    eax,[eax+eax*2]
10090199:	c1 e0 04             	shl    eax,0x4
1009019c:	03 81 ac 40 00 00    	add    eax,DWORD PTR [ecx+0x40ac]
100901a2:	50                   	push   eax
100901a3:	57                   	push   edi
100901a4:	e8 e7 15 00 00       	call   0x10091790
100901a9:	8b 45 c8             	mov    eax,DWORD PTR [ebp-0x38]
100901ac:	83 c4 0c             	add    esp,0xc
100901af:	8b 4d c4             	mov    ecx,DWORD PTR [ebp-0x3c]
100901b2:	83 c6 0c             	add    esi,0xc
100901b5:	41                   	inc    ecx
100901b6:	83 c7 58             	add    edi,0x58
100901b9:	89 4d c4             	mov    DWORD PTR [ebp-0x3c],ecx
100901bc:	8b 40 44             	mov    eax,DWORD PTR [eax+0x44]
100901bf:	3b 88 d4 00 00 00    	cmp    ecx,DWORD PTR [eax+0xd4]
100901c5:	8b 4d c8             	mov    ecx,DWORD PTR [ebp-0x38]
100901c8:	7c c8                	jl     0x10090192
100901ca:	8b 75 b8             	mov    esi,DWORD PTR [ebp-0x48]
100901cd:	85 f6                	test   esi,esi
100901cf:	0f 84 e9 03 00 00    	je     0x100905be
100901d5:	68 30 96 14 10       	push   0x10149630
100901da:	56                   	push   esi
100901db:	c6 45 c3 00          	mov    BYTE PTR [ebp-0x3d],0x0
100901df:	e8 0c 3b 04 00       	call   0x100d3cf0
100901e4:	0f b6 4d c3          	movzx  ecx,BYTE PTR [ebp-0x3d]
100901e8:	83 c4 08             	add    esp,0x8
100901eb:	85 c0                	test   eax,eax
100901ed:	ba 01 00 00 00       	mov    edx,0x1
100901f2:	0f 45 ca             	cmovne ecx,edx
100901f5:	89 4d b0             	mov    DWORD PTR [ebp-0x50],ecx
100901f8:	ff 15 d4 26 1b 10    	call   DWORD PTR ds:0x101b26d4
100901fe:	89 45 b8             	mov    DWORD PTR [ebp-0x48],eax
10090201:	85 c0                	test   eax,eax
10090203:	0f 84 b5 03 00 00    	je     0x100905be
10090209:	8d 45 bc             	lea    eax,[ebp-0x44]
1009020c:	50                   	push   eax
1009020d:	68 3c 96 14 10       	push   0x1014963c
10090212:	ff 15 f8 26 1b 10    	call   DWORD PTR ds:0x101b26f8
10090218:	83 c4 08             	add    esp,0x8
1009021b:	89 45 c4             	mov    DWORD PTR [ebp-0x3c],eax
1009021e:	ba d4 16 15 10       	mov    edx,0x101516d4
10090223:	8b ce                	mov    ecx,esi
10090225:	8a 01                	mov    al,BYTE PTR [ecx]
10090227:	3a 02                	cmp    al,BYTE PTR [edx]
10090229:	75 1a                	jne    0x10090245
1009022b:	84 c0                	test   al,al
1009022d:	74 12                	je     0x10090241
1009022f:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
10090232:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
10090235:	75 0e                	jne    0x10090245
10090237:	83 c1 02             	add    ecx,0x2
1009023a:	83 c2 02             	add    edx,0x2
1009023d:	84 c0                	test   al,al
1009023f:	75 e4                	jne    0x10090225
10090241:	33 c0                	xor    eax,eax
10090243:	eb 05                	jmp    0x1009024a
10090245:	1b c0                	sbb    eax,eax
10090247:	83 c8 01             	or     eax,0x1
1009024a:	85 c0                	test   eax,eax
1009024c:	75 15                	jne    0x10090263
1009024e:	8d 45 bc             	lea    eax,[ebp-0x44]
10090251:	50                   	push   eax
10090252:	68 50 96 14 10       	push   0x10149650
10090257:	ff 15 f8 26 1b 10    	call   DWORD PTR ds:0x101b26f8
1009025d:	83 c4 08             	add    esp,0x8
10090260:	89 45 c4             	mov    DWORD PTR [ebp-0x3c],eax
10090263:	b9 f8 16 15 10       	mov    ecx,0x101516f8
10090268:	8b c6                	mov    eax,esi
1009026a:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
10090270:	8a 10                	mov    dl,BYTE PTR [eax]
10090272:	3a 11                	cmp    dl,BYTE PTR [ecx]
10090274:	75 1a                	jne    0x10090290
10090276:	84 d2                	test   dl,dl
10090278:	74 12                	je     0x1009028c
1009027a:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1009027d:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10090280:	75 0e                	jne    0x10090290
10090282:	83 c0 02             	add    eax,0x2
10090285:	83 c1 02             	add    ecx,0x2
10090288:	84 d2                	test   dl,dl
1009028a:	75 e4                	jne    0x10090270
1009028c:	33 c0                	xor    eax,eax
1009028e:	eb 05                	jmp    0x10090295
10090290:	1b c0                	sbb    eax,eax
10090292:	83 c8 01             	or     eax,0x1
10090295:	c7 45 c8 00 00 40 40 	mov    DWORD PTR [ebp-0x38],0x40400000
1009029c:	85 c0                	test   eax,eax
1009029e:	75 1c                	jne    0x100902bc
100902a0:	8d 45 bc             	lea    eax,[ebp-0x44]
100902a3:	50                   	push   eax
100902a4:	68 50 96 14 10       	push   0x10149650
100902a9:	ff 15 f8 26 1b 10    	call   DWORD PTR ds:0x101b26f8
100902af:	83 c4 08             	add    esp,0x8
100902b2:	89 45 c4             	mov    DWORD PTR [ebp-0x3c],eax
100902b5:	c7 45 c8 00 00 80 40 	mov    DWORD PTR [ebp-0x38],0x40800000
100902bc:	b8 20 17 15 10       	mov    eax,0x10151720
100902c1:	8a 0e                	mov    cl,BYTE PTR [esi]
100902c3:	3a 08                	cmp    cl,BYTE PTR [eax]
100902c5:	75 1a                	jne    0x100902e1
100902c7:	84 c9                	test   cl,cl
100902c9:	74 12                	je     0x100902dd
100902cb:	8a 4e 01             	mov    cl,BYTE PTR [esi+0x1]
100902ce:	3a 48 01             	cmp    cl,BYTE PTR [eax+0x1]
100902d1:	75 0e                	jne    0x100902e1
100902d3:	83 c6 02             	add    esi,0x2
100902d6:	83 c0 02             	add    eax,0x2
100902d9:	84 c9                	test   cl,cl
100902db:	75 e4                	jne    0x100902c1
100902dd:	33 c0                	xor    eax,eax
100902df:	eb 05                	jmp    0x100902e6
100902e1:	1b c0                	sbb    eax,eax
100902e3:	83 c8 01             	or     eax,0x1
100902e6:	85 c0                	test   eax,eax
100902e8:	75 1c                	jne    0x10090306
100902ea:	8d 45 bc             	lea    eax,[ebp-0x44]
100902ed:	50                   	push   eax
100902ee:	68 3c 96 14 10       	push   0x1014963c
100902f3:	ff 15 f8 26 1b 10    	call   DWORD PTR ds:0x101b26f8
100902f9:	83 c4 08             	add    esp,0x8
100902fc:	89 45 c4             	mov    DWORD PTR [ebp-0x3c],eax
100902ff:	c7 45 c8 00 00 00 40 	mov    DWORD PTR [ebp-0x38],0x40000000
10090306:	80 7b 10 00          	cmp    BYTE PTR [ebx+0x10],0x0
1009030a:	74 15                	je     0x10090321
1009030c:	8d 45 bc             	lea    eax,[ebp-0x44]
1009030f:	50                   	push   eax
10090310:	68 64 96 14 10       	push   0x10149664
10090315:	ff 15 f8 26 1b 10    	call   DWORD PTR ds:0x101b26f8
1009031b:	83 c4 08             	add    esp,0x8
1009031e:	89 45 c4             	mov    DWORD PTR [ebp-0x3c],eax
10090321:	80 7d b0 00          	cmp    BYTE PTR [ebp-0x50],0x0
10090325:	74 07                	je     0x1009032e
10090327:	c7 45 c8 00 00 00 40 	mov    DWORD PTR [ebp-0x38],0x40000000
1009032e:	f3 0f 10 05 f0 cc 13 	movss  xmm0,DWORD PTR ds:0x1013ccf0
10090335:	10 
10090336:	83 ec 08             	sub    esp,0x8
10090339:	0f 29 45 80          	movaps XMMWORD PTR [ebp-0x80],xmm0
1009033d:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
10090344:	3f 
10090345:	c7 04 24 00 00 80 bf 	mov    DWORD PTR [esp],0xbf800000
1009034c:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
10090352:	d8 45 c8             	fadd   DWORD PTR [ebp-0x38]
10090355:	8b 55 b8             	mov    edx,DWORD PTR [ebp-0x48]
10090358:	b9 ee 02 00 00       	mov    ecx,0x2ee
1009035d:	8b 45 c4             	mov    eax,DWORD PTR [ebp-0x3c]
10090360:	8b f2                	mov    esi,edx
10090362:	bf a0 99 54 10       	mov    edi,0x105499a0
10090367:	c7 44 24 04 00 80 b3 	mov    DWORD PTR [esp+0x4],0x43b38000
1009036e:	43 
1009036f:	f3 a5                	rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
10090371:	8b 75 b4             	mov    esi,DWORD PTR [ebp-0x4c]
10090374:	d9 5d c8             	fstp   DWORD PTR [ebp-0x38]
10090377:	f3 0f 10 45 c8       	movss  xmm0,DWORD PTR [ebp-0x38]
1009037c:	f3 0f 59 43 14       	mulss  xmm0,DWORD PTR [ebx+0x14]
10090381:	a3 34 a5 54 10       	mov    ds:0x1054a534,eax
10090386:	8b 45 bc             	mov    eax,DWORD PTR [ebp-0x44]
10090389:	a3 78 9c 54 10       	mov    ds:0x10549c78,eax
1009038e:	8d 04 76             	lea    eax,[esi+esi*2]
10090391:	f3 0f 10 4c 85 d0    	movss  xmm1,DWORD PTR [ebp+eax*4-0x30]
10090397:	f3 0f 10 54 85 d4    	movss  xmm2,DWORD PTR [ebp+eax*4-0x2c]
1009039d:	f3 0f 11 05 90 9c 54 	movss  DWORD PTR ds:0x10549c90,xmm0
100903a4:	10 
100903a5:	f3 0f 10 44 85 cc    	movss  xmm0,DWORD PTR [ebp+eax*4-0x34]
100903ab:	c7 05 a4 99 54 10 00 	mov    DWORD PTR ds:0x105499a4,0x0
100903b2:	00 00 00 
100903b5:	f3 0f 11 05 e8 a4 54 	movss  DWORD PTR ds:0x1054a4e8,xmm0
100903bc:	10 
100903bd:	f3 0f 11 0d ec a4 54 	movss  DWORD PTR ds:0x1054a4ec,xmm1
100903c4:	10 
100903c5:	f3 0f 11 15 f0 a4 54 	movss  DWORD PTR ds:0x1054a4f0,xmm2
100903cc:	10 
100903cd:	f3 0f 10 8a 58 0b 00 	movss  xmm1,DWORD PTR [edx+0xb58]
100903d4:	00 
100903d5:	f3 0f 10 92 5c 0b 00 	movss  xmm2,DWORD PTR [edx+0xb5c]
100903dc:	00 
100903dd:	f3 0f 10 82 54 0b 00 	movss  xmm0,DWORD PTR [edx+0xb54]
100903e4:	00 
100903e5:	f3 0f 11 05 f4 a4 54 	movss  DWORD PTR ds:0x1054a4f4,xmm0
100903ec:	10 
100903ed:	f3 0f 11 0d f8 a4 54 	movss  DWORD PTR ds:0x1054a4f8,xmm1
100903f4:	10 
100903f5:	f3 0f 11 15 fc a4 54 	movss  DWORD PTR ds:0x1054a4fc,xmm2
100903fc:	10 
100903fd:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10090404:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
1009040a:	83 c4 08             	add    esp,0x8
1009040d:	c7 05 98 9c 54 10 05 	mov    DWORD PTR ds:0x10549c98,0x5
10090414:	00 00 00 
10090417:	80 7b 10 00          	cmp    BYTE PTR [ebx+0x10],0x0
1009041b:	d9 1d fc a4 54 10    	fstp   DWORD PTR ds:0x1054a4fc
10090421:	c7 05 9c 9c 54 10 64 	mov    DWORD PTR ds:0x10549c9c,0x64
10090428:	00 00 00 
1009042b:	68 a0 99 54 10       	push   0x105499a0
10090430:	6a 00                	push   0x0
10090432:	74 18                	je     0x1009044c
10090434:	f3 0f 10 05 f8 a4 54 	movss  xmm0,DWORD PTR ds:0x1054a4f8
1009043b:	10 
1009043c:	f3 0f 58 05 18 e4 13 	addss  xmm0,DWORD PTR ds:0x1013e418
10090443:	10 
10090444:	f3 0f 11 05 f8 a4 54 	movss  DWORD PTR ds:0x1054a4f8,xmm0
1009044b:	10 
1009044c:	ff 15 fc 26 1b 10    	call   DWORD PTR ds:0x101b26fc
10090452:	83 c4 08             	add    esp,0x8
10090455:	8d 04 76             	lea    eax,[esi+esi*2]
10090458:	80 7b 10 00          	cmp    BYTE PTR [ebx+0x10],0x0
1009045c:	8d 7d cc             	lea    edi,[ebp-0x34]
1009045f:	8d 3c 87             	lea    edi,[edi+eax*4]
10090462:	75 0e                	jne    0x10090472
10090464:	57                   	push   edi
10090465:	e8 16 b7 fb ff       	call   0x1004bb80
1009046a:	83 c4 04             	add    esp,0x4
1009046d:	e9 a0 00 00 00       	jmp    0x10090512
10090472:	a1 54 27 1b 10       	mov    eax,ds:0x101b2754
10090477:	6a 00                	push   0x0
10090479:	8b 80 00 01 00 00    	mov    eax,DWORD PTR [eax+0x100]
1009047f:	ff d0                	call   eax
10090481:	8b 0f                	mov    ecx,DWORD PTR [edi]
10090483:	8b f0                	mov    esi,eax
10090485:	8b 45 b4             	mov    eax,DWORD PTR [ebp-0x4c]
10090488:	89 0e                	mov    DWORD PTR [esi],ecx
1009048a:	8d 3c 40             	lea    edi,[eax+eax*2]
1009048d:	8b 4c bd d0          	mov    ecx,DWORD PTR [ebp+edi*4-0x30]
10090491:	89 4e 04             	mov    DWORD PTR [esi+0x4],ecx
10090494:	8b 44 bd d4          	mov    eax,DWORD PTR [ebp+edi*4-0x2c]
10090498:	89 46 08             	mov    DWORD PTR [esi+0x8],eax
1009049b:	c7 46 0c 00 00 00 43 	mov    DWORD PTR [esi+0xc],0x43000000
100904a2:	66 c7 46 10 e1 60    	mov    WORD PTR [esi+0x10],0x60e1
100904a8:	c6 46 12 00          	mov    BYTE PTR [esi+0x12],0x0
100904ac:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
100904b2:	dc 05 48 98 14 10    	fadd   QWORD PTR ds:0x10149848
100904b8:	6a 00                	push   0x0
100904ba:	d9 5e 14             	fstp   DWORD PTR [esi+0x14]
100904bd:	e8 2e bc fc ff       	call   0x1005c0f0
100904c2:	8b 4c bd cc          	mov    ecx,DWORD PTR [ebp+edi*4-0x34]
100904c6:	8b f0                	mov    esi,eax
100904c8:	f3 0f 10 05 30 98 14 	movss  xmm0,DWORD PTR ds:0x10149830
100904cf:	10 
100904d0:	83 c4 08             	add    esp,0x8
100904d3:	0f 28 4d 80          	movaps xmm1,XMMWORD PTR [ebp-0x80]
100904d7:	0f 14 c8             	unpcklps xmm1,xmm0
100904da:	89 0e                	mov    DWORD PTR [esi],ecx
100904dc:	8b 4c bd d0          	mov    ecx,DWORD PTR [ebp+edi*4-0x30]
100904e0:	89 4e 04             	mov    DWORD PTR [esi+0x4],ecx
100904e3:	8b 4c bd d4          	mov    ecx,DWORD PTR [ebp+edi*4-0x2c]
100904e7:	c7 45 ac 00 00 00 00 	mov    DWORD PTR [ebp-0x54],0x0
100904ee:	8b 45 ac             	mov    eax,DWORD PTR [ebp-0x54]
100904f1:	66 0f d6 4e 10       	movq   QWORD PTR [esi+0x10],xmm1
100904f6:	89 4e 08             	mov    DWORD PTR [esi+0x8],ecx
100904f9:	c7 46 0c 00 00 00 43 	mov    DWORD PTR [esi+0xc],0x43000000
10090500:	89 46 18             	mov    DWORD PTR [esi+0x18],eax
10090503:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
10090509:	dc 05 48 98 14 10    	fadd   QWORD PTR ds:0x10149848
1009050f:	d9 5e 1c             	fstp   DWORD PTR [esi+0x1c]
10090512:	8b 45 b8             	mov    eax,DWORD PTR [ebp-0x48]
10090515:	f3 0f 7e 80 54 0b 00 	movq   xmm0,QWORD PTR [eax+0xb54]
1009051c:	00 
1009051d:	66 0f d6 45 98       	movq   QWORD PTR [ebp-0x68],xmm0
10090522:	8b 80 5c 0b 00 00    	mov    eax,DWORD PTR [eax+0xb5c]
10090528:	89 45 a0             	mov    DWORD PTR [ebp-0x60],eax
1009052b:	8d 85 74 ff ff ff    	lea    eax,[ebp-0x8c]
10090531:	50                   	push   eax
10090532:	8d 85 68 ff ff ff    	lea    eax,[ebp-0x98]
10090538:	50                   	push   eax
10090539:	8d 85 5c ff ff ff    	lea    eax,[ebp-0xa4]
1009053f:	50                   	push   eax
10090540:	8d 45 98             	lea    eax,[ebp-0x68]
10090543:	50                   	push   eax
10090544:	ff 15 68 26 1b 10    	call   DWORD PTR ds:0x101b2668
1009054a:	83 c4 10             	add    esp,0x10
1009054d:	83 3d 78 a4 1b 10 03 	cmp    DWORD PTR ds:0x101ba478,0x3
10090554:	75 68                	jne    0x100905be
10090556:	a1 58 27 1b 10       	mov    eax,ds:0x101b2758
1009055b:	68 fc 96 14 10       	push   0x101496fc
10090560:	8b 40 0c             	mov    eax,DWORD PTR [eax+0xc]
10090563:	ff d0                	call   eax
10090565:	f3 0f 10 0d 34 ef 13 	movss  xmm1,DWORD PTR ds:0x1013ef34
1009056c:	10 
1009056d:	83 c4 04             	add    esp,0x4
10090570:	f3 0f 10 05 80 a4 1b 	movss  xmm0,DWORD PTR ds:0x101ba480
10090577:	10 
10090578:	f3 0f 5e c1          	divss  xmm0,xmm1
1009057c:	6a 01                	push   0x1
1009057e:	50                   	push   eax
1009057f:	51                   	push   ecx
10090580:	8d 45 a4             	lea    eax,[ebp-0x5c]
10090583:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1009058a:	50                   	push   eax
1009058b:	8d 45 d8             	lea    eax,[ebp-0x28]
1009058e:	50                   	push   eax
1009058f:	f3 0f 11 45 a4       	movss  DWORD PTR [ebp-0x5c],xmm0
10090594:	f3 0f 10 05 84 a4 1b 	movss  xmm0,DWORD PTR ds:0x101ba484
1009059b:	10 
1009059c:	f3 0f 5e c1          	divss  xmm0,xmm1
100905a0:	f3 0f 11 45 a8       	movss  DWORD PTR [ebp-0x58],xmm0
100905a5:	f3 0f 10 05 88 a4 1b 	movss  xmm0,DWORD PTR ds:0x101ba488
100905ac:	10 
100905ad:	f3 0f 5e c1          	divss  xmm0,xmm1
100905b1:	f3 0f 11 45 ac       	movss  DWORD PTR [ebp-0x54],xmm0
100905b6:	e8 45 da fb ff       	call   0x1004e000
100905bb:	83 c4 14             	add    esp,0x14
100905be:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100905c1:	5f                   	pop    edi
100905c2:	33 cd                	xor    ecx,ebp
100905c4:	5e                   	pop    esi
100905c5:	e8 f6 3c 02 00       	call   0x100b42c0
100905ca:	8b e5                	mov    esp,ebp
100905cc:	5d                   	pop    ebp
100905cd:	8b e3                	mov    esp,ebx
100905cf:	5b                   	pop    ebx
100905d0:	c2 10 00             	ret    0x10
100905d3:	56                   	push   esi
100905d4:	68 b8 16 15 10       	push   0x101516b8
100905d9:	ff 15 ac 26 1b 10    	call   DWORD PTR ds:0x101b26ac
100905df:	83 c4 08             	add    esp,0x8
100905e2:	6a ff                	push   0xffffffff
100905e4:	e8 eb fa 05 00       	call   0x100f00d4
