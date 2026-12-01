
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10074490 <.text+0x73490>:
10074490:	56                   	push   esi
10074491:	8b f1                	mov    esi,ecx
10074493:	8b 86 00 01 00 00    	mov    eax,DWORD PTR [esi+0x100]
10074499:	83 f8 01             	cmp    eax,0x1
1007449c:	0f 84 b0 00 00 00    	je     0x10074552
100744a2:	83 f8 03             	cmp    eax,0x3
100744a5:	0f 84 a7 00 00 00    	je     0x10074552
100744ab:	83 f8 04             	cmp    eax,0x4
100744ae:	0f 84 9e 00 00 00    	je     0x10074552
100744b4:	83 e8 00             	sub    eax,0x0
100744b7:	74 51                	je     0x1007450a
100744b9:	83 e8 02             	sub    eax,0x2
100744bc:	0f 85 8a 00 00 00    	jne    0x1007454c
100744c2:	68 a0 a9 1b 10       	push   0x101ba9a0
100744c7:	e8 64 0f 00 00       	call   0x10075430
100744cc:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100744cf:	6a 64                	push   0x64
100744d1:	6a 00                	push   0x0
100744d3:	83 ec 08             	sub    esp,0x8
100744d6:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100744dd:	3f 
100744de:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100744e5:	68 10 a9 1b 10       	push   0x101ba910
100744ea:	6a 04                	push   0x4
100744ec:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100744f2:	e8 f9 84 08 00       	call   0x100fc9f0
100744f7:	83 c4 1c             	add    esp,0x1c
100744fa:	c7 86 00 01 00 00 00 	mov    DWORD PTR [esi+0x100],0x0
10074501:	00 00 00 
10074504:	5e                   	pop    esi
10074505:	e9 26 fb ff ff       	jmp    0x10074030
1007450a:	68 60 a9 1b 10       	push   0x101ba960
1007450f:	e8 1c 0f 00 00       	call   0x10075430
10074514:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074517:	6a 64                	push   0x64
10074519:	6a 00                	push   0x0
1007451b:	83 ec 08             	sub    esp,0x8
1007451e:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10074525:	3f 
10074526:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007452d:	68 10 a9 1b 10       	push   0x101ba910
10074532:	6a 04                	push   0x4
10074534:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007453a:	e8 b1 84 08 00       	call   0x100fc9f0
1007453f:	c7 86 00 01 00 00 04 	mov    DWORD PTR [esi+0x100],0x4
10074546:	00 00 00 
10074549:	83 c4 1c             	add    esp,0x1c
1007454c:	5e                   	pop    esi
1007454d:	e9 de fa ff ff       	jmp    0x10074030
10074552:	5e                   	pop    esi
10074553:	c3                   	ret
