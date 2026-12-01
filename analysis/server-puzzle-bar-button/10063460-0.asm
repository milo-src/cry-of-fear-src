
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10063460 <.text+0x62460>:
10063460:	55                   	push   ebp
10063461:	8b ec                	mov    ebp,esp
10063463:	57                   	push   edi
10063464:	8b 7d 0c             	mov    edi,DWORD PTR [ebp+0xc]
10063467:	85 ff                	test   edi,edi
10063469:	0f 84 04 01 00 00    	je     0x10063573
1006346f:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10063472:	48                   	dec    eax
10063473:	83 f8 03             	cmp    eax,0x3
10063476:	0f 87 f7 00 00 00    	ja     0x10063573
1006347c:	53                   	push   ebx
1006347d:	56                   	push   esi
1006347e:	ff 24 85 78 35 06 10 	jmp    DWORD PTR [eax*4+0x10063578]
10063485:	68 a4 86 1a 10       	push   0x101a86a4
1006348a:	6a 00                	push   0x0
1006348c:	e8 cf 4f 0b 00       	call   0x10118460
10063491:	68 b4 86 1a 10       	push   0x101a86b4
10063496:	eb 37                	jmp    0x100634cf
10063498:	68 b4 86 1a 10       	push   0x101a86b4
1006349d:	6a 00                	push   0x0
1006349f:	e8 bc 4f 0b 00       	call   0x10118460
100634a4:	68 d0 86 1a 10       	push   0x101a86d0
100634a9:	eb 24                	jmp    0x100634cf
100634ab:	68 d0 86 1a 10       	push   0x101a86d0
100634b0:	6a 00                	push   0x0
100634b2:	e8 a9 4f 0b 00       	call   0x10118460
100634b7:	68 ec 86 1a 10       	push   0x101a86ec
100634bc:	eb 11                	jmp    0x100634cf
100634be:	68 ec 86 1a 10       	push   0x101a86ec
100634c3:	6a 00                	push   0x0
100634c5:	e8 96 4f 0b 00       	call   0x10118460
100634ca:	68 10 64 1b 10       	push   0x101b6410
100634cf:	6a 00                	push   0x0
100634d1:	8b f0                	mov    esi,eax
100634d3:	e8 88 4f 0b 00       	call   0x10118460
100634d8:	83 c4 10             	add    esp,0x10
100634db:	8b d8                	mov    ebx,eax
100634dd:	85 f6                	test   esi,esi
100634df:	74 16                	je     0x100634f7
100634e1:	8b 16                	mov    edx,DWORD PTR [esi]
100634e3:	51                   	push   ecx
100634e4:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100634eb:	8b ce                	mov    ecx,esi
100634ed:	6a 03                	push   0x3
100634ef:	57                   	push   edi
100634f0:	57                   	push   edi
100634f1:	ff 92 e8 00 00 00    	call   DWORD PTR [edx+0xe8]
100634f7:	85 db                	test   ebx,ebx
100634f9:	74 16                	je     0x10063511
100634fb:	8b 03                	mov    eax,DWORD PTR [ebx]
100634fd:	51                   	push   ecx
100634fe:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10063505:	8b cb                	mov    ecx,ebx
10063507:	6a 03                	push   0x3
10063509:	57                   	push   edi
1006350a:	57                   	push   edi
1006350b:	ff 90 e8 00 00 00    	call   DWORD PTR [eax+0xe8]
10063511:	85 f6                	test   esi,esi
10063513:	74 5c                	je     0x10063571
10063515:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10063518:	6a 64                	push   0x64
1006351a:	6a 00                	push   0x0
1006351c:	83 ec 08             	sub    esp,0x8
1006351f:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10063526:	00 
10063527:	c7 04 24 cd cc 4c 3f 	mov    DWORD PTR [esp],0x3f4ccccd
1006352e:	68 80 6d 1b 10       	push   0x101b6d80
10063533:	6a 04                	push   0x4
10063535:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006353b:	e8 b0 94 09 00       	call   0x100fc9f0
10063540:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10063543:	83 c4 1c             	add    esp,0x1c
10063546:	6a 64                	push   0x64
10063548:	6a 00                	push   0x0
1006354a:	83 ec 08             	sub    esp,0x8
1006354d:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10063554:	00 
10063555:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1006355c:	68 68 6d 1b 10       	push   0x101b6d68
10063561:	6a 02                	push   0x2
10063563:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10063569:	e8 82 94 09 00       	call   0x100fc9f0
1006356e:	83 c4 1c             	add    esp,0x1c
10063571:	5e                   	pop    esi
10063572:	5b                   	pop    ebx
10063573:	5f                   	pop    edi
10063574:	5d                   	pop    ebp
10063575:	c2 08 00             	ret    0x8
