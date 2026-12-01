
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b8310 <.text+0xb7310>:
100b8310:	55                   	push   ebp
100b8311:	8b ec                	mov    ebp,esp
100b8313:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b8318:	83 ec 38             	sub    esp,0x38
100b831b:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b8321:	53                   	push   ebx
100b8322:	57                   	push   edi
100b8323:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
100b8326:	8b f9                	mov    edi,ecx
100b8328:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
100b832b:	03 82 d4 01 00 00    	add    eax,DWORD PTR [edx+0x1d4]
100b8331:	50                   	push   eax
100b8332:	6a 00                	push   0x0
100b8334:	e8 c7 01 06 00       	call   0x10118500
100b8339:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
100b833f:	8b d8                	mov    ebx,eax
100b8341:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
100b8344:	8d 45 ec             	lea    eax,[ebp-0x14]
100b8347:	8b 89 98 00 00 00    	mov    ecx,DWORD PTR [ecx+0x98]
100b834d:	03 8a d8 01 00 00    	add    ecx,DWORD PTR [edx+0x1d8]
100b8353:	51                   	push   ecx
100b8354:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
100b8357:	57                   	push   edi
100b8358:	50                   	push   eax
100b8359:	e8 e2 fe ff ff       	call   0x100b8240
100b835e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100b8361:	83 c4 1c             	add    esp,0x1c
100b8364:	8b 80 88 01 00 00    	mov    eax,DWORD PTR [eax+0x188]
100b836a:	48                   	dec    eax
100b836b:	83 f8 08             	cmp    eax,0x8
100b836e:	0f 87 ad 03 00 00    	ja     0x100b8721
100b8374:	ff 24 85 5c 87 0b 10 	jmp    DWORD PTR [eax*4+0x100b875c]
100b837b:	8b 03                	mov    eax,DWORD PTR [ebx]
100b837d:	8d 4d c8             	lea    ecx,[ebp-0x38]
100b8380:	51                   	push   ecx
100b8381:	8b cb                	mov    ecx,ebx
100b8383:	ff 90 00 01 00 00    	call   DWORD PTR [eax+0x100]
100b8389:	5f                   	pop    edi
100b838a:	5b                   	pop    ebx
100b838b:	f3 0f 10 10          	movss  xmm2,DWORD PTR [eax]
100b838f:	f3 0f 10 48 04       	movss  xmm1,DWORD PTR [eax+0x4]
100b8394:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
100b8399:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100b839c:	f3 0f 58 55 ec       	addss  xmm2,DWORD PTR [ebp-0x14]
100b83a1:	f3 0f 58 4d f0       	addss  xmm1,DWORD PTR [ebp-0x10]
100b83a6:	f3 0f 58 45 f4       	addss  xmm0,DWORD PTR [ebp-0xc]
100b83ab:	f3 0f 11 10          	movss  DWORD PTR [eax],xmm2
100b83af:	f3 0f 11 48 04       	movss  DWORD PTR [eax+0x4],xmm1
100b83b4:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100b83b9:	8b e5                	mov    esp,ebp
100b83bb:	5d                   	pop    ebp
100b83bc:	c2 08 00             	ret    0x8
100b83bf:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100b83c2:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100b83c5:	5f                   	pop    edi
100b83c6:	5b                   	pop    ebx
100b83c7:	f3 0f 10 89 e8 00 00 	movss  xmm1,DWORD PTR [ecx+0xe8]
100b83ce:	00 
100b83cf:	f3 0f 58 89 dc 00 00 	addss  xmm1,DWORD PTR [ecx+0xdc]
100b83d6:	00 
100b83d7:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
100b83dc:	f3 0f 58 45 ec       	addss  xmm0,DWORD PTR [ebp-0x14]
100b83e1:	f3 0f 59 0d d8 1d 1a 	mulss  xmm1,DWORD PTR ds:0x101a1dd8
100b83e8:	10 
100b83e9:	f3 0f 58 c8          	addss  xmm1,xmm0
100b83ed:	f3 0f 10 41 0c       	movss  xmm0,DWORD PTR [ecx+0xc]
100b83f2:	f3 0f 58 45 f0       	addss  xmm0,DWORD PTR [ebp-0x10]
100b83f7:	f3 0f 11 08          	movss  DWORD PTR [eax],xmm1
100b83fb:	f3 0f 10 89 ec 00 00 	movss  xmm1,DWORD PTR [ecx+0xec]
100b8402:	00 
100b8403:	f3 0f 58 89 e0 00 00 	addss  xmm1,DWORD PTR [ecx+0xe0]
100b840a:	00 
100b840b:	f3 0f 59 0d d8 1d 1a 	mulss  xmm1,DWORD PTR ds:0x101a1dd8
100b8412:	10 
100b8413:	f3 0f 58 c8          	addss  xmm1,xmm0
100b8417:	f3 0f 10 41 10       	movss  xmm0,DWORD PTR [ecx+0x10]
100b841c:	f3 0f 58 45 f4       	addss  xmm0,DWORD PTR [ebp-0xc]
100b8421:	f3 0f 11 48 04       	movss  DWORD PTR [eax+0x4],xmm1
100b8426:	f3 0f 58 81 f0 00 00 	addss  xmm0,DWORD PTR [ecx+0xf0]
100b842d:	00 
100b842e:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100b8433:	8b e5                	mov    esp,ebp
100b8435:	5d                   	pop    ebp
100b8436:	c2 08 00             	ret    0x8
100b8439:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100b843c:	f3 0f 10 15 d8 1d 1a 	movss  xmm2,DWORD PTR ds:0x101a1dd8
100b8443:	10 
100b8444:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100b8447:	5f                   	pop    edi
100b8448:	f3 0f 10 89 e8 00 00 	movss  xmm1,DWORD PTR [ecx+0xe8]
100b844f:	00 
100b8450:	f3 0f 58 89 dc 00 00 	addss  xmm1,DWORD PTR [ecx+0xdc]
100b8457:	00 
100b8458:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
100b845d:	f3 0f 58 45 ec       	addss  xmm0,DWORD PTR [ebp-0x14]
100b8462:	5b                   	pop    ebx
100b8463:	f3 0f 59 ca          	mulss  xmm1,xmm2
100b8467:	f3 0f 58 c8          	addss  xmm1,xmm0
100b846b:	f3 0f 10 41 0c       	movss  xmm0,DWORD PTR [ecx+0xc]
100b8470:	f3 0f 58 45 f0       	addss  xmm0,DWORD PTR [ebp-0x10]
100b8475:	f3 0f 11 08          	movss  DWORD PTR [eax],xmm1
100b8479:	f3 0f 10 89 ec 00 00 	movss  xmm1,DWORD PTR [ecx+0xec]
100b8480:	00 
100b8481:	f3 0f 58 89 e0 00 00 	addss  xmm1,DWORD PTR [ecx+0xe0]
100b8488:	00 
100b8489:	f3 0f 59 ca          	mulss  xmm1,xmm2
100b848d:	f3 0f 58 c8          	addss  xmm1,xmm0
100b8491:	f3 0f 10 41 10       	movss  xmm0,DWORD PTR [ecx+0x10]
100b8496:	f3 0f 58 45 f4       	addss  xmm0,DWORD PTR [ebp-0xc]
100b849b:	f3 0f 11 48 04       	movss  DWORD PTR [eax+0x4],xmm1
100b84a0:	f3 0f 10 89 f0 00 00 	movss  xmm1,DWORD PTR [ecx+0xf0]
100b84a7:	00 
100b84a8:	f3 0f 58 89 e4 00 00 	addss  xmm1,DWORD PTR [ecx+0xe4]
100b84af:	00 
100b84b0:	f3 0f 59 ca          	mulss  xmm1,xmm2
100b84b4:	f3 0f 58 c8          	addss  xmm1,xmm0
100b84b8:	f3 0f 11 48 08       	movss  DWORD PTR [eax+0x8],xmm1
100b84bd:	8b e5                	mov    esp,ebp
100b84bf:	5d                   	pop    ebp
100b84c0:	c2 08 00             	ret    0x8
100b84c3:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100b84c6:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100b84c9:	5f                   	pop    edi
100b84ca:	5b                   	pop    ebx
100b84cb:	f3 0f 10 89 e8 00 00 	movss  xmm1,DWORD PTR [ecx+0xe8]
100b84d2:	00 
100b84d3:	f3 0f 58 89 dc 00 00 	addss  xmm1,DWORD PTR [ecx+0xdc]
100b84da:	00 
100b84db:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
100b84e0:	f3 0f 58 45 ec       	addss  xmm0,DWORD PTR [ebp-0x14]
100b84e5:	f3 0f 59 0d d8 1d 1a 	mulss  xmm1,DWORD PTR ds:0x101a1dd8
100b84ec:	10 
100b84ed:	f3 0f 58 c8          	addss  xmm1,xmm0
100b84f1:	f3 0f 10 41 0c       	movss  xmm0,DWORD PTR [ecx+0xc]
100b84f6:	f3 0f 58 45 f0       	addss  xmm0,DWORD PTR [ebp-0x10]
100b84fb:	f3 0f 11 08          	movss  DWORD PTR [eax],xmm1
100b84ff:	f3 0f 10 89 ec 00 00 	movss  xmm1,DWORD PTR [ecx+0xec]
100b8506:	00 
100b8507:	f3 0f 58 89 e0 00 00 	addss  xmm1,DWORD PTR [ecx+0xe0]
100b850e:	00 
100b850f:	f3 0f 59 0d d8 1d 1a 	mulss  xmm1,DWORD PTR ds:0x101a1dd8
100b8516:	10 
100b8517:	f3 0f 58 c8          	addss  xmm1,xmm0
100b851b:	f3 0f 10 41 10       	movss  xmm0,DWORD PTR [ecx+0x10]
100b8520:	f3 0f 58 45 f4       	addss  xmm0,DWORD PTR [ebp-0xc]
100b8525:	f3 0f 11 48 04       	movss  DWORD PTR [eax+0x4],xmm1
100b852a:	f3 0f 58 81 e4 00 00 	addss  xmm0,DWORD PTR [ecx+0xe4]
100b8531:	00 
100b8532:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100b8537:	8b e5                	mov    esp,ebp
100b8539:	5d                   	pop    ebp
100b853a:	c2 08 00             	ret    0x8
100b853d:	8d 45 d4             	lea    eax,[ebp-0x2c]
100b8540:	8b cb                	mov    ecx,ebx
100b8542:	50                   	push   eax
100b8543:	8d 45 e0             	lea    eax,[ebp-0x20]
100b8546:	50                   	push   eax
100b8547:	6a 00                	push   0x0
100b8549:	e8 72 62 f5 ff       	call   0x1000e7c0
100b854e:	f3 0f 10 45 e0       	movss  xmm0,DWORD PTR [ebp-0x20]
100b8553:	f3 0f 58 45 ec       	addss  xmm0,DWORD PTR [ebp-0x14]
100b8558:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100b855b:	5f                   	pop    edi
100b855c:	5b                   	pop    ebx
100b855d:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100b8561:	f3 0f 10 45 e4       	movss  xmm0,DWORD PTR [ebp-0x1c]
100b8566:	f3 0f 58 45 f0       	addss  xmm0,DWORD PTR [ebp-0x10]
100b856b:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100b8570:	f3 0f 10 45 e8       	movss  xmm0,DWORD PTR [ebp-0x18]
100b8575:	f3 0f 58 45 f4       	addss  xmm0,DWORD PTR [ebp-0xc]
100b857a:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100b857f:	8b e5                	mov    esp,ebp
100b8581:	5d                   	pop    ebp
100b8582:	c2 08 00             	ret    0x8
100b8585:	8d 45 d4             	lea    eax,[ebp-0x2c]
100b8588:	8b cb                	mov    ecx,ebx
100b858a:	50                   	push   eax
100b858b:	8d 45 e0             	lea    eax,[ebp-0x20]
100b858e:	50                   	push   eax
100b858f:	6a 01                	push   0x1
100b8591:	e8 2a 62 f5 ff       	call   0x1000e7c0
100b8596:	f3 0f 10 45 e0       	movss  xmm0,DWORD PTR [ebp-0x20]
100b859b:	f3 0f 58 45 ec       	addss  xmm0,DWORD PTR [ebp-0x14]
100b85a0:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100b85a3:	5f                   	pop    edi
100b85a4:	5b                   	pop    ebx
100b85a5:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100b85a9:	f3 0f 10 45 e4       	movss  xmm0,DWORD PTR [ebp-0x1c]
100b85ae:	f3 0f 58 45 f0       	addss  xmm0,DWORD PTR [ebp-0x10]
100b85b3:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100b85b8:	f3 0f 10 45 e8       	movss  xmm0,DWORD PTR [ebp-0x18]
100b85bd:	f3 0f 58 45 f4       	addss  xmm0,DWORD PTR [ebp-0xc]
100b85c2:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100b85c7:	8b e5                	mov    esp,ebp
100b85c9:	5d                   	pop    ebp
100b85ca:	c2 08 00             	ret    0x8
100b85cd:	8d 45 d4             	lea    eax,[ebp-0x2c]
100b85d0:	8b cb                	mov    ecx,ebx
100b85d2:	50                   	push   eax
100b85d3:	8d 45 e0             	lea    eax,[ebp-0x20]
100b85d6:	50                   	push   eax
100b85d7:	6a 02                	push   0x2
100b85d9:	e8 e2 61 f5 ff       	call   0x1000e7c0
100b85de:	f3 0f 10 45 e0       	movss  xmm0,DWORD PTR [ebp-0x20]
100b85e3:	f3 0f 58 45 ec       	addss  xmm0,DWORD PTR [ebp-0x14]
100b85e8:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100b85eb:	5f                   	pop    edi
100b85ec:	5b                   	pop    ebx
100b85ed:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100b85f1:	f3 0f 10 45 e4       	movss  xmm0,DWORD PTR [ebp-0x1c]
100b85f6:	f3 0f 58 45 f0       	addss  xmm0,DWORD PTR [ebp-0x10]
100b85fb:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100b8600:	f3 0f 10 45 e8       	movss  xmm0,DWORD PTR [ebp-0x18]
100b8605:	f3 0f 58 45 f4       	addss  xmm0,DWORD PTR [ebp-0xc]
100b860a:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100b860f:	8b e5                	mov    esp,ebp
100b8611:	5d                   	pop    ebp
100b8612:	c2 08 00             	ret    0x8
100b8615:	8d 45 d4             	lea    eax,[ebp-0x2c]
100b8618:	8b cb                	mov    ecx,ebx
100b861a:	50                   	push   eax
100b861b:	8d 45 e0             	lea    eax,[ebp-0x20]
100b861e:	50                   	push   eax
100b861f:	6a 03                	push   0x3
100b8621:	e8 9a 61 f5 ff       	call   0x1000e7c0
100b8626:	f3 0f 10 45 e0       	movss  xmm0,DWORD PTR [ebp-0x20]
100b862b:	f3 0f 58 45 ec       	addss  xmm0,DWORD PTR [ebp-0x14]
100b8630:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100b8633:	5f                   	pop    edi
100b8634:	5b                   	pop    ebx
100b8635:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100b8639:	f3 0f 10 45 e4       	movss  xmm0,DWORD PTR [ebp-0x1c]
100b863e:	f3 0f 58 45 f0       	addss  xmm0,DWORD PTR [ebp-0x10]
100b8643:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100b8648:	f3 0f 10 45 e8       	movss  xmm0,DWORD PTR [ebp-0x18]
100b864d:	f3 0f 58 45 f4       	addss  xmm0,DWORD PTR [ebp-0xc]
100b8652:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100b8657:	8b e5                	mov    esp,ebp
100b8659:	5d                   	pop    ebp
100b865a:	c2 08 00             	ret    0x8
100b865d:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100b8660:	83 ec 08             	sub    esp,0x8
100b8663:	f3 0f 10 80 e8 00 00 	movss  xmm0,DWORD PTR [eax+0xe8]
100b866a:	00 
100b866b:	f3 0f 10 88 dc 00 00 	movss  xmm1,DWORD PTR [eax+0xdc]
100b8672:	00 
100b8673:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
100b8679:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
100b867e:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100b8684:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100b8687:	d9 5d 0c             	fstp   DWORD PTR [ebp+0xc]
100b868a:	f3 0f 10 80 ec 00 00 	movss  xmm0,DWORD PTR [eax+0xec]
100b8691:	00 
100b8692:	f3 0f 10 88 e0 00 00 	movss  xmm1,DWORD PTR [eax+0xe0]
100b8699:	00 
100b869a:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
100b86a0:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
100b86a5:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100b86ab:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100b86ae:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
100b86b1:	f3 0f 10 80 f0 00 00 	movss  xmm0,DWORD PTR [eax+0xf0]
100b86b8:	00 
100b86b9:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
100b86bf:	f3 0f 10 80 e4 00 00 	movss  xmm0,DWORD PTR [eax+0xe4]
100b86c6:	00 
100b86c7:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100b86cc:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100b86d2:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100b86d5:	83 c4 08             	add    esp,0x8
100b86d8:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100b86db:	d9 5d f8             	fstp   DWORD PTR [ebp-0x8]
100b86de:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
100b86e3:	f3 0f 58 45 ec       	addss  xmm0,DWORD PTR [ebp-0x14]
100b86e8:	5f                   	pop    edi
100b86e9:	5b                   	pop    ebx
100b86ea:	f3 0f 58 45 0c       	addss  xmm0,DWORD PTR [ebp+0xc]
100b86ef:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100b86f3:	f3 0f 10 41 0c       	movss  xmm0,DWORD PTR [ecx+0xc]
100b86f8:	f3 0f 58 45 f0       	addss  xmm0,DWORD PTR [ebp-0x10]
100b86fd:	f3 0f 58 45 fc       	addss  xmm0,DWORD PTR [ebp-0x4]
100b8702:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100b8707:	f3 0f 10 41 10       	movss  xmm0,DWORD PTR [ecx+0x10]
100b870c:	f3 0f 58 45 f4       	addss  xmm0,DWORD PTR [ebp-0xc]
100b8711:	f3 0f 58 45 f8       	addss  xmm0,DWORD PTR [ebp-0x8]
100b8716:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100b871b:	8b e5                	mov    esp,ebp
100b871d:	5d                   	pop    ebp
100b871e:	c2 08 00             	ret    0x8
100b8721:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100b8724:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100b8727:	5f                   	pop    edi
100b8728:	5b                   	pop    ebx
100b8729:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
100b872e:	f3 0f 58 45 ec       	addss  xmm0,DWORD PTR [ebp-0x14]
100b8733:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100b8737:	f3 0f 10 41 0c       	movss  xmm0,DWORD PTR [ecx+0xc]
100b873c:	f3 0f 58 45 f0       	addss  xmm0,DWORD PTR [ebp-0x10]
100b8741:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100b8746:	f3 0f 10 41 10       	movss  xmm0,DWORD PTR [ecx+0x10]
100b874b:	f3 0f 58 45 f4       	addss  xmm0,DWORD PTR [ebp-0xc]
100b8750:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100b8755:	8b e5                	mov    esp,ebp
100b8757:	5d                   	pop    ebp
100b8758:	c2 08 00             	ret    0x8
