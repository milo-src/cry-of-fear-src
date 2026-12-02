
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003c460 <.text+0x3b460>:
1003c460:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003c465:	ba 58 eb 1a 10       	mov    edx,0x101aeb58
1003c46a:	56                   	push   esi
1003c46b:	8b f1                	mov    esi,ecx
1003c46d:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
1003c473:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003c476:	89 10                	mov    DWORD PTR [eax],edx
1003c478:	8b 06                	mov    eax,DWORD PTR [esi]
1003c47a:	ff 50 30             	call   DWORD PTR [eax+0x30]
1003c47d:	8b 8e 70 01 00 00    	mov    ecx,DWORD PTR [esi+0x170]
1003c483:	85 c9                	test   ecx,ecx
1003c485:	74 10                	je     0x1003c497
1003c487:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003c48c:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1003c492:	03 c1                	add    eax,ecx
1003c494:	50                   	push   eax
1003c495:	eb 05                	jmp    0x1003c49c
1003c497:	68 68 eb 1a 10       	push   0x101aeb68
1003c49c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003c49f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003c4a5:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1003c4ab:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1003c4ae:	83 c4 08             	add    esp,0x8
1003c4b1:	c7 86 68 01 00 00 17 	mov    DWORD PTR [esi+0x168],0x17
1003c4b8:	00 00 00 
1003c4bb:	c7 86 58 01 00 00 09 	mov    DWORD PTR [esi+0x158],0x9
1003c4c2:	00 00 00 
1003c4c5:	c7 86 5c 01 00 00 09 	mov    DWORD PTR [esi+0x15c],0x9
1003c4cc:	00 00 00 
1003c4cf:	c7 86 98 01 00 00 9a 	mov    DWORD PTR [esi+0x198],0x3e19999a
1003c4d6:	99 19 3e 
1003c4d9:	f3 0f 10 82 68 01 00 	movss  xmm0,DWORD PTR [edx+0x168]
1003c4e0:	00 
1003c4e1:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
1003c4e8:	76 06                	jbe    0x1003c4f0
1003c4ea:	f3 0f 2c c0          	cvttss2si eax,xmm0
1003c4ee:	eb 1c                	jmp    0x1003c50c
1003c4f0:	0f 2e 05 60 1f 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1f60
1003c4f7:	9f                   	lahf
1003c4f8:	f6 c4 44             	test   ah,0x44
1003c4fb:	7a 0a                	jp     0x1003c507
1003c4fd:	c7 86 e4 01 00 00 66 	mov    DWORD PTR [esi+0x1e4],0xfffffd66
1003c504:	fd ff ff 
1003c507:	b8 1e 00 00 00       	mov    eax,0x1e
1003c50c:	89 86 f4 01 00 00    	mov    DWORD PTR [esi+0x1f4],eax
1003c512:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
1003c519:	75 1d                	jne    0x1003c538
1003c51b:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
1003c520:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003c525:	b9 8c eb 1a 10       	mov    ecx,0x101aeb8c
1003c52a:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1003c530:	89 8e 10 01 00 00    	mov    DWORD PTR [esi+0x110],ecx
1003c536:	74 e8                	je     0x1003c520
1003c538:	8b 86 74 01 00 00    	mov    eax,DWORD PTR [esi+0x174]
1003c53e:	85 c0                	test   eax,eax
1003c540:	74 06                	je     0x1003c548
1003c542:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
1003c548:	c7 82 60 01 00 00 63 	mov    DWORD PTR [edx+0x160],0x63
1003c54f:	00 00 00 
1003c552:	b9 68 eb 1a 10       	mov    ecx,0x101aeb68
1003c557:	c6 86 3c 01 00 00 01 	mov    BYTE PTR [esi+0x13c],0x1
1003c55e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003c563:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1003c569:	89 8e 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],ecx
1003c56f:	8b ce                	mov    ecx,esi
1003c571:	5e                   	pop    esi
1003c572:	e9 d9 0b 0e 00       	jmp    0x1011d150
