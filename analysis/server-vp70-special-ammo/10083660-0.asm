
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10083660 <.text+0x82660>:
10083660:	55                   	push   ebp
10083661:	8b ec                	mov    ebp,esp
10083663:	56                   	push   esi
10083664:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10083667:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008366a:	85 f6                	test   esi,esi
1008366c:	75 13                	jne    0x10083681
1008366e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10083674:	85 c0                	test   eax,eax
10083676:	74 06                	je     0x1008367e
10083678:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1008367e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10083681:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10083687:	85 c9                	test   ecx,ecx
10083689:	74 07                	je     0x10083692
1008368b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1008368e:	85 c0                	test   eax,eax
10083690:	75 27                	jne    0x100836b9
10083692:	68 e0 00 00 00       	push   0xe0
10083697:	51                   	push   ecx
10083698:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1008369e:	83 c4 08             	add    esp,0x8
100836a1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100836a4:	85 c0                	test   eax,eax
100836a6:	74 0c                	je     0x100836b4
100836a8:	c7 00 94 e4 1b 10    	mov    DWORD PTR [eax],0x101be494
100836ae:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100836b1:	5e                   	pop    esi
100836b2:	5d                   	pop    ebp
100836b3:	c3                   	ret
100836b4:	33 c0                	xor    eax,eax
100836b6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100836b9:	5e                   	pop    esi
100836ba:	5d                   	pop    ebp
100836bb:	c3                   	ret
