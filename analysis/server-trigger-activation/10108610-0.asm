
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10108610 <.text+0x107610>:
10108610:	55                   	push   ebp
10108611:	8b ec                	mov    ebp,esp
10108613:	56                   	push   esi
10108614:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10108617:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1010861a:	85 f6                	test   esi,esi
1010861c:	75 13                	jne    0x10108631
1010861e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10108624:	85 c0                	test   eax,eax
10108626:	74 06                	je     0x1010862e
10108628:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1010862e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10108631:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10108637:	85 c9                	test   ecx,ecx
10108639:	74 07                	je     0x10108642
1010863b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1010863e:	85 c0                	test   eax,eax
10108640:	75 27                	jne    0x10108669
10108642:	68 80 01 00 00       	push   0x180
10108647:	51                   	push   ecx
10108648:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1010864e:	83 c4 08             	add    esp,0x8
10108651:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10108654:	85 c0                	test   eax,eax
10108656:	74 0c                	je     0x10108664
10108658:	c7 00 ac 1d 1e 10    	mov    DWORD PTR [eax],0x101e1dac
1010865e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108661:	5e                   	pop    esi
10108662:	5d                   	pop    ebp
10108663:	c3                   	ret
10108664:	33 c0                	xor    eax,eax
10108666:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108669:	5e                   	pop    esi
1010866a:	5d                   	pop    ebp
1010866b:	c3                   	ret
