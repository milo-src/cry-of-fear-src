
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1004c360 <.text+0x4b360>:
1004c360:	55                   	push   ebp
1004c361:	8b ec                	mov    ebp,esp
1004c363:	56                   	push   esi
1004c364:	8b f1                	mov    esi,ecx
1004c366:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1004c369:	85 c9                	test   ecx,ecx
1004c36b:	0f 84 d6 00 00 00    	je     0x1004c447
1004c371:	8b 01                	mov    eax,DWORD PTR [ecx]
1004c373:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1004c379:	85 c0                	test   eax,eax
1004c37b:	0f 84 c6 00 00 00    	je     0x1004c447
1004c381:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004c384:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
1004c38a:	85 c9                	test   ecx,ecx
1004c38c:	0f 84 b5 00 00 00    	je     0x1004c447
1004c392:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004c397:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1004c39d:	03 c1                	add    eax,ecx
1004c39f:	50                   	push   eax
1004c3a0:	6a 00                	push   0x0
1004c3a2:	e8 e9 c1 0c 00       	call   0x10118590
1004c3a7:	83 c4 08             	add    esp,0x8
1004c3aa:	85 c0                	test   eax,eax
1004c3ac:	0f 84 95 00 00 00    	je     0x1004c447
1004c3b2:	57                   	push   edi
1004c3b3:	8b 78 04             	mov    edi,DWORD PTR [eax+0x4]
1004c3b6:	ba ec 12 1b 10       	mov    edx,0x101b12ec
1004c3bb:	8b 8f 0c 02 00 00    	mov    ecx,DWORD PTR [edi+0x20c]
1004c3c1:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
1004c3c7:	f7 d9                	neg    ecx
1004c3c9:	1b c9                	sbb    ecx,ecx
1004c3cb:	23 c8                	and    ecx,eax
1004c3cd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004c3d2:	8b 09                	mov    ecx,DWORD PTR [ecx]
1004c3d4:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1004c3da:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
1004c3e0:	8a 01                	mov    al,BYTE PTR [ecx]
1004c3e2:	3a 02                	cmp    al,BYTE PTR [edx]
1004c3e4:	75 1a                	jne    0x1004c400
1004c3e6:	84 c0                	test   al,al
1004c3e8:	74 12                	je     0x1004c3fc
1004c3ea:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
1004c3ed:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
1004c3f0:	75 0e                	jne    0x1004c400
1004c3f2:	83 c1 02             	add    ecx,0x2
1004c3f5:	83 c2 02             	add    edx,0x2
1004c3f8:	84 c0                	test   al,al
1004c3fa:	75 e4                	jne    0x1004c3e0
1004c3fc:	33 c0                	xor    eax,eax
1004c3fe:	eb 05                	jmp    0x1004c405
1004c400:	1b c0                	sbb    eax,eax
1004c402:	83 c8 01             	or     eax,0x1
1004c405:	85 c0                	test   eax,eax
1004c407:	75 3d                	jne    0x1004c446
1004c409:	57                   	push   edi
1004c40a:	e8 41 d2 ff ff       	call   0x10049650
1004c40f:	8b d0                	mov    edx,eax
1004c411:	83 c4 04             	add    esp,0x4
1004c414:	85 d2                	test   edx,edx
1004c416:	74 2e                	je     0x1004c446
1004c418:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1004c41b:	f3 0f 10 81 68 01 00 	movss  xmm0,DWORD PTR [ecx+0x168]
1004c422:	00 
1004c423:	8b ca                	mov    ecx,edx
1004c425:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
1004c42c:	9f                   	lahf
1004c42d:	f6 c4 44             	test   ah,0x44
1004c430:	7b 0d                	jnp    0x1004c43f
1004c432:	6a 00                	push   0x0
1004c434:	e8 97 e8 ff ff       	call   0x1004acd0
1004c439:	5f                   	pop    edi
1004c43a:	5e                   	pop    esi
1004c43b:	5d                   	pop    ebp
1004c43c:	c2 10 00             	ret    0x10
1004c43f:	6a 01                	push   0x1
1004c441:	e8 8a e8 ff ff       	call   0x1004acd0
1004c446:	5f                   	pop    edi
1004c447:	5e                   	pop    esi
1004c448:	5d                   	pop    ebp
1004c449:	c2 10 00             	ret    0x10
