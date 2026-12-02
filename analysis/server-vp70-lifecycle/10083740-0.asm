
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10083740 <.text+0x82740>:
10083740:	56                   	push   esi
10083741:	8b f1                	mov    esi,ecx
10083743:	33 c0                	xor    eax,eax
10083745:	81 be 40 01 00 00 9a 	cmp    DWORD PTR [esi+0x140],0x29a
1008374c:	02 00 00 
1008374f:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10083756:	00 00 00 
10083759:	0f 94 c0             	sete   al
1008375c:	c7 86 f8 01 00 00 00 	mov    DWORD PTR [esi+0x1f8],0x0
10083763:	00 00 00 
10083766:	81 be e4 01 00 00 66 	cmp    DWORD PTR [esi+0x1e4],0xfffffd66
1008376d:	fd ff ff 
10083770:	89 86 40 01 00 00    	mov    DWORD PTR [esi+0x140],eax
10083776:	75 0a                	jne    0x10083782
10083778:	c7 86 e4 01 00 00 00 	mov    DWORD PTR [esi+0x1e4],0x0
1008377f:	00 00 00 
10083782:	8b 8e 68 01 00 00    	mov    ecx,DWORD PTR [esi+0x168]
10083788:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1008378e:	c6 86 78 01 00 00 00 	mov    BYTE PTR [esi+0x178],0x0
10083795:	80 bc 01 f4 03 00 00 	cmp    BYTE PTR [ecx+eax*1+0x3f4],0x0
1008379c:	00 
1008379d:	75 57                	jne    0x100837f6
1008379f:	c6 84 01 f4 03 00 00 	mov    BYTE PTR [ecx+eax*1+0x3f4],0x1
100837a6:	01 
100837a7:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100837ad:	85 c9                	test   ecx,ecx
100837af:	74 27                	je     0x100837d8
100837b1:	8b 01                	mov    eax,DWORD PTR [ecx]
100837b3:	ff 50 20             	call   DWORD PTR [eax+0x20]
100837b6:	85 c0                	test   eax,eax
100837b8:	74 1e                	je     0x100837d8
100837ba:	6a 00                	push   0x0
100837bc:	6a 00                	push   0x0
100837be:	68 30 f5 1a 10       	push   0x101af530
100837c3:	6a 02                	push   0x2
100837c5:	68 ec e3 1b 10       	push   0x101be3ec
100837ca:	68 8c dd 1a 10       	push   0x101add8c
100837cf:	8b ce                	mov    ecx,esi
100837d1:	e8 ca 89 09 00       	call   0x1011c1a0
100837d6:	5e                   	pop    esi
100837d7:	c3                   	ret
100837d8:	6a 00                	push   0x0
100837da:	6a 00                	push   0x0
100837dc:	68 30 f5 1a 10       	push   0x101af530
100837e1:	6a 02                	push   0x2
100837e3:	68 f4 9a 1a 10       	push   0x101a9af4
100837e8:	68 8c dd 1a 10       	push   0x101add8c
100837ed:	8b ce                	mov    ecx,esi
100837ef:	e8 ac 89 09 00       	call   0x1011c1a0
100837f4:	5e                   	pop    esi
100837f5:	c3                   	ret
100837f6:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100837fc:	85 c9                	test   ecx,ecx
100837fe:	74 27                	je     0x10083827
10083800:	8b 01                	mov    eax,DWORD PTR [ecx]
10083802:	ff 50 20             	call   DWORD PTR [eax+0x20]
10083805:	85 c0                	test   eax,eax
10083807:	74 1e                	je     0x10083827
10083809:	6a 00                	push   0x0
1008380b:	6a 00                	push   0x0
1008380d:	68 30 f5 1a 10       	push   0x101af530
10083812:	6a 01                	push   0x1
10083814:	68 ec e3 1b 10       	push   0x101be3ec
10083819:	68 8c dd 1a 10       	push   0x101add8c
1008381e:	8b ce                	mov    ecx,esi
10083820:	e8 7b 89 09 00       	call   0x1011c1a0
10083825:	5e                   	pop    esi
10083826:	c3                   	ret
10083827:	6a 00                	push   0x0
10083829:	6a 00                	push   0x0
1008382b:	68 30 f5 1a 10       	push   0x101af530
10083830:	6a 01                	push   0x1
10083832:	68 f4 9a 1a 10       	push   0x101a9af4
10083837:	68 8c dd 1a 10       	push   0x101add8c
1008383c:	8b ce                	mov    ecx,esi
1008383e:	e8 5d 89 09 00       	call   0x1011c1a0
10083843:	5e                   	pop    esi
10083844:	c3                   	ret
