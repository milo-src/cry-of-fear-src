
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10024740 <.text+0x23740>:
10024740:	55                   	push   ebp
10024741:	8b ec                	mov    ebp,esp
10024743:	56                   	push   esi
10024744:	8b f1                	mov    esi,ecx
10024746:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
10024749:	8b 01                	mov    eax,DWORD PTR [ecx]
1002474b:	83 e8 01             	sub    eax,0x1
1002474e:	0f 84 95 00 00 00    	je     0x100247e9
10024754:	57                   	push   edi
10024755:	83 e8 01             	sub    eax,0x1
10024758:	74 13                	je     0x1002476d
1002475a:	83 e8 01             	sub    eax,0x1
1002475d:	74 0e                	je     0x1002476d
1002475f:	51                   	push   ecx
10024760:	8b ce                	mov    ecx,esi
10024762:	e8 a9 ab 09 00       	call   0x100bf310
10024767:	5f                   	pop    edi
10024768:	5e                   	pop    esi
10024769:	5d                   	pop    ebp
1002476a:	c2 04 00             	ret    0x4
1002476d:	6a 00                	push   0x0
1002476f:	6a 00                	push   0x0
10024771:	68 80 00 00 00       	push   0x80
10024776:	6a 01                	push   0x1
10024778:	51                   	push   ecx
10024779:	8b ce                	mov    ecx,esi
1002477b:	c7 04 24 00 00 8c 42 	mov    DWORD PTR [esp],0x428c0000
10024782:	e8 c9 31 06 00       	call   0x10087950
10024787:	8b f8                	mov    edi,eax
10024789:	85 ff                	test   edi,edi
1002478b:	74 da                	je     0x10024767
1002478d:	6a 05                	push   0x5
1002478f:	6a fb                	push   0xfffffffb
10024791:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10024797:	83 c4 08             	add    esp,0x8
1002479a:	83 c0 64             	add    eax,0x64
1002479d:	50                   	push   eax
1002479e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100247a1:	6a 00                	push   0x0
100247a3:	83 ec 08             	sub    esp,0x8
100247a6:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100247ad:	3f 
100247ae:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100247b5:	68 38 af 1a 10       	push   0x101aaf38
100247ba:	6a 01                	push   0x1
100247bc:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100247c2:	e8 29 82 0d 00       	call   0x100fc9f0
100247c7:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100247ca:	83 c4 1c             	add    esp,0x1c
100247cd:	8b cf                	mov    ecx,edi
100247cf:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x0
100247d6:	00 00 00 
100247d9:	8b 07                	mov    eax,DWORD PTR [edi]
100247db:	6a 01                	push   0x1
100247dd:	ff 76 04             	push   DWORD PTR [esi+0x4]
100247e0:	ff 50 6c             	call   DWORD PTR [eax+0x6c]
100247e3:	5f                   	pop    edi
100247e4:	5e                   	pop    esi
100247e5:	5d                   	pop    ebp
100247e6:	c2 04 00             	ret    0x4
100247e9:	6a 00                	push   0x0
100247eb:	6a 00                	push   0x0
100247ed:	68 80 00 00 00       	push   0x80
100247f2:	6a 1e                	push   0x1e
100247f4:	51                   	push   ecx
100247f5:	8b ce                	mov    ecx,esi
100247f7:	c7 04 24 00 00 8c 42 	mov    DWORD PTR [esp],0x428c0000
100247fe:	e8 4d 31 06 00       	call   0x10087950
10024803:	85 c0                	test   eax,eax
10024805:	0f 84 5d ff ff ff    	je     0x10024768
1002480b:	6a 05                	push   0x5
1002480d:	6a fb                	push   0xfffffffb
1002480f:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10024815:	83 c4 08             	add    esp,0x8
10024818:	83 c0 64             	add    eax,0x64
1002481b:	50                   	push   eax
1002481c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002481f:	6a 00                	push   0x0
10024821:	83 ec 08             	sub    esp,0x8
10024824:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1002482b:	3f 
1002482c:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10024833:	68 38 af 1a 10       	push   0x101aaf38
10024838:	6a 01                	push   0x1
1002483a:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10024840:	e8 ab 81 0d 00       	call   0x100fc9f0
10024845:	83 c4 1c             	add    esp,0x1c
10024848:	5e                   	pop    esi
10024849:	5d                   	pop    ebp
1002484a:	c2 04 00             	ret    0x4
