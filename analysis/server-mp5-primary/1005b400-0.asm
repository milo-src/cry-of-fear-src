
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005b400 <.text+0x5a400>:
1005b400:	55                   	push   ebp
1005b401:	8b ec                	mov    ebp,esp
1005b403:	83 ec 5c             	sub    esp,0x5c
1005b406:	56                   	push   esi
1005b407:	57                   	push   edi
1005b408:	8b f9                	mov    edi,ecx
1005b40a:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
1005b410:	f3 0f 10 09          	movss  xmm1,DWORD PTR [ecx]
1005b414:	f3 0f 10 87 cc 01 00 	movss  xmm0,DWORD PTR [edi+0x1cc]
1005b41b:	00 
1005b41c:	0f 2f c1             	comiss xmm0,xmm1
1005b41f:	0f 87 35 07 00 00    	ja     0x1005bb5a
1005b425:	83 bf 28 01 00 00 00 	cmp    DWORD PTR [edi+0x128],0x0
1005b42c:	0f 85 28 07 00 00    	jne    0x1005bb5a
1005b432:	83 bf 40 01 00 00 00 	cmp    DWORD PTR [edi+0x140],0x0
1005b439:	0f 85 1b 07 00 00    	jne    0x1005bb5a
1005b43f:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1005b445:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005b448:	83 b8 c4 01 00 00 03 	cmp    DWORD PTR [eax+0x1c4],0x3
1005b44f:	75 56                	jne    0x1005b4a7
1005b451:	0f 2f 8f b0 01 00 00 	comiss xmm1,DWORD PTR [edi+0x1b0]
1005b458:	0f 86 fc 06 00 00    	jbe    0x1005bb5a
1005b45e:	80 bf 78 01 00 00 00 	cmp    BYTE PTR [edi+0x178],0x0
1005b465:	75 10                	jne    0x1005b477
1005b467:	8b 07                	mov    eax,DWORD PTR [edi]
1005b469:	8b cf                	mov    ecx,edi
1005b46b:	6a 00                	push   0x0
1005b46d:	6a 01                	push   0x1
1005b46f:	6a 07                	push   0x7
1005b471:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005b477:	8b 07                	mov    eax,DWORD PTR [edi]
1005b479:	8b cf                	mov    ecx,edi
1005b47b:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
1005b481:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005b486:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005b48a:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005b48d:	f2 0f 58 05 18 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e18
1005b494:	10 
1005b495:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1005b499:	f3 0f 11 87 b0 01 00 	movss  DWORD PTR [edi+0x1b0],xmm0
1005b4a0:	00 
1005b4a1:	5f                   	pop    edi
1005b4a2:	5e                   	pop    esi
1005b4a3:	8b e5                	mov    esp,ebp
1005b4a5:	5d                   	pop    ebp
1005b4a6:	c3                   	ret
1005b4a7:	83 bf e4 01 00 00 00 	cmp    DWORD PTR [edi+0x1e4],0x0
1005b4ae:	7f 3b                	jg     0x1005b4eb
1005b4b0:	83 bf b8 01 00 00 00 	cmp    DWORD PTR [edi+0x1b8],0x0
1005b4b7:	75 10                	jne    0x1005b4c9
1005b4b9:	8b 07                	mov    eax,DWORD PTR [edi]
1005b4bb:	8b cf                	mov    ecx,edi
1005b4bd:	ff 90 c0 01 00 00    	call   DWORD PTR [eax+0x1c0]
1005b4c3:	5f                   	pop    edi
1005b4c4:	5e                   	pop    esi
1005b4c5:	8b e5                	mov    esp,ebp
1005b4c7:	5d                   	pop    ebp
1005b4c8:	c3                   	ret
1005b4c9:	0f 2f 8f b0 01 00 00 	comiss xmm1,DWORD PTR [edi+0x1b0]
1005b4d0:	0f 86 84 06 00 00    	jbe    0x1005bb5a
1005b4d6:	80 bf 78 01 00 00 00 	cmp    BYTE PTR [edi+0x178],0x0
1005b4dd:	8b cf                	mov    ecx,edi
1005b4df:	8b 07                	mov    eax,DWORD PTR [edi]
1005b4e1:	6a 00                	push   0x0
1005b4e3:	6a 01                	push   0x1
1005b4e5:	74 88                	je     0x1005b46f
1005b4e7:	6a 14                	push   0x14
1005b4e9:	eb 86                	jmp    0x1005b471
1005b4eb:	f3 0f 10 49 28       	movss  xmm1,DWORD PTR [ecx+0x28]
1005b4f0:	f3 0f 10 05 70 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab670
1005b4f7:	10 
1005b4f8:	f3 0f 10 79 2c       	movss  xmm7,DWORD PTR [ecx+0x2c]
1005b4fd:	f3 0f 10 59 34       	movss  xmm3,DWORD PTR [ecx+0x34]
1005b502:	f3 0f 10 51 3c       	movss  xmm2,DWORD PTR [ecx+0x3c]
1005b507:	f3 0f 10 71 40       	movss  xmm6,DWORD PTR [ecx+0x40]
1005b50c:	f3 0f 10 69 44       	movss  xmm5,DWORD PTR [ecx+0x44]
1005b511:	f3 0f 10 61 48       	movss  xmm4,DWORD PTR [ecx+0x48]
1005b516:	f3 0f 59 c8          	mulss  xmm1,xmm0
1005b51a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1005b51d:	f3 0f 59 f8          	mulss  xmm7,xmm0
1005b521:	6a 01                	push   0x1
1005b523:	f3 0f 11 4d fc       	movss  DWORD PTR [ebp-0x4],xmm1
1005b528:	f3 0f 10 49 30       	movss  xmm1,DWORD PTR [ecx+0x30]
1005b52d:	f3 0f 59 c8          	mulss  xmm1,xmm0
1005b531:	f3 0f 10 05 28 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f28
1005b538:	10 
1005b539:	f3 0f 59 d8          	mulss  xmm3,xmm0
1005b53d:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
1005b542:	f3 0f 10 49 38       	movss  xmm1,DWORD PTR [ecx+0x38]
1005b547:	f3 0f 59 c8          	mulss  xmm1,xmm0
1005b54b:	f3 0f 59 d0          	mulss  xmm2,xmm0
1005b54f:	f3 0f 10 05 74 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab674
1005b556:	10 
1005b557:	f3 0f 59 e8          	mulss  xmm5,xmm0
1005b55b:	f3 0f 59 e0          	mulss  xmm4,xmm0
1005b55f:	f3 0f 59 f0          	mulss  xmm6,xmm0
1005b563:	f3 0f 58 e9          	addss  xmm5,xmm1
1005b567:	f3 0f 10 05 ec 1e 1a 	movss  xmm0,DWORD PTR ds:0x101a1eec
1005b56e:	10 
1005b56f:	f3 0f 58 e2          	addss  xmm4,xmm2
1005b573:	ff b7 f8 01 00 00    	push   DWORD PTR [edi+0x1f8]
1005b579:	f3 0f 58 f3          	addss  xmm6,xmm3
1005b57d:	f3 0f 58 ef          	addss  xmm5,xmm7
1005b581:	51                   	push   ecx
1005b582:	f3 0f 58 65 f8       	addss  xmm4,DWORD PTR [ebp-0x8]
1005b587:	f3 0f 58 75 fc       	addss  xmm6,DWORD PTR [ebp-0x4]
1005b58c:	f3 0f 11 6d f0       	movss  DWORD PTR [ebp-0x10],xmm5
1005b591:	f3 0f 11 65 f4       	movss  DWORD PTR [ebp-0xc],xmm4
1005b596:	f3 0f 11 75 ec       	movss  DWORD PTR [ebp-0x14],xmm6
1005b59b:	f3 0f 10 49 40       	movss  xmm1,DWORD PTR [ecx+0x40]
1005b5a0:	f3 0f 10 71 44       	movss  xmm6,DWORD PTR [ecx+0x44]
1005b5a5:	f3 0f 10 79 48       	movss  xmm7,DWORD PTR [ecx+0x48]
1005b5aa:	f3 0f 10 59 28       	movss  xmm3,DWORD PTR [ecx+0x28]
1005b5af:	f3 0f 10 51 30       	movss  xmm2,DWORD PTR [ecx+0x30]
1005b5b4:	f3 0f 10 a8 78 01 00 	movss  xmm5,DWORD PTR [eax+0x178]
1005b5bb:	00 
1005b5bc:	f3 0f 10 a0 7c 01 00 	movss  xmm4,DWORD PTR [eax+0x17c]
1005b5c3:	00 
1005b5c4:	f3 0f 58 68 08       	addss  xmm5,DWORD PTR [eax+0x8]
1005b5c9:	f3 0f 58 60 0c       	addss  xmm4,DWORD PTR [eax+0xc]
1005b5ce:	f3 0f 59 c8          	mulss  xmm1,xmm0
1005b5d2:	f3 0f 59 f0          	mulss  xmm6,xmm0
1005b5d6:	f3 0f 59 f8          	mulss  xmm7,xmm0
1005b5da:	f3 0f 10 05 14 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f14
1005b5e1:	10 
1005b5e2:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
1005b5e7:	f3 0f 10 49 2c       	movss  xmm1,DWORD PTR [ecx+0x2c]
1005b5ec:	f3 0f 59 d8          	mulss  xmm3,xmm0
1005b5f0:	f3 0f 59 c8          	mulss  xmm1,xmm0
1005b5f4:	f3 0f 59 d0          	mulss  xmm2,xmm0
1005b5f8:	f3 0f 58 eb          	addss  xmm5,xmm3
1005b5fc:	f3 0f 10 80 80 01 00 	movss  xmm0,DWORD PTR [eax+0x180]
1005b603:	00 
1005b604:	f3 0f 58 e1          	addss  xmm4,xmm1
1005b608:	f3 0f 58 40 10       	addss  xmm0,DWORD PTR [eax+0x10]
1005b60d:	f3 0f 58 6d f8       	addss  xmm5,DWORD PTR [ebp-0x8]
1005b612:	f3 0f 58 e6          	addss  xmm4,xmm6
1005b616:	f3 0f 58 c2          	addss  xmm0,xmm2
1005b61a:	f3 0f 11 6d e0       	movss  DWORD PTR [ebp-0x20],xmm5
1005b61f:	f3 0f 11 65 e4       	movss  DWORD PTR [ebp-0x1c],xmm4
1005b624:	f3 0f 58 c7          	addss  xmm0,xmm7
1005b628:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
1005b62d:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
1005b632:	8d 45 ec             	lea    eax,[ebp-0x14]
1005b635:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1005b63a:	50                   	push   eax
1005b63b:	8d 45 e0             	lea    eax,[ebp-0x20]
1005b63e:	50                   	push   eax
1005b63f:	e8 2c 19 0c 00       	call   0x1011cf70
1005b644:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1005b64a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005b64d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005b653:	6a 00                	push   0x0
1005b655:	ff 35 60 66 22 10    	push   DWORD PTR ds:0x10226660
1005b65b:	6a 08                	push   0x8
1005b65d:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1005b663:	6a 01                	push   0x1
1005b665:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1005b66b:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1005b671:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1005b677:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005b67a:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005b680:	6a 00                	push   0x0
1005b682:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
1005b688:	6a 01                	push   0x1
1005b68a:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1005b690:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1005b693:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005b699:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1005b69f:	50                   	push   eax
1005b6a0:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1005b6a6:	83 c4 40             	add    esp,0x40
1005b6a9:	68 e4 b5 1a 10       	push   0x101ab5e4
1005b6ae:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1005b6b4:	6a 01                	push   0x1
1005b6b6:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1005b6bc:	68 e4 44 1b 10       	push   0x101b44e4
1005b6c1:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1005b6c7:	6a 00                	push   0x0
1005b6c9:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1005b6cf:	83 c4 10             	add    esp,0x10
1005b6d2:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1005b6d8:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1005b6de:	80 b8 ea 21 00 00 00 	cmp    BYTE PTR [eax+0x21ea],0x0
1005b6e5:	75 06                	jne    0x1005b6ed
1005b6e7:	ff 8f e4 01 00 00    	dec    DWORD PTR [edi+0x1e4]
1005b6ed:	8b b0 14 28 00 00    	mov    esi,DWORD PTR [eax+0x2814]
1005b6f3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005b6f6:	83 c0 74             	add    eax,0x74
1005b6f9:	50                   	push   eax
1005b6fa:	e8 21 dc 0b 00       	call   0x10119320
1005b6ff:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1005b705:	8d 55 d4             	lea    edx,[ebp-0x2c]
1005b708:	83 c4 04             	add    esp,0x4
1005b70b:	8b 01                	mov    eax,DWORD PTR [ecx]
1005b70d:	52                   	push   edx
1005b70e:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
1005b714:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005b719:	f3 0f 10 05 28 97 1a 	movss  xmm0,DWORD PTR ds:0x101a9728
1005b720:	10 
1005b721:	f3 0f 10 65 d4       	movss  xmm4,DWORD PTR [ebp-0x2c]
1005b726:	6a 00                	push   0x0
1005b728:	f3 0f 10 48 40       	movss  xmm1,DWORD PTR [eax+0x40]
1005b72d:	f3 0f 10 50 44       	movss  xmm2,DWORD PTR [eax+0x44]
1005b732:	f3 0f 10 58 48       	movss  xmm3,DWORD PTR [eax+0x48]
1005b737:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1005b73d:	f3 0f 59 c8          	mulss  xmm1,xmm0
1005b741:	6a 00                	push   0x0
1005b743:	f3 0f 59 d0          	mulss  xmm2,xmm0
1005b747:	6a 00                	push   0x0
1005b749:	ff b7 68 01 00 00    	push   DWORD PTR [edi+0x168]
1005b74f:	f3 0f 59 d8          	mulss  xmm3,xmm0
1005b753:	f3 0f 58 e1          	addss  xmm4,xmm1
1005b757:	83 ec 08             	sub    esp,0x8
1005b75a:	f3 0f 10 4d d8       	movss  xmm1,DWORD PTR [ebp-0x28]
1005b75f:	f3 0f 10 45 dc       	movss  xmm0,DWORD PTR [ebp-0x24]
1005b764:	f3 0f 58 ca          	addss  xmm1,xmm2
1005b768:	f3 0f 58 c3          	addss  xmm0,xmm3
1005b76c:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1005b773:	00 
1005b774:	f3 0f 11 65 c8       	movss  DWORD PTR [ebp-0x38],xmm4
1005b779:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1005b780:	f3 0f 11 4d cc       	movss  DWORD PTR [ebp-0x34],xmm1
1005b785:	f3 0f 11 45 d0       	movss  DWORD PTR [ebp-0x30],xmm0
1005b78a:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
1005b78d:	8d 45 c8             	lea    eax,[ebp-0x38]
1005b790:	50                   	push   eax
1005b791:	8d 41 08             	lea    eax,[ecx+0x8]
1005b794:	50                   	push   eax
1005b795:	0f b7 05 50 1f 23 10 	movzx  eax,WORD PTR ds:0x10231f50
1005b79c:	51                   	push   ecx
1005b79d:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1005b7a4:	50                   	push   eax
1005b7a5:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1005b7ab:	33 c0                	xor    eax,eax
1005b7ad:	83 fe 01             	cmp    esi,0x1
1005b7b0:	0f 95 c0             	setne  al
1005b7b3:	50                   	push   eax
1005b7b4:	ff 15 34 31 22 10    	call   DWORD PTR ds:0x10223134
1005b7ba:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1005b7c0:	83 c4 30             	add    esp,0x30
1005b7c3:	6a 00                	push   0x0
1005b7c5:	68 e8 45 1b 10       	push   0x101b45e8
1005b7ca:	e8 71 ea 08 00       	call   0x100ea240
1005b7cf:	83 ec 08             	sub    esp,0x8
1005b7d2:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
1005b7d9:	3f 
1005b7da:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1005b7e1:	6a 02                	push   0x2
1005b7e3:	6a fe                	push   0xfffffffe
1005b7e5:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1005b7eb:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1005b7f1:	83 c4 04             	add    esp,0x4
1005b7f4:	66 0f 6e c0          	movd   xmm0,eax
1005b7f8:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1005b7fb:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1005b800:	e8 ab d9 09 00       	call   0x100f91b0
1005b805:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1005b80b:	f3 0f 10 15 80 13 1a 	movss  xmm2,DWORD PTR ds:0x101a1380
1005b812:	10 
1005b813:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005b816:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x4000
1005b81d:	40 00 00 
1005b820:	74 0d                	je     0x1005b82f
1005b822:	f3 0f 10 05 cc 1d 1a 	movss  xmm0,DWORD PTR ds:0x101a1dcc
1005b829:	10 
1005b82a:	0f 28 c8             	movaps xmm1,xmm0
1005b82d:	eb 18                	jmp    0x1005b847
1005b82f:	f3 0f 10 15 24 97 1a 	movss  xmm2,DWORD PTR ds:0x101a9724
1005b836:	10 
1005b837:	f3 0f 10 05 74 e0 1a 	movss  xmm0,DWORD PTR ds:0x101ae074
1005b83e:	10 
1005b83f:	f3 0f 10 0d 6c e0 1a 	movss  xmm1,DWORD PTR ds:0x101ae06c
1005b846:	10 
1005b847:	83 ec 10             	sub    esp,0x10
1005b84a:	83 c0 08             	add    eax,0x8
1005b84d:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
1005b854:	40 
1005b855:	f3 0f 11 4c 24 08    	movss  DWORD PTR [esp+0x8],xmm1
1005b85b:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
1005b861:	f3 0f 11 14 24       	movss  DWORD PTR [esp],xmm2
1005b866:	50                   	push   eax
1005b867:	e8 74 e5 0b 00       	call   0x10119de0
1005b86c:	8b 37                	mov    esi,DWORD PTR [edi]
1005b86e:	83 c4 14             	add    esp,0x14
1005b871:	80 bf 78 01 00 00 00 	cmp    BYTE PTR [edi+0x178],0x0
1005b878:	6a 00                	push   0x0
1005b87a:	6a 01                	push   0x1
1005b87c:	74 04                	je     0x1005b882
1005b87e:	6a 0a                	push   0xa
1005b880:	eb 11                	jmp    0x1005b893
1005b882:	6a 02                	push   0x2
1005b884:	6a 00                	push   0x0
1005b886:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1005b88c:	83 c4 08             	add    esp,0x8
1005b88f:	83 c0 04             	add    eax,0x4
1005b892:	50                   	push   eax
1005b893:	8b cf                	mov    ecx,edi
1005b895:	ff 96 98 01 00 00    	call   DWORD PTR [esi+0x198]
1005b89b:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1005b8a1:	6a 05                	push   0x5
1005b8a3:	e8 a8 71 09 00       	call   0x100f2a50
1005b8a8:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1005b8ae:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005b8b1:	83 88 18 01 00 00 02 	or     DWORD PTR [eax+0x118],0x2
1005b8b8:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1005b8be:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005b8c1:	f3 0f 10 50 74       	movss  xmm2,DWORD PTR [eax+0x74]
1005b8c6:	f3 0f 10 48 6c       	movss  xmm1,DWORD PTR [eax+0x6c]
1005b8cb:	f3 0f 10 40 70       	movss  xmm0,DWORD PTR [eax+0x70]
1005b8d0:	f3 0f 58 50 68       	addss  xmm2,DWORD PTR [eax+0x68]
1005b8d5:	f3 0f 58 48 78       	addss  xmm1,DWORD PTR [eax+0x78]
1005b8da:	f3 0f 58 40 7c       	addss  xmm0,DWORD PTR [eax+0x7c]
1005b8df:	8d 45 bc             	lea    eax,[ebp-0x44]
1005b8e2:	50                   	push   eax
1005b8e3:	f3 0f 11 55 bc       	movss  DWORD PTR [ebp-0x44],xmm2
1005b8e8:	f3 0f 11 4d c0       	movss  DWORD PTR [ebp-0x40],xmm1
1005b8ed:	f3 0f 11 45 c4       	movss  DWORD PTR [ebp-0x3c],xmm0
1005b8f2:	e8 29 da 0b 00       	call   0x10119320
1005b8f7:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1005b8fd:	8d 55 a4             	lea    edx,[ebp-0x5c]
1005b900:	83 c4 04             	add    esp,0x4
1005b903:	8b 01                	mov    eax,DWORD PTR [ecx]
1005b905:	52                   	push   edx
1005b906:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
1005b90c:	51                   	push   ecx
1005b90d:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1005b913:	8d 45 b0             	lea    eax,[ebp-0x50]
1005b916:	c7 04 24 d4 d0 31 3e 	mov    DWORD PTR [esp],0x3e31d0d4
1005b91d:	50                   	push   eax
1005b91e:	e8 7d 45 08 00       	call   0x100dfea0
1005b923:	f3 0f 10 87 98 01 00 	movss  xmm0,DWORD PTR [edi+0x198]
1005b92a:	00 
1005b92b:	f3 0f 58 87 9c 01 00 	addss  xmm0,DWORD PTR [edi+0x19c]
1005b932:	00 
1005b933:	f3 0f 10 0d 50 68 22 	movss  xmm1,DWORD PTR ds:0x10226850
1005b93a:	10 
1005b93b:	f3 0f 11 87 9c 01 00 	movss  DWORD PTR [edi+0x19c],xmm0
1005b942:	00 
1005b943:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005b948:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005b94c:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1005b952:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005b955:	f2 0f 58 05 28 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e28
1005b95c:	10 
1005b95d:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1005b961:	f3 0f 11 87 a0 01 00 	movss  DWORD PTR [edi+0x1a0],xmm0
1005b968:	00 
1005b969:	ff b0 88 22 00 00    	push   DWORD PTR [eax+0x2288]
1005b96f:	ff 70 04             	push   DWORD PTR [eax+0x4]
1005b972:	f3 0f 2c c1          	cvttss2si eax,xmm1
1005b976:	50                   	push   eax
1005b977:	8b 87 8c 01 00 00    	mov    eax,DWORD PTR [edi+0x18c]
1005b97d:	6a 02                	push   0x2
1005b97f:	6a 03                	push   0x3
1005b981:	83 ec 10             	sub    esp,0x10
1005b984:	8b cc                	mov    ecx,esp
1005b986:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x46000000
1005b98d:	46 
1005b98e:	83 ec 0c             	sub    esp,0xc
1005b991:	89 01                	mov    DWORD PTR [ecx],eax
1005b993:	8b 87 90 01 00 00    	mov    eax,DWORD PTR [edi+0x190]
1005b999:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
1005b99c:	8b 87 94 01 00 00    	mov    eax,DWORD PTR [edi+0x194]
1005b9a2:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1005b9a5:	8b c4                	mov    eax,esp
1005b9a7:	f3 0f 10 45 b0       	movss  xmm0,DWORD PTR [ebp-0x50]
1005b9ac:	83 ec 0c             	sub    esp,0xc
1005b9af:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1005b9b3:	f3 0f 10 45 b4       	movss  xmm0,DWORD PTR [ebp-0x4c]
1005b9b8:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1005b9bd:	f3 0f 10 45 b8       	movss  xmm0,DWORD PTR [ebp-0x48]
1005b9c2:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1005b9c7:	8b c4                	mov    eax,esp
1005b9c9:	f3 0f 10 45 a4       	movss  xmm0,DWORD PTR [ebp-0x5c]
1005b9ce:	6a 01                	push   0x1
1005b9d0:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1005b9d4:	f3 0f 10 45 a8       	movss  xmm0,DWORD PTR [ebp-0x58]
1005b9d9:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1005b9de:	f3 0f 10 45 ac       	movss  xmm0,DWORD PTR [ebp-0x54]
1005b9e3:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1005b9e8:	8d 45 bc             	lea    eax,[ebp-0x44]
1005b9eb:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1005b9f1:	50                   	push   eax
1005b9f2:	e8 a9 d2 02 00       	call   0x10088ca0
1005b9f7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005b9fc:	51                   	push   ecx
1005b9fd:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1005ba03:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1005ba0a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005ba0e:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1005ba15:	10 
1005ba16:	f3 0f 11 87 d8 01 00 	movss  DWORD PTR [edi+0x1d8],xmm0
1005ba1d:	00 
1005ba1e:	e8 dd d6 09 00       	call   0x100f9100
1005ba23:	80 bf a5 01 00 00 00 	cmp    BYTE PTR [edi+0x1a5],0x0
1005ba2a:	0f 85 99 00 00 00    	jne    0x1005bac9
1005ba30:	83 bf a8 01 00 00 00 	cmp    DWORD PTR [edi+0x1a8],0x0
1005ba37:	0f 84 8c 00 00 00    	je     0x1005bac9
1005ba3d:	c6 87 a5 01 00 00 01 	mov    BYTE PTR [edi+0x1a5],0x1
1005ba44:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1005ba4a:	8b 01                	mov    eax,DWORD PTR [ecx]
1005ba4c:	ff 50 20             	call   DWORD PTR [eax+0x20]
1005ba4f:	85 c0                	test   eax,eax
1005ba51:	74 43                	je     0x1005ba96
1005ba53:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005ba58:	6a 64                	push   0x64
1005ba5a:	6a 00                	push   0x0
1005ba5c:	83 ec 08             	sub    esp,0x8
1005ba5f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1005ba65:	03 87 a8 01 00 00    	add    eax,DWORD PTR [edi+0x1a8]
1005ba6b:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1005ba72:	3f 
1005ba73:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1005ba7a:	50                   	push   eax
1005ba7b:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1005ba81:	6a 01                	push   0x1
1005ba83:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005ba86:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005ba8c:	e8 5f 0f 0a 00       	call   0x100fc9f0
1005ba91:	83 c4 1c             	add    esp,0x1c
1005ba94:	eb 33                	jmp    0x1005bac9
1005ba96:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1005ba9c:	6a 01                	push   0x1
1005ba9e:	51                   	push   ecx
1005ba9f:	83 ec 0c             	sub    esp,0xc
1005baa2:	8b 01                	mov    eax,DWORD PTR [ecx]
1005baa4:	54                   	push   esp
1005baa5:	ff 90 04 01 00 00    	call   DWORD PTR [eax+0x104]
1005baab:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005bab0:	6a 01                	push   0x1
1005bab2:	6a 01                	push   0x1
1005bab4:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1005baba:	03 87 a8 01 00 00    	add    eax,DWORD PTR [edi+0x1a8]
1005bac0:	50                   	push   eax
1005bac1:	e8 7a af 0b 00       	call   0x10116a40
1005bac6:	83 c4 20             	add    esp,0x20
1005bac9:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1005bacf:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
1005bad6:	10 
1005bad7:	c7 80 98 22 00 00 01 	mov    DWORD PTR [eax+0x2298],0x1
1005bade:	00 00 00 
1005bae1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005bae6:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005baea:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1005baf0:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005baf3:	f2 0f 58 05 10 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e10
1005bafa:	10 
1005bafb:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1005baff:	f3 0f 11 80 a0 22 00 	movss  DWORD PTR [eax+0x22a0],xmm0
1005bb06:	00 
1005bb07:	83 bf e4 01 00 00 00 	cmp    DWORD PTR [edi+0x1e4],0x0
1005bb0e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005bb13:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005bb17:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005bb1a:	f2 0f 58 05 a0 ec 1a 	addsd  xmm0,QWORD PTR ds:0x101aeca0
1005bb21:	10 
1005bb22:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1005bb26:	f3 0f 11 87 cc 01 00 	movss  DWORD PTR [edi+0x1cc],xmm0
1005bb2d:	00 
1005bb2e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005bb33:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005bb37:	f3 0f 58 c1          	addss  xmm0,xmm1
1005bb3b:	f3 0f 11 87 d0 01 00 	movss  DWORD PTR [edi+0x1d0],xmm0
1005bb42:	00 
1005bb43:	7f 15                	jg     0x1005bb5a
1005bb45:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005bb4a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005bb4e:	f3 0f 58 c1          	addss  xmm0,xmm1
1005bb52:	f3 0f 11 87 cc 01 00 	movss  DWORD PTR [edi+0x1cc],xmm0
1005bb59:	00 
1005bb5a:	5f                   	pop    edi
1005bb5b:	5e                   	pop    esi
1005bb5c:	8b e5                	mov    esp,ebp
1005bb5e:	5d                   	pop    ebp
1005bb5f:	c3                   	ret
