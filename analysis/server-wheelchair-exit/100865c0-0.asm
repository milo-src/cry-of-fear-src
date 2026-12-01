
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100865c0 <.text+0x855c0>:
100865c0:	55                   	push   ebp
100865c1:	8b ec                	mov    ebp,esp
100865c3:	83 ec 0c             	sub    esp,0xc
100865c6:	56                   	push   esi
100865c7:	8b f1                	mov    esi,ecx
100865c9:	83 be 84 03 00 00 00 	cmp    DWORD PTR [esi+0x384],0x0
100865d0:	0f 84 ea 00 00 00    	je     0x100866c0
100865d6:	83 be 7c 03 00 00 00 	cmp    DWORD PTR [esi+0x37c],0x0
100865dd:	0f 85 dd 00 00 00    	jne    0x100866c0
100865e3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100865e6:	57                   	push   edi
100865e7:	51                   	push   ecx
100865e8:	83 c0 08             	add    eax,0x8
100865eb:	c7 04 24 00 00 96 43 	mov    DWORD PTR [esp],0x43960000
100865f2:	50                   	push   eax
100865f3:	6a 00                	push   0x0
100865f5:	e8 b6 20 09 00       	call   0x101186b0
100865fa:	8b f8                	mov    edi,eax
100865fc:	83 c4 0c             	add    esp,0xc
100865ff:	85 ff                	test   edi,edi
10086601:	0f 84 b8 00 00 00    	je     0x100866bf
10086607:	66 0f 1f 84 00 00 00 	nop    WORD PTR [eax+eax*1+0x0]
1008660e:	00 00 
10086610:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10086613:	ba c0 e8 1b 10       	mov    edx,0x101be8c0
10086618:	8b 08                	mov    ecx,DWORD PTR [eax]
1008661a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1008661f:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10086625:	8a 01                	mov    al,BYTE PTR [ecx]
10086627:	3a 02                	cmp    al,BYTE PTR [edx]
10086629:	75 1a                	jne    0x10086645
1008662b:	84 c0                	test   al,al
1008662d:	74 12                	je     0x10086641
1008662f:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
10086632:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
10086635:	75 0e                	jne    0x10086645
10086637:	83 c1 02             	add    ecx,0x2
1008663a:	83 c2 02             	add    edx,0x2
1008663d:	84 c0                	test   al,al
1008663f:	75 e4                	jne    0x10086625
10086641:	33 c0                	xor    eax,eax
10086643:	eb 05                	jmp    0x1008664a
10086645:	1b c0                	sbb    eax,eax
10086647:	83 c8 01             	or     eax,0x1
1008664a:	85 c0                	test   eax,eax
1008664c:	75 4f                	jne    0x1008669d
1008664e:	6a 05                	push   0x5
10086650:	68 ff 00 00 00       	push   0xff
10086655:	83 ec 08             	sub    esp,0x8
10086658:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
1008665b:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
1008665e:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10086661:	8d 45 f4             	lea    eax,[ebp-0xc]
10086664:	89 be 7c 03 00 00    	mov    DWORD PTR [esi+0x37c],edi
1008666a:	c7 44 24 04 00 00 a0 	mov    DWORD PTR [esp+0x4],0x40a00000
10086671:	40 
10086672:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10086679:	50                   	push   eax
1008667a:	ff b6 84 03 00 00    	push   DWORD PTR [esi+0x384]
10086680:	e8 7b 35 09 00       	call   0x10119c00
10086685:	8b 06                	mov    eax,DWORD PTR [esi]
10086687:	83 c4 14             	add    esp,0x14
1008668a:	8b ce                	mov    ecx,esi
1008668c:	c7 46 78 00 62 08 10 	mov    DWORD PTR [esi+0x78],0x10086200
10086693:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1008669a:	ff 50 08             	call   DWORD PTR [eax+0x8]
1008669d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100866a0:	51                   	push   ecx
100866a1:	83 c0 08             	add    eax,0x8
100866a4:	c7 04 24 00 00 96 43 	mov    DWORD PTR [esp],0x43960000
100866ab:	50                   	push   eax
100866ac:	57                   	push   edi
100866ad:	e8 fe 1f 09 00       	call   0x101186b0
100866b2:	8b f8                	mov    edi,eax
100866b4:	83 c4 0c             	add    esp,0xc
100866b7:	85 ff                	test   edi,edi
100866b9:	0f 85 51 ff ff ff    	jne    0x10086610
100866bf:	5f                   	pop    edi
100866c0:	5e                   	pop    esi
100866c1:	8b e5                	mov    esp,ebp
100866c3:	5d                   	pop    ebp
100866c4:	c3                   	ret
