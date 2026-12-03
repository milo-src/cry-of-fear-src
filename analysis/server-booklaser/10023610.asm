
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10023610 <.text+0x22610>:
10023610:	55                   	push   ebp
10023611:	8b ec                	mov    ebp,esp
10023613:	56                   	push   esi
10023614:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10023617:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1002361a:	85 f6                	test   esi,esi
1002361c:	75 13                	jne    0x10023631
1002361e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10023624:	85 c0                	test   eax,eax
10023626:	74 06                	je     0x1002362e
10023628:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1002362e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10023631:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10023637:	85 c9                	test   ecx,ecx
10023639:	74 07                	je     0x10023642
1002363b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1002363e:	85 c0                	test   eax,eax
10023640:	75 27                	jne    0x10023669
10023642:	68 fc 01 00 00       	push   0x1fc
10023647:	51                   	push   ecx
10023648:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1002364e:	83 c4 08             	add    esp,0x8
10023651:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10023654:	85 c0                	test   eax,eax
10023656:	74 0c                	je     0x10023664
10023658:	c7 00 90 a9 1a 10    	mov    DWORD PTR [eax],0x101aa990
1002365e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10023661:	5e                   	pop    esi
10023662:	5d                   	pop    ebp
10023663:	c3                   	ret
10023664:	33 c0                	xor    eax,eax
10023666:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10023669:	5e                   	pop    esi
1002366a:	5d                   	pop    ebp
1002366b:	c3                   	ret
