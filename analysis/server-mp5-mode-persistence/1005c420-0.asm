
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005c420 <.text+0x5b420>:
1005c420:	55                   	push   ebp
1005c421:	8b ec                	mov    ebp,esp
1005c423:	53                   	push   ebx
1005c424:	56                   	push   esi
1005c425:	57                   	push   edi
1005c426:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1005c429:	8b d9                	mov    ebx,ecx
1005c42b:	ba 7c 48 1b 10       	mov    edx,0x101b487c
1005c430:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
1005c433:	8b c6                	mov    eax,esi
1005c435:	8a 08                	mov    cl,BYTE PTR [eax]
1005c437:	3a 0a                	cmp    cl,BYTE PTR [edx]
1005c439:	75 1a                	jne    0x1005c455
1005c43b:	84 c9                	test   cl,cl
1005c43d:	74 12                	je     0x1005c451
1005c43f:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1005c442:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
1005c445:	75 0e                	jne    0x1005c455
1005c447:	83 c0 02             	add    eax,0x2
1005c44a:	83 c2 02             	add    edx,0x2
1005c44d:	84 c9                	test   cl,cl
1005c44f:	75 e4                	jne    0x1005c435
1005c451:	33 c0                	xor    eax,eax
1005c453:	eb 05                	jmp    0x1005c45a
1005c455:	1b c0                	sbb    eax,eax
1005c457:	83 c8 01             	or     eax,0x1
1005c45a:	85 c0                	test   eax,eax
1005c45c:	75 2b                	jne    0x1005c489
1005c45e:	ff 77 08             	push   DWORD PTR [edi+0x8]
1005c461:	e8 f8 f0 10 00       	call   0x1016b55e
1005c466:	83 c4 04             	add    esp,0x4
1005c469:	66 0f 6e c0          	movd   xmm0,eax
1005c46d:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1005c470:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1005c473:	f3 0f 11 80 64 01 00 	movss  DWORD PTR [eax+0x164],xmm0
1005c47a:	00 
1005c47b:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1005c482:	5f                   	pop    edi
1005c483:	5e                   	pop    esi
1005c484:	5b                   	pop    ebx
1005c485:	5d                   	pop    ebp
1005c486:	c2 04 00             	ret    0x4
1005c489:	b9 7c 24 1a 10       	mov    ecx,0x101a247c
1005c48e:	8b c6                	mov    eax,esi
1005c490:	8a 10                	mov    dl,BYTE PTR [eax]
1005c492:	3a 11                	cmp    dl,BYTE PTR [ecx]
1005c494:	75 1a                	jne    0x1005c4b0
1005c496:	84 d2                	test   dl,dl
1005c498:	74 12                	je     0x1005c4ac
1005c49a:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1005c49d:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1005c4a0:	75 0e                	jne    0x1005c4b0
1005c4a2:	83 c0 02             	add    eax,0x2
1005c4a5:	83 c1 02             	add    ecx,0x2
1005c4a8:	84 d2                	test   dl,dl
1005c4aa:	75 e4                	jne    0x1005c490
1005c4ac:	33 c0                	xor    eax,eax
1005c4ae:	eb 05                	jmp    0x1005c4b5
1005c4b0:	1b c0                	sbb    eax,eax
1005c4b2:	83 c8 01             	or     eax,0x1
1005c4b5:	85 c0                	test   eax,eax
1005c4b7:	75 1d                	jne    0x1005c4d6
1005c4b9:	ff 77 08             	push   DWORD PTR [edi+0x8]
1005c4bc:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1005c4c2:	83 c4 04             	add    esp,0x4
1005c4c5:	89 43 18             	mov    DWORD PTR [ebx+0x18],eax
1005c4c8:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1005c4cf:	5f                   	pop    edi
1005c4d0:	5e                   	pop    esi
1005c4d1:	5b                   	pop    ebx
1005c4d2:	5d                   	pop    ebp
1005c4d3:	c2 04 00             	ret    0x4
1005c4d6:	b9 88 24 1a 10       	mov    ecx,0x101a2488
1005c4db:	8b c6                	mov    eax,esi
1005c4dd:	0f 1f 00             	nop    DWORD PTR [eax]
1005c4e0:	8a 10                	mov    dl,BYTE PTR [eax]
1005c4e2:	3a 11                	cmp    dl,BYTE PTR [ecx]
1005c4e4:	75 1a                	jne    0x1005c500
1005c4e6:	84 d2                	test   dl,dl
1005c4e8:	74 12                	je     0x1005c4fc
1005c4ea:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1005c4ed:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1005c4f0:	75 0e                	jne    0x1005c500
1005c4f2:	83 c0 02             	add    eax,0x2
1005c4f5:	83 c1 02             	add    ecx,0x2
1005c4f8:	84 d2                	test   dl,dl
1005c4fa:	75 e4                	jne    0x1005c4e0
1005c4fc:	33 c0                	xor    eax,eax
1005c4fe:	eb 05                	jmp    0x1005c505
1005c500:	1b c0                	sbb    eax,eax
1005c502:	83 c8 01             	or     eax,0x1
1005c505:	85 c0                	test   eax,eax
1005c507:	75 1c                	jne    0x1005c525
1005c509:	ff 77 08             	push   DWORD PTR [edi+0x8]
1005c50c:	e8 4d f0 10 00       	call   0x1016b55e
1005c511:	83 c4 04             	add    esp,0x4
1005c514:	89 43 60             	mov    DWORD PTR [ebx+0x60],eax
1005c517:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1005c51e:	5f                   	pop    edi
1005c51f:	5e                   	pop    esi
1005c520:	5b                   	pop    ebx
1005c521:	5d                   	pop    ebp
1005c522:	c2 04 00             	ret    0x4
1005c525:	b8 90 24 1a 10       	mov    eax,0x101a2490
1005c52a:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
1005c530:	8a 0e                	mov    cl,BYTE PTR [esi]
1005c532:	3a 08                	cmp    cl,BYTE PTR [eax]
1005c534:	75 1a                	jne    0x1005c550
1005c536:	84 c9                	test   cl,cl
1005c538:	74 12                	je     0x1005c54c
1005c53a:	8a 4e 01             	mov    cl,BYTE PTR [esi+0x1]
1005c53d:	3a 48 01             	cmp    cl,BYTE PTR [eax+0x1]
1005c540:	75 0e                	jne    0x1005c550
1005c542:	83 c6 02             	add    esi,0x2
1005c545:	83 c0 02             	add    eax,0x2
1005c548:	84 c9                	test   cl,cl
1005c54a:	75 e4                	jne    0x1005c530
1005c54c:	33 c0                	xor    eax,eax
1005c54e:	eb 05                	jmp    0x1005c555
1005c550:	1b c0                	sbb    eax,eax
1005c552:	83 c8 01             	or     eax,0x1
1005c555:	85 c0                	test   eax,eax
1005c557:	75 1c                	jne    0x1005c575
1005c559:	ff 77 08             	push   DWORD PTR [edi+0x8]
1005c55c:	e8 fd ef 10 00       	call   0x1016b55e
1005c561:	83 c4 04             	add    esp,0x4
1005c564:	89 43 64             	mov    DWORD PTR [ebx+0x64],eax
1005c567:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1005c56e:	5f                   	pop    edi
1005c56f:	5e                   	pop    esi
1005c570:	5b                   	pop    ebx
1005c571:	5d                   	pop    ebp
1005c572:	c2 04 00             	ret    0x4
1005c575:	c7 47 0c 00 00 00 00 	mov    DWORD PTR [edi+0xc],0x0
1005c57c:	5f                   	pop    edi
1005c57d:	5e                   	pop    esi
1005c57e:	5b                   	pop    ebx
1005c57f:	5d                   	pop    ebp
1005c580:	c2 04 00             	ret    0x4
