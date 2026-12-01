
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10074630 <.text+0x73630>:
10074630:	56                   	push   esi
10074631:	8b f1                	mov    esi,ecx
10074633:	8b 86 00 01 00 00    	mov    eax,DWORD PTR [esi+0x100]
10074639:	83 f8 01             	cmp    eax,0x1
1007463c:	0f 84 af 00 00 00    	je     0x100746f1
10074642:	83 f8 02             	cmp    eax,0x2
10074645:	0f 84 a6 00 00 00    	je     0x100746f1
1007464b:	83 f8 04             	cmp    eax,0x4
1007464e:	0f 84 9d 00 00 00    	je     0x100746f1
10074654:	85 c0                	test   eax,eax
10074656:	74 51                	je     0x100746a9
10074658:	83 f8 03             	cmp    eax,0x3
1007465b:	0f 85 8a 00 00 00    	jne    0x100746eb
10074661:	68 70 a9 1b 10       	push   0x101ba970
10074666:	e8 c5 0c 00 00       	call   0x10075330
1007466b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007466e:	6a 64                	push   0x64
10074670:	6a 00                	push   0x0
10074672:	83 ec 08             	sub    esp,0x8
10074675:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1007467c:	3f 
1007467d:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10074684:	68 10 a9 1b 10       	push   0x101ba910
10074689:	6a 04                	push   0x4
1007468b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074691:	e8 5a 83 08 00       	call   0x100fc9f0
10074696:	83 c4 1c             	add    esp,0x1c
10074699:	c7 86 00 01 00 00 00 	mov    DWORD PTR [esi+0x100],0x0
100746a0:	00 00 00 
100746a3:	5e                   	pop    esi
100746a4:	e9 87 f9 ff ff       	jmp    0x10074030
100746a9:	68 30 a9 1b 10       	push   0x101ba930
100746ae:	e8 7d 0c 00 00       	call   0x10075330
100746b3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100746b6:	6a 64                	push   0x64
100746b8:	6a 00                	push   0x0
100746ba:	83 ec 08             	sub    esp,0x8
100746bd:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100746c4:	3f 
100746c5:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100746cc:	68 10 a9 1b 10       	push   0x101ba910
100746d1:	6a 04                	push   0x4
100746d3:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100746d9:	e8 12 83 08 00       	call   0x100fc9f0
100746de:	c7 86 00 01 00 00 01 	mov    DWORD PTR [esi+0x100],0x1
100746e5:	00 00 00 
100746e8:	83 c4 1c             	add    esp,0x1c
100746eb:	5e                   	pop    esi
100746ec:	e9 3f f9 ff ff       	jmp    0x10074030
100746f1:	5e                   	pop    esi
100746f2:	c3                   	ret
