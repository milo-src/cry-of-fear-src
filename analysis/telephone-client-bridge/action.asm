
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100335f0 <.text+0x325f0>:
100335f0:	55                   	push   ebp
100335f1:	8b ec                	mov    ebp,esp
100335f3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100335f6:	48                   	dec    eax
100335f7:	83 f8 0b             	cmp    eax,0xb
100335fa:	0f 87 c3 00 00 00    	ja     0x100336c3
10033600:	ff 24 85 c8 36 03 10 	jmp    DWORD PTR [eax*4+0x100336c8]
10033607:	c7 45 08 01 00 00 00 	mov    DWORD PTR [ebp+0x8],0x1
1003360e:	5d                   	pop    ebp
1003360f:	e9 ec 00 00 00       	jmp    0x10033700
10033614:	c7 45 08 02 00 00 00 	mov    DWORD PTR [ebp+0x8],0x2
1003361b:	5d                   	pop    ebp
1003361c:	e9 df 00 00 00       	jmp    0x10033700
10033621:	c7 45 08 03 00 00 00 	mov    DWORD PTR [ebp+0x8],0x3
10033628:	5d                   	pop    ebp
10033629:	e9 d2 00 00 00       	jmp    0x10033700
1003362e:	c7 45 08 04 00 00 00 	mov    DWORD PTR [ebp+0x8],0x4
10033635:	5d                   	pop    ebp
10033636:	e9 c5 00 00 00       	jmp    0x10033700
1003363b:	c7 45 08 05 00 00 00 	mov    DWORD PTR [ebp+0x8],0x5
10033642:	5d                   	pop    ebp
10033643:	e9 b8 00 00 00       	jmp    0x10033700
10033648:	c7 45 08 06 00 00 00 	mov    DWORD PTR [ebp+0x8],0x6
1003364f:	5d                   	pop    ebp
10033650:	e9 ab 00 00 00       	jmp    0x10033700
10033655:	c7 45 08 07 00 00 00 	mov    DWORD PTR [ebp+0x8],0x7
1003365c:	5d                   	pop    ebp
1003365d:	e9 9e 00 00 00       	jmp    0x10033700
10033662:	c7 45 08 08 00 00 00 	mov    DWORD PTR [ebp+0x8],0x8
10033669:	5d                   	pop    ebp
1003366a:	e9 91 00 00 00       	jmp    0x10033700
1003366f:	c7 45 08 09 00 00 00 	mov    DWORD PTR [ebp+0x8],0x9
10033676:	5d                   	pop    ebp
10033677:	e9 84 00 00 00       	jmp    0x10033700
1003367c:	c7 45 08 00 00 00 00 	mov    DWORD PTR [ebp+0x8],0x0
10033683:	5d                   	pop    ebp
10033684:	e9 77 00 00 00       	jmp    0x10033700
10033689:	e8 02 01 00 00       	call   0x10033790
1003368e:	5d                   	pop    ebp
1003368f:	c2 04 00             	ret    0x4
10033692:	80 b9 c4 00 00 00 00 	cmp    BYTE PTR [ecx+0xc4],0x0
10033699:	75 28                	jne    0x100336c3
1003369b:	8b 01                	mov    eax,DWORD PTR [ecx]
1003369d:	6a 00                	push   0x0
1003369f:	ff 50 24             	call   DWORD PTR [eax+0x24]
100336a2:	8b 0d 00 26 1b 10    	mov    ecx,DWORD PTR ds:0x101b2600
100336a8:	e8 23 74 07 00       	call   0x100aaad0
100336ad:	51                   	push   ecx
100336ae:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100336b5:	68 7c 49 14 10       	push   0x1014497c
100336ba:	ff 15 60 26 1b 10    	call   DWORD PTR ds:0x101b2660
100336c0:	83 c4 08             	add    esp,0x8
100336c3:	5d                   	pop    ebp
100336c4:	c2 04 00             	ret    0x4
