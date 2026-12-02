
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10033790 <.text+0x32790>:
10033790:	53                   	push   ebx
10033791:	56                   	push   esi
10033792:	8b f1                	mov    esi,ecx
10033794:	8d 9e dc 00 00 00    	lea    ebx,[esi+0xdc]
1003379a:	8b d3                	mov    edx,ebx
1003379c:	8d 4a 01             	lea    ecx,[edx+0x1]
1003379f:	90                   	nop
100337a0:	8a 02                	mov    al,BYTE PTR [edx]
100337a2:	42                   	inc    edx
100337a3:	84 c0                	test   al,al
100337a5:	75 f9                	jne    0x100337a0
100337a7:	2b d1                	sub    edx,ecx
100337a9:	83 fa 01             	cmp    edx,0x1
100337ac:	0f 82 9c 00 00 00    	jb     0x1003384e
100337b2:	38 86 c4 00 00 00    	cmp    BYTE PTR [esi+0xc4],al
100337b8:	0f 85 90 00 00 00    	jne    0x1003384e
100337be:	57                   	push   edi
100337bf:	ff 15 d4 26 1b 10    	call   DWORD PTR ds:0x101b26d4
100337c5:	51                   	push   ecx
100337c6:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100337cd:	8b f8                	mov    edi,eax
100337cf:	68 10 4a 14 10       	push   0x10144a10
100337d4:	ff 15 60 26 1b 10    	call   DWORD PTR ds:0x101b2660
100337da:	83 c4 08             	add    esp,0x8
100337dd:	8d 8e cc 00 00 00    	lea    ecx,[esi+0xcc]
100337e3:	8b d3                	mov    edx,ebx
100337e5:	8a 01                	mov    al,BYTE PTR [ecx]
100337e7:	3a 02                	cmp    al,BYTE PTR [edx]
100337e9:	75 1a                	jne    0x10033805
100337eb:	84 c0                	test   al,al
100337ed:	74 12                	je     0x10033801
100337ef:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100337f2:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100337f5:	75 0e                	jne    0x10033805
100337f7:	83 c1 02             	add    ecx,0x2
100337fa:	83 c2 02             	add    edx,0x2
100337fd:	84 c0                	test   al,al
100337ff:	75 e4                	jne    0x100337e5
10033801:	33 c0                	xor    eax,eax
10033803:	eb 05                	jmp    0x1003380a
10033805:	1b c0                	sbb    eax,eax
10033807:	83 c8 01             	or     eax,0x1
1003380a:	85 c0                	test   eax,eax
1003380c:	75 07                	jne    0x10033815
1003380e:	68 34 4a 14 10       	push   0x10144a34
10033813:	eb 05                	jmp    0x1003381a
10033815:	68 44 4a 14 10       	push   0x10144a44
1003381a:	ff 15 54 26 1b 10    	call   DWORD PTR ds:0x101b2654
10033820:	83 c4 04             	add    esp,0x4
10033823:	85 ff                	test   edi,edi
10033825:	74 16                	je     0x1003383d
10033827:	a1 58 27 1b 10       	mov    eax,ds:0x101b2758
1003382c:	68 5c 49 14 10       	push   0x1014495c
10033831:	6a 03                	push   0x3
10033833:	6a ff                	push   0xffffffff
10033835:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
10033838:	ff d0                	call   eax
1003383a:	83 c4 0c             	add    esp,0xc
1003383d:	6a 10                	push   0x10
1003383f:	68 08 b1 13 10       	push   0x1013b108
10033844:	53                   	push   ebx
10033845:	e8 b6 af 0c 00       	call   0x100fe800
1003384a:	83 c4 0c             	add    esp,0xc
1003384d:	5f                   	pop    edi
1003384e:	5e                   	pop    esi
1003384f:	5b                   	pop    ebx
10033850:	c3                   	ret
