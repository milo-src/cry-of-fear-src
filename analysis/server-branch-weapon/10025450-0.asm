
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10025450 <.text+0x24450>:
10025450:	56                   	push   esi
10025451:	8b f1                	mov    esi,ecx
10025453:	8b 96 60 01 00 00    	mov    edx,DWORD PTR [esi+0x160]
10025459:	8b 86 68 01 00 00    	mov    eax,DWORD PTR [esi+0x168]
1002545f:	80 bc 02 f4 03 00 00 	cmp    BYTE PTR [edx+eax*1+0x3f4],0x0
10025466:	00 
10025467:	75 5e                	jne    0x100254c7
10025469:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1002546f:	85 c9                	test   ecx,ecx
10025471:	0f 84 81 00 00 00    	je     0x100254f8
10025477:	8b 01                	mov    eax,DWORD PTR [ecx]
10025479:	ff 50 20             	call   DWORD PTR [eax+0x20]
1002547c:	85 c0                	test   eax,eax
1002547e:	75 47                	jne    0x100254c7
10025480:	6a 64                	push   0x64
10025482:	50                   	push   eax
10025483:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10025489:	83 ec 08             	sub    esp,0x8
1002548c:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1002548f:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10025496:	3f 
10025497:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002549e:	68 10 b4 1a 10       	push   0x101ab410
100254a3:	6a 02                	push   0x2
100254a5:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100254ab:	e8 40 75 0d 00       	call   0x100fc9f0
100254b0:	6a 00                	push   0x0
100254b2:	6a 00                	push   0x0
100254b4:	68 60 b4 1a 10       	push   0x101ab460
100254b9:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
100254bf:	e8 4c 43 0f 00       	call   0x10119810
100254c4:	83 c4 2c             	add    esp,0x2c
100254c7:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100254cd:	85 c9                	test   ecx,ecx
100254cf:	74 27                	je     0x100254f8
100254d1:	8b 01                	mov    eax,DWORD PTR [ecx]
100254d3:	ff 50 20             	call   DWORD PTR [eax+0x20]
100254d6:	85 c0                	test   eax,eax
100254d8:	74 1e                	je     0x100254f8
100254da:	6a 00                	push   0x0
100254dc:	6a 00                	push   0x0
100254de:	68 48 9b 1a 10       	push   0x101a9b48
100254e3:	6a 01                	push   0x1
100254e5:	68 34 b4 1a 10       	push   0x101ab434
100254ea:	68 ac b3 1a 10       	push   0x101ab3ac
100254ef:	8b ce                	mov    ecx,esi
100254f1:	e8 aa 6c 0f 00       	call   0x1011c1a0
100254f6:	5e                   	pop    esi
100254f7:	c3                   	ret
100254f8:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100254fe:	8b 8e 68 01 00 00    	mov    ecx,DWORD PTR [esi+0x168]
10025504:	6a 00                	push   0x0
10025506:	6a 00                	push   0x0
10025508:	68 48 9b 1a 10       	push   0x101a9b48
1002550d:	80 bc 08 f4 03 00 00 	cmp    BYTE PTR [eax+ecx*1+0x3f4],0x0
10025514:	00 
10025515:	75 1d                	jne    0x10025534
10025517:	6a 0e                	push   0xe
10025519:	68 f4 9a 1a 10       	push   0x101a9af4
1002551e:	c6 84 08 f4 03 00 00 	mov    BYTE PTR [eax+ecx*1+0x3f4],0x1
10025525:	01 
10025526:	8b ce                	mov    ecx,esi
10025528:	68 ac b3 1a 10       	push   0x101ab3ac
1002552d:	e8 6e 6c 0f 00       	call   0x1011c1a0
10025532:	5e                   	pop    esi
10025533:	c3                   	ret
10025534:	6a 01                	push   0x1
10025536:	68 f4 9a 1a 10       	push   0x101a9af4
1002553b:	68 ac b3 1a 10       	push   0x101ab3ac
10025540:	8b ce                	mov    ecx,esi
10025542:	e8 59 6c 0f 00       	call   0x1011c1a0
10025547:	5e                   	pop    esi
10025548:	c3                   	ret
