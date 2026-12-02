
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10083600 <.text+0x82600>:
10083600:	55                   	push   ebp
10083601:	8b ec                	mov    ebp,esp
10083603:	56                   	push   esi
10083604:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10083607:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008360a:	85 f6                	test   esi,esi
1008360c:	75 13                	jne    0x10083621
1008360e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10083614:	85 c0                	test   eax,eax
10083616:	74 06                	je     0x1008361e
10083618:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1008361e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10083621:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10083627:	85 c9                	test   ecx,ecx
10083629:	74 07                	je     0x10083632
1008362b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1008362e:	85 c0                	test   eax,eax
10083630:	75 27                	jne    0x10083659
10083632:	68 00 02 00 00       	push   0x200
10083637:	51                   	push   ecx
10083638:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1008363e:	83 c4 08             	add    esp,0x8
10083641:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10083644:	85 c0                	test   eax,eax
10083646:	74 0c                	je     0x10083654
10083648:	c7 00 a4 e1 1b 10    	mov    DWORD PTR [eax],0x101be1a4
1008364e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10083651:	5e                   	pop    esi
10083652:	5d                   	pop    ebp
10083653:	c3                   	ret
10083654:	33 c0                	xor    eax,eax
10083656:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10083659:	5e                   	pop    esi
1008365a:	5d                   	pop    ebp
1008365b:	c3                   	ret
