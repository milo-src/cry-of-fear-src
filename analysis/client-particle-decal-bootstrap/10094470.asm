
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10094470 <.text+0x93470>:
10094470:	57                   	push   edi
10094471:	8b f9                	mov    edi,ecx
10094473:	83 3f 00             	cmp    DWORD PTR [edi],0x0
10094476:	74 1f                	je     0x10094497
10094478:	56                   	push   esi
10094479:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
10094480:	8b 07                	mov    eax,DWORD PTR [edi]
10094482:	6a 0c                	push   0xc
10094484:	50                   	push   eax
10094485:	8b 70 08             	mov    esi,DWORD PTR [eax+0x8]
10094488:	e8 17 fe 01 00       	call   0x100b42a4
1009448d:	83 c4 08             	add    esp,0x8
10094490:	89 37                	mov    DWORD PTR [edi],esi
10094492:	85 f6                	test   esi,esi
10094494:	75 ea                	jne    0x10094480
10094496:	5e                   	pop    esi
10094497:	c7 47 04 00 00 00 00 	mov    DWORD PTR [edi+0x4],0x0
1009449e:	5f                   	pop    edi
1009449f:	c3                   	ret
