
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10112750 <.text+0x111750>:
10112750:	56                   	push   esi
10112751:	8b f1                	mov    esi,ecx
10112753:	57                   	push   edi
10112754:	51                   	push   ecx
10112755:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
1011275c:	8b 06                	mov    eax,DWORD PTR [esi]
1011275e:	ff 50 08             	call   DWORD PTR [eax+0x8]
10112761:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10112764:	8b ce                	mov    ecx,esi
10112766:	6a 00                	push   0x0
10112768:	8b b8 a4 01 00 00    	mov    edi,DWORD PTR [eax+0x1a4]
1011276e:	81 e7 00 02 00 00    	and    edi,0x200
10112774:	e8 b7 81 ff ff       	call   0x1010a930
10112779:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011277c:	85 c0                	test   eax,eax
1011277e:	74 0c                	je     0x1011278c
10112780:	81 89 a4 01 00 00 00 	or     DWORD PTR [ecx+0x1a4],0x200
10112787:	02 00 00 
1011278a:	eb 0a                	jmp    0x10112796
1011278c:	81 a1 a4 01 00 00 ff 	and    DWORD PTR [ecx+0x1a4],0xfffffdff
10112793:	fd ff ff 
10112796:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10112799:	8b 88 a4 01 00 00    	mov    ecx,DWORD PTR [eax+0x1a4]
1011279f:	8b c1                	mov    eax,ecx
101127a1:	25 00 02 00 00       	and    eax,0x200
101127a6:	3b c7                	cmp    eax,edi
101127a8:	74 4a                	je     0x101127f4
101127aa:	85 ff                	test   edi,edi
101127ac:	74 2a                	je     0x101127d8
101127ae:	f6 c1 04             	test   cl,0x4
101127b1:	75 41                	jne    0x101127f4
101127b3:	51                   	push   ecx
101127b4:	f6 c1 01             	test   cl,0x1
101127b7:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
101127be:	8b ce                	mov    ecx,esi
101127c0:	74 0b                	je     0x101127cd
101127c2:	6a 03                	push   0x3
101127c4:	56                   	push   esi
101127c5:	e8 66 01 ff ff       	call   0x10102930
101127ca:	5f                   	pop    edi
101127cb:	5e                   	pop    esi
101127cc:	c3                   	ret
101127cd:	6a 00                	push   0x0
101127cf:	56                   	push   esi
101127d0:	e8 5b 01 ff ff       	call   0x10102930
101127d5:	5f                   	pop    edi
101127d6:	5e                   	pop    esi
101127d7:	c3                   	ret
101127d8:	f6 c1 02             	test   cl,0x2
101127db:	75 17                	jne    0x101127f4
101127dd:	51                   	push   ecx
101127de:	f6 c1 01             	test   cl,0x1
101127e1:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
101127e8:	8b ce                	mov    ecx,esi
101127ea:	75 d6                	jne    0x101127c2
101127ec:	6a 01                	push   0x1
101127ee:	56                   	push   esi
101127ef:	e8 3c 01 ff ff       	call   0x10102930
101127f4:	5f                   	pop    edi
101127f5:	5e                   	pop    esi
101127f6:	c3                   	ret
