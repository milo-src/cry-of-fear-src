
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1006d3e0 <.text+0x6c3e0>:
1006d3e0:	55                   	push   ebp
1006d3e1:	8b ec                	mov    ebp,esp
1006d3e3:	83 e4 f8             	and    esp,0xfffffff8
1006d3e6:	83 ec 18             	sub    esp,0x18
1006d3e9:	56                   	push   esi
1006d3ea:	8b f1                	mov    esi,ecx
1006d3ec:	57                   	push   edi
1006d3ed:	83 be c8 01 00 00 00 	cmp    DWORD PTR [esi+0x1c8],0x0
1006d3f4:	74 2e                	je     0x1006d424
1006d3f6:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006d3fc:	f6 80 b0 22 00 00 01 	test   BYTE PTR [eax+0x22b0],0x1
1006d403:	74 1f                	je     0x1006d424
1006d405:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006d408:	83 b8 4c 02 00 00 00 	cmp    DWORD PTR [eax+0x24c],0x0
1006d40f:	75 13                	jne    0x1006d424
1006d411:	83 be e4 01 00 00 01 	cmp    DWORD PTR [esi+0x1e4],0x1
1006d418:	7c 0a                	jl     0x1006d424
1006d41a:	c7 80 4c 02 00 00 01 	mov    DWORD PTR [eax+0x24c],0x1
1006d421:	00 00 00 
1006d424:	83 be 40 01 00 00 02 	cmp    DWORD PTR [esi+0x140],0x2
1006d42b:	0f 85 23 01 00 00    	jne    0x1006d554
1006d431:	6a 00                	push   0x0
1006d433:	68 80 00 00 00       	push   0x80
1006d438:	83 ec 08             	sub    esp,0x8
1006d43b:	c7 44 24 20 00 00 00 	mov    DWORD PTR [esp+0x20],0x0
1006d442:	00 
1006d443:	8d 44 24 20          	lea    eax,[esp+0x20]
1006d447:	c7 44 24 24 00 00 00 	mov    DWORD PTR [esp+0x24],0x0
1006d44e:	00 
1006d44f:	c7 44 24 28 00 00 00 	mov    DWORD PTR [esp+0x28],0x0
1006d456:	00 
1006d457:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x3f000000
1006d45e:	3f 
1006d45f:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
1006d466:	50                   	push   eax
1006d467:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
1006d46d:	e8 8e c7 0a 00       	call   0x10119c00
1006d472:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006d478:	83 c4 18             	add    esp,0x18
1006d47b:	f7 80 b0 22 00 00 01 	test   DWORD PTR [eax+0x22b0],0x801
1006d482:	08 00 00 
1006d485:	0f 84 b1 00 00 00    	je     0x1006d53c
1006d48b:	ff 86 48 01 00 00    	inc    DWORD PTR [esi+0x148]
1006d491:	83 ec 08             	sub    esp,0x8
1006d494:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x40000000
1006d49b:	40 
1006d49c:	c7 04 24 9a 99 19 3e 	mov    DWORD PTR [esp],0x3e19999a
1006d4a3:	6a 09                	push   0x9
1006d4a5:	6a 05                	push   0x5
1006d4a7:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1006d4ad:	83 c4 04             	add    esp,0x4
1006d4b0:	66 0f 6e c0          	movd   xmm0,eax
1006d4b4:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1006d4b7:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1006d4bc:	6a 09                	push   0x9
1006d4be:	6a 05                	push   0x5
1006d4c0:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1006d4c6:	83 c4 04             	add    esp,0x4
1006d4c9:	66 0f 6e c0          	movd   xmm0,eax
1006d4cd:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006d4d3:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1006d4d6:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006d4d9:	83 c0 08             	add    eax,0x8
1006d4dc:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1006d4e1:	50                   	push   eax
1006d4e2:	e8 f9 c8 0a 00       	call   0x10119de0
1006d4e7:	6a 02                	push   0x2
1006d4e9:	6a 00                	push   0x0
1006d4eb:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1006d4f1:	83 c4 1c             	add    esp,0x1c
1006d4f4:	83 f8 02             	cmp    eax,0x2
1006d4f7:	75 43                	jne    0x1006d53c
1006d4f9:	6a 0f                	push   0xf
1006d4fb:	6a 00                	push   0x0
1006d4fd:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1006d503:	83 c4 08             	add    esp,0x8
1006d506:	83 c0 5a             	add    eax,0x5a
1006d509:	50                   	push   eax
1006d50a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006d510:	6a 00                	push   0x0
1006d512:	83 ec 08             	sub    esp,0x8
1006d515:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006d518:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1006d51f:	3f 
1006d520:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1006d527:	68 30 8b 1a 10       	push   0x101a8b30
1006d52c:	6a 00                	push   0x0
1006d52e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006d534:	e8 b7 f4 08 00       	call   0x100fc9f0
1006d539:	83 c4 1c             	add    esp,0x1c
1006d53c:	8b 86 48 01 00 00    	mov    eax,DWORD PTR [esi+0x148]
1006d542:	3b 86 44 01 00 00    	cmp    eax,DWORD PTR [esi+0x144]
1006d548:	7c 0a                	jl     0x1006d554
1006d54a:	8b 06                	mov    eax,DWORD PTR [esi]
1006d54c:	8b ce                	mov    ecx,esi
1006d54e:	ff 90 7c 01 00 00    	call   DWORD PTR [eax+0x17c]
1006d554:	83 be 40 01 00 00 01 	cmp    DWORD PTR [esi+0x140],0x1
1006d55b:	0f 85 bd 00 00 00    	jne    0x1006d61e
1006d561:	8b 8e 28 01 00 00    	mov    ecx,DWORD PTR [esi+0x128]
1006d567:	85 c9                	test   ecx,ecx
1006d569:	0f 84 85 00 00 00    	je     0x1006d5f4
1006d56f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006d574:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006d578:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1006d57f:	76 73                	jbe    0x1006d5f4
1006d581:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006d584:	6a 00                	push   0x0
1006d586:	6a 01                	push   0x1
1006d588:	6a 0a                	push   0xa
1006d58a:	8b ce                	mov    ecx,esi
1006d58c:	f2 0f 58 05 00 99 1a 	addsd  xmm0,QWORD PTR ds:0x101a9900
1006d593:	10 
1006d594:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1006d598:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1006d59f:	00 
1006d5a0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006d5a5:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006d5a9:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006d5ac:	f2 0f 58 05 28 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e28
1006d5b3:	10 
1006d5b4:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1006d5b8:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1006d5bf:	00 
1006d5c0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006d5c5:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006d5c9:	8b 06                	mov    eax,DWORD PTR [esi]
1006d5cb:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006d5ce:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1006d5d5:	00 00 00 
1006d5d8:	f2 0f 58 05 00 99 1a 	addsd  xmm0,QWORD PTR ds:0x101a9900
1006d5df:	10 
1006d5e0:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1006d5e4:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
1006d5eb:	00 
1006d5ec:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006d5f2:	eb 2a                	jmp    0x1006d61e
1006d5f4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006d5f9:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006d5fd:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1006d604:	76 18                	jbe    0x1006d61e
1006d606:	85 c9                	test   ecx,ecx
1006d608:	75 14                	jne    0x1006d61e
1006d60a:	8b 06                	mov    eax,DWORD PTR [esi]
1006d60c:	8b ce                	mov    ecx,esi
1006d60e:	c7 86 40 01 00 00 02 	mov    DWORD PTR [esi+0x140],0x2
1006d615:	00 00 00 
1006d618:	ff 90 78 01 00 00    	call   DWORD PTR [eax+0x178]
1006d61e:	80 be a4 01 00 00 00 	cmp    BYTE PTR [esi+0x1a4],0x0
1006d625:	0f 84 94 00 00 00    	je     0x1006d6bf
1006d62b:	83 be c8 01 00 00 00 	cmp    DWORD PTR [esi+0x1c8],0x0
1006d632:	0f 85 87 00 00 00    	jne    0x1006d6bf
1006d638:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1006d63e:	80 b9 e8 1e 00 00 00 	cmp    BYTE PTR [ecx+0x1ee8],0x0
1006d645:	75 78                	jne    0x1006d6bf
1006d647:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006d64c:	f3 0f 10 81 e4 1e 00 	movss  xmm0,DWORD PTR [ecx+0x1ee4]
1006d653:	00 
1006d654:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1006d658:	0f 2f c1             	comiss xmm0,xmm1
1006d65b:	77 62                	ja     0x1006d6bf
1006d65d:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1006d664:	00 
1006d665:	0f 2f c1             	comiss xmm0,xmm1
1006d668:	77 55                	ja     0x1006d6bf
1006d66a:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1006d671:	00 
1006d672:	0f 2f c1             	comiss xmm0,xmm1
1006d675:	77 48                	ja     0x1006d6bf
1006d677:	f3 0f 10 86 d4 01 00 	movss  xmm0,DWORD PTR [esi+0x1d4]
1006d67e:	00 
1006d67f:	0f 2f c1             	comiss xmm0,xmm1
1006d682:	77 3b                	ja     0x1006d6bf
1006d684:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1006d68b:	75 32                	jne    0x1006d6bf
1006d68d:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1006d694:	75 29                	jne    0x1006d6bf
1006d696:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1006d69d:	8b ce                	mov    ecx,esi
1006d69f:	8b 06                	mov    eax,DWORD PTR [esi]
1006d6a1:	74 0f                	je     0x1006d6b2
1006d6a3:	c6 86 78 01 00 00 00 	mov    BYTE PTR [esi+0x178],0x0
1006d6aa:	ff 90 30 01 00 00    	call   DWORD PTR [eax+0x130]
1006d6b0:	eb 0d                	jmp    0x1006d6bf
1006d6b2:	c6 86 a4 01 00 00 00 	mov    BYTE PTR [esi+0x1a4],0x0
1006d6b9:	ff 90 c0 01 00 00    	call   DWORD PTR [eax+0x1c0]
1006d6bf:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006d6c4:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006d6c8:	0f 2f 86 d8 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1d8]
1006d6cf:	f2 0f 10 05 48 1e 1a 	movsd  xmm0,QWORD PTR ds:0x101a1e48
1006d6d6:	10 
1006d6d7:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
1006d6dd:	0f 86 74 01 00 00    	jbe    0x1006d857
1006d6e3:	83 be c8 01 00 00 00 	cmp    DWORD PTR [esi+0x1c8],0x0
1006d6ea:	0f 84 67 01 00 00    	je     0x1006d857
1006d6f0:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1006d6f3:	83 b9 4c 02 00 00 00 	cmp    DWORD PTR [ecx+0x24c],0x0
1006d6fa:	0f 85 a3 00 00 00    	jne    0x1006d7a3
1006d700:	83 be e4 01 00 00 05 	cmp    DWORD PTR [esi+0x1e4],0x5
1006d707:	8b 96 60 01 00 00    	mov    edx,DWORD PTR [esi+0x160]
1006d70d:	74 1f                	je     0x1006d72e
1006d70f:	8b 86 dc 01 00 00    	mov    eax,DWORD PTR [esi+0x1dc]
1006d715:	83 bc 82 40 25 00 00 	cmp    DWORD PTR [edx+eax*4+0x2540],0x0
1006d71c:	00 
1006d71d:	74 0f                	je     0x1006d72e
1006d71f:	8b 06                	mov    eax,DWORD PTR [esi]
1006d721:	8b ce                	mov    ecx,esi
1006d723:	ff 90 c0 01 00 00    	call   DWORD PTR [eax+0x1c0]
1006d729:	e9 29 01 00 00       	jmp    0x1006d857
1006d72e:	83 b9 48 02 00 00 00 	cmp    DWORD PTR [ecx+0x248],0x0
1006d735:	6a 00                	push   0x0
1006d737:	74 2e                	je     0x1006d767
1006d739:	8b 06                	mov    eax,DWORD PTR [esi]
1006d73b:	8b ce                	mov    ecx,esi
1006d73d:	6a 01                	push   0x1
1006d73f:	6a 05                	push   0x5
1006d741:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006d747:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006d74c:	6a 00                	push   0x0
1006d74e:	68 68 92 1b 10       	push   0x101b9268
1006d753:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006d757:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006d75a:	f2 0f 58 05 00 94 1b 	addsd  xmm0,QWORD PTR ds:0x101b9400
1006d761:	10 
1006d762:	e9 92 00 00 00       	jmp    0x1006d7f9
1006d767:	68 80 92 1b 10       	push   0x101b9280
1006d76c:	8b ca                	mov    ecx,edx
1006d76e:	e8 cd ca 07 00       	call   0x100ea240
1006d773:	8b 06                	mov    eax,DWORD PTR [esi]
1006d775:	8b ce                	mov    ecx,esi
1006d777:	6a 00                	push   0x0
1006d779:	6a 01                	push   0x1
1006d77b:	6a 04                	push   0x4
1006d77d:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006d783:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006d788:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006d78c:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006d78f:	f2 0f 58 44 24 10    	addsd  xmm0,QWORD PTR [esp+0x10]
1006d795:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1006d799:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1006d7a0:	00 
1006d7a1:	eb 6d                	jmp    0x1006d810
1006d7a3:	83 b9 48 02 00 00 00 	cmp    DWORD PTR [ecx+0x248],0x0
1006d7aa:	8b ce                	mov    ecx,esi
1006d7ac:	8b 06                	mov    eax,DWORD PTR [esi]
1006d7ae:	6a 00                	push   0x0
1006d7b0:	6a 01                	push   0x1
1006d7b2:	74 23                	je     0x1006d7d7
1006d7b4:	6a 05                	push   0x5
1006d7b6:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006d7bc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006d7c1:	ba 68 92 1b 10       	mov    edx,0x101b9268
1006d7c6:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006d7ca:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006d7cd:	f2 0f 58 05 00 94 1b 	addsd  xmm0,QWORD PTR ds:0x101b9400
1006d7d4:	10 
1006d7d5:	eb 1f                	jmp    0x1006d7f6
1006d7d7:	6a 04                	push   0x4
1006d7d9:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006d7df:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006d7e4:	ba 94 92 1b 10       	mov    edx,0x101b9294
1006d7e9:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006d7ed:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006d7f0:	f2 0f 58 44 24 10    	addsd  xmm0,QWORD PTR [esp+0x10]
1006d7f6:	6a 00                	push   0x0
1006d7f8:	52                   	push   edx
1006d7f9:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1006d7ff:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1006d803:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1006d80a:	00 
1006d80b:	e8 30 ca 07 00       	call   0x100ea240
1006d810:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006d813:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1006d81a:	00 00 00 
1006d81d:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
1006d824:	00 00 00 
1006d827:	c7 86 c8 01 00 00 00 	mov    DWORD PTR [esi+0x1c8],0x0
1006d82e:	00 00 00 
1006d831:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006d836:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006d83a:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1006d841:	10 
1006d842:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006d845:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1006d84c:	00 
1006d84d:	c7 80 4c 02 00 00 00 	mov    DWORD PTR [eax+0x24c],0x0
1006d854:	00 00 00 
1006d857:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1006d85d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1006d860:	f3 0f 10 48 24       	movss  xmm1,DWORD PTR [eax+0x24]
1006d865:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
1006d86a:	f3 0f 59 c0          	mulss  xmm0,xmm0
1006d86e:	f3 0f 59 c9          	mulss  xmm1,xmm1
1006d872:	f3 0f 58 c1          	addss  xmm0,xmm1
1006d876:	0f 57 c9             	xorps  xmm1,xmm1
1006d879:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006d87c:	66 0f 2e c8          	ucomisd xmm1,xmm0
1006d880:	77 06                	ja     0x1006d888
1006d882:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1006d886:	eb 05                	jmp    0x1006d88d
1006d888:	e8 03 e6 0f 00       	call   0x1016be90
1006d88d:	83 be f8 01 00 00 00 	cmp    DWORD PTR [esi+0x1f8],0x0
1006d894:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1006d898:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
1006d89e:	0f 85 d1 03 00 00    	jne    0x1006dc75
1006d8a4:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1006d8ab:	0f 85 c4 03 00 00    	jne    0x1006dc75
1006d8b1:	83 be 28 01 00 00 02 	cmp    DWORD PTR [esi+0x128],0x2
1006d8b8:	0f 84 b7 03 00 00    	je     0x1006dc75
1006d8be:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006d8c3:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006d8c7:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
1006d8ce:	0f 86 a1 03 00 00    	jbe    0x1006dc75
1006d8d4:	8b cf                	mov    ecx,edi
1006d8d6:	e8 c5 84 08 00       	call   0x100f5da0
1006d8db:	85 c0                	test   eax,eax
1006d8dd:	0f 84 b7 00 00 00    	je     0x1006d99a
1006d8e3:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1006d8ea:	0f 85 aa 00 00 00    	jne    0x1006d99a
1006d8f0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006d8f5:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006d8f9:	0f 2f 86 d4 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1d4]
1006d900:	0f 86 94 00 00 00    	jbe    0x1006d99a
1006d906:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1006d90d:	0f 85 06 01 00 00    	jne    0x1006da19
1006d913:	8b 06                	mov    eax,DWORD PTR [esi]
1006d915:	8b ce                	mov    ecx,esi
1006d917:	6a 00                	push   0x0
1006d919:	6a 01                	push   0x1
1006d91b:	6a 08                	push   0x8
1006d91d:	c7 86 28 01 00 00 05 	mov    DWORD PTR [esi+0x128],0x5
1006d924:	00 00 00 
1006d927:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006d92d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006d933:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006d936:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1006d93c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006d93f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006d945:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1006d94b:	83 c4 04             	add    esp,0x4
1006d94e:	50                   	push   eax
1006d94f:	e8 3c 1a fa ff       	call   0x1000f390
1006d954:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006d959:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
1006d95d:	f3 0f 10 54 24 10    	movss  xmm2,DWORD PTR [esp+0x10]
1006d963:	0f 5a ca             	cvtps2pd xmm1,xmm2
1006d966:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006d96a:	f2 0f 59 4c 24 18    	mulsd  xmm1,QWORD PTR [esp+0x18]
1006d970:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006d973:	f2 0f 58 c8          	addsd  xmm1,xmm0
1006d977:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1006d97b:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1006d982:	00 
1006d983:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006d988:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006d98c:	f3 0f 58 c2          	addss  xmm0,xmm2
1006d990:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
1006d997:	00 
1006d998:	eb 7c                	jmp    0x1006da16
1006d99a:	83 be 28 01 00 00 05 	cmp    DWORD PTR [esi+0x128],0x5
1006d9a1:	75 76                	jne    0x1006da19
1006d9a3:	8b 06                	mov    eax,DWORD PTR [esi]
1006d9a5:	8b ce                	mov    ecx,esi
1006d9a7:	6a 00                	push   0x0
1006d9a9:	6a 01                	push   0x1
1006d9ab:	6a 0a                	push   0xa
1006d9ad:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006d9b3:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006d9b9:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006d9bc:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1006d9c2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006d9c5:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006d9cb:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1006d9d1:	83 c4 04             	add    esp,0x4
1006d9d4:	50                   	push   eax
1006d9d5:	e8 b6 19 fa ff       	call   0x1000f390
1006d9da:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006d9df:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
1006d9e3:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006d9e7:	f3 0f 58 44 24 10    	addss  xmm0,DWORD PTR [esp+0x10]
1006d9ed:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1006d9f4:	00 
1006d9f5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006d9fa:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006d9fe:	f3 0f 58 44 24 10    	addss  xmm0,DWORD PTR [esp+0x10]
1006da04:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1006da0b:	00 00 00 
1006da0e:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1006da15:	00 
1006da16:	83 c4 08             	add    esp,0x8
1006da19:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
1006da1f:	0f 57 c9             	xorps  xmm1,xmm1
1006da22:	0f 2f c1             	comiss xmm0,xmm1
1006da25:	0f 86 c2 00 00 00    	jbe    0x1006daed
1006da2b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006da31:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006da34:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
1006da3b:	00 04 00 
1006da3e:	0f 84 a9 00 00 00    	je     0x1006daed
1006da44:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1006da4a:	83 f8 05             	cmp    eax,0x5
1006da4d:	0f 84 9a 00 00 00    	je     0x1006daed
1006da53:	83 f8 01             	cmp    eax,0x1
1006da56:	0f 84 91 00 00 00    	je     0x1006daed
1006da5c:	8b 06                	mov    eax,DWORD PTR [esi]
1006da5e:	8b ce                	mov    ecx,esi
1006da60:	6a 00                	push   0x0
1006da62:	6a 01                	push   0x1
1006da64:	6a 08                	push   0x8
1006da66:	c7 86 28 01 00 00 01 	mov    DWORD PTR [esi+0x128],0x1
1006da6d:	00 00 00 
1006da70:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006da76:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006da7c:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006da7f:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1006da85:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006da88:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006da8e:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1006da94:	83 c4 04             	add    esp,0x4
1006da97:	50                   	push   eax
1006da98:	e8 f3 18 fa ff       	call   0x1000f390
1006da9d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006daa2:	83 c4 08             	add    esp,0x8
1006daa5:	d9 5c 24 08          	fstp   DWORD PTR [esp+0x8]
1006daa9:	f3 0f 10 54 24 08    	movss  xmm2,DWORD PTR [esp+0x8]
1006daaf:	0f 5a ca             	cvtps2pd xmm1,xmm2
1006dab2:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006dab6:	f2 0f 59 4c 24 10    	mulsd  xmm1,QWORD PTR [esp+0x10]
1006dabc:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006dabf:	f2 0f 58 c8          	addsd  xmm1,xmm0
1006dac3:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1006dac7:	0f 57 c9             	xorps  xmm1,xmm1
1006daca:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1006dad1:	00 
1006dad2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006dad7:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006dadb:	f3 0f 58 c2          	addss  xmm0,xmm2
1006dadf:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
1006dae6:	00 
1006dae7:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
1006daed:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1006daf3:	8b f9                	mov    edi,ecx
1006daf5:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
1006daf8:	f7 82 a8 01 00 00 00 	test   DWORD PTR [edx+0x1a8],0x40000
1006daff:	00 04 00 
1006db02:	0f 84 d2 00 00 00    	je     0x1006dbda
1006db08:	0f 2f c1             	comiss xmm0,xmm1
1006db0b:	0f 86 c9 00 00 00    	jbe    0x1006dbda
1006db11:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1006db17:	83 f8 05             	cmp    eax,0x5
1006db1a:	0f 84 ba 00 00 00    	je     0x1006dbda
1006db20:	83 f8 01             	cmp    eax,0x1
1006db23:	0f 85 b1 00 00 00    	jne    0x1006dbda
1006db29:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006db2e:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006db32:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1006db39:	0f 86 9b 00 00 00    	jbe    0x1006dbda
1006db3f:	f3 0f 10 4a 24       	movss  xmm1,DWORD PTR [edx+0x24]
1006db44:	f3 0f 10 42 20       	movss  xmm0,DWORD PTR [edx+0x20]
1006db49:	f3 0f 59 c0          	mulss  xmm0,xmm0
1006db4d:	f3 0f 59 c9          	mulss  xmm1,xmm1
1006db51:	f3 0f 58 c1          	addss  xmm0,xmm1
1006db55:	0f 57 c9             	xorps  xmm1,xmm1
1006db58:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006db5b:	66 0f 2e c8          	ucomisd xmm1,xmm0
1006db5f:	77 06                	ja     0x1006db67
1006db61:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1006db65:	eb 05                	jmp    0x1006db6c
1006db67:	e8 24 e3 0f 00       	call   0x1016be90
1006db6c:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1006db70:	0f 57 c9             	xorps  xmm1,xmm1
1006db73:	0f 2e c1             	ucomiss xmm0,xmm1
1006db76:	9f                   	lahf
1006db77:	f6 c4 44             	test   ah,0x44
1006db7a:	7b 5e                	jnp    0x1006dbda
1006db7c:	8b 06                	mov    eax,DWORD PTR [esi]
1006db7e:	8b ce                	mov    ecx,esi
1006db80:	6a 00                	push   0x0
1006db82:	6a 01                	push   0x1
1006db84:	6a 09                	push   0x9
1006db86:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006db8c:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006db92:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006db95:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1006db9b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006db9e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006dba4:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1006dbaa:	83 c4 04             	add    esp,0x4
1006dbad:	50                   	push   eax
1006dbae:	e8 dd 17 fa ff       	call   0x1000f390
1006dbb3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006dbb8:	83 c4 08             	add    esp,0x8
1006dbbb:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1006dbc1:	0f 57 c9             	xorps  xmm1,xmm1
1006dbc4:	d9 5c 24 08          	fstp   DWORD PTR [esp+0x8]
1006dbc8:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006dbcc:	f3 0f 58 44 24 08    	addss  xmm0,DWORD PTR [esp+0x8]
1006dbd2:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
1006dbd9:	00 
1006dbda:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1006dbdd:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
1006dbe4:	00 04 00 
1006dbe7:	74 0b                	je     0x1006dbf4
1006dbe9:	0f 2f 4c 24 0c       	comiss xmm1,DWORD PTR [esp+0xc]
1006dbee:	0f 82 81 00 00 00    	jb     0x1006dc75
1006dbf4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006dbf9:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006dbfd:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1006dc04:	76 6f                	jbe    0x1006dc75
1006dc06:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1006dc0c:	83 f8 05             	cmp    eax,0x5
1006dc0f:	74 64                	je     0x1006dc75
1006dc11:	83 f8 01             	cmp    eax,0x1
1006dc14:	75 5f                	jne    0x1006dc75
1006dc16:	8b 06                	mov    eax,DWORD PTR [esi]
1006dc18:	8b ce                	mov    ecx,esi
1006dc1a:	6a 00                	push   0x0
1006dc1c:	6a 01                	push   0x1
1006dc1e:	6a 0a                	push   0xa
1006dc20:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006dc26:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006dc2c:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006dc2f:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1006dc35:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006dc38:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006dc3e:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1006dc44:	83 c4 04             	add    esp,0x4
1006dc47:	50                   	push   eax
1006dc48:	e8 43 17 fa ff       	call   0x1000f390
1006dc4d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006dc52:	83 c4 08             	add    esp,0x8
1006dc55:	d9 5c 24 08          	fstp   DWORD PTR [esp+0x8]
1006dc59:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006dc5d:	f3 0f 58 44 24 08    	addss  xmm0,DWORD PTR [esp+0x8]
1006dc63:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1006dc6a:	00 00 00 
1006dc6d:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1006dc74:	00 
1006dc75:	8b ce                	mov    ecx,esi
1006dc77:	e8 e4 f8 0a 00       	call   0x1011d560
1006dc7c:	5f                   	pop    edi
1006dc7d:	5e                   	pop    esi
1006dc7e:	8b e5                	mov    esp,ebp
1006dc80:	5d                   	pop    ebp
1006dc81:	c3                   	ret
