
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10074560 <.text+0x73560>:
10074560:	56                   	push   esi
10074561:	8b f1                	mov    esi,ecx
10074563:	8b 86 00 01 00 00    	mov    eax,DWORD PTR [esi+0x100]
10074569:	83 f8 01             	cmp    eax,0x1
1007456c:	0f 84 b0 00 00 00    	je     0x10074622
10074572:	83 f8 03             	cmp    eax,0x3
10074575:	0f 84 a7 00 00 00    	je     0x10074622
1007457b:	83 f8 04             	cmp    eax,0x4
1007457e:	0f 84 9e 00 00 00    	je     0x10074622
10074584:	83 e8 00             	sub    eax,0x0
10074587:	74 51                	je     0x100745da
10074589:	83 e8 02             	sub    eax,0x2
1007458c:	0f 85 8a 00 00 00    	jne    0x1007461c
10074592:	68 a0 a9 1b 10       	push   0x101ba9a0
10074597:	e8 14 0f 00 00       	call   0x100754b0
1007459c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007459f:	6a 64                	push   0x64
100745a1:	6a 00                	push   0x0
100745a3:	83 ec 08             	sub    esp,0x8
100745a6:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100745ad:	3f 
100745ae:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100745b5:	68 10 a9 1b 10       	push   0x101ba910
100745ba:	6a 04                	push   0x4
100745bc:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100745c2:	e8 29 84 08 00       	call   0x100fc9f0
100745c7:	83 c4 1c             	add    esp,0x1c
100745ca:	c7 86 00 01 00 00 00 	mov    DWORD PTR [esi+0x100],0x0
100745d1:	00 00 00 
100745d4:	5e                   	pop    esi
100745d5:	e9 56 fa ff ff       	jmp    0x10074030
100745da:	68 60 a9 1b 10       	push   0x101ba960
100745df:	e8 cc 0e 00 00       	call   0x100754b0
100745e4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100745e7:	6a 64                	push   0x64
100745e9:	6a 00                	push   0x0
100745eb:	83 ec 08             	sub    esp,0x8
100745ee:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100745f5:	3f 
100745f6:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100745fd:	68 10 a9 1b 10       	push   0x101ba910
10074602:	6a 04                	push   0x4
10074604:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007460a:	e8 e1 83 08 00       	call   0x100fc9f0
1007460f:	c7 86 00 01 00 00 04 	mov    DWORD PTR [esi+0x100],0x4
10074616:	00 00 00 
10074619:	83 c4 1c             	add    esp,0x1c
1007461c:	5e                   	pop    esi
1007461d:	e9 0e fa ff ff       	jmp    0x10074030
10074622:	5e                   	pop    esi
10074623:	c3                   	ret
