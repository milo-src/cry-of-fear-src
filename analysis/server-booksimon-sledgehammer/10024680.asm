
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10024680 <.text+0x23680>:
10024680:	55                   	push   ebp
10024681:	8b ec                	mov    ebp,esp
10024683:	56                   	push   esi
10024684:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10024687:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1002468a:	85 f6                	test   esi,esi
1002468c:	75 13                	jne    0x100246a1
1002468e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10024694:	85 c0                	test   eax,eax
10024696:	74 06                	je     0x1002469e
10024698:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1002469e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100246a1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100246a7:	85 c9                	test   ecx,ecx
100246a9:	74 07                	je     0x100246b2
100246ab:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100246ae:	85 c0                	test   eax,eax
100246b0:	75 27                	jne    0x100246d9
100246b2:	68 68 03 00 00       	push   0x368
100246b7:	51                   	push   ecx
100246b8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100246be:	83 c4 08             	add    esp,0x8
100246c1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100246c4:	85 c0                	test   eax,eax
100246c6:	74 0c                	je     0x100246d4
100246c8:	c7 00 b8 ac 1a 10    	mov    DWORD PTR [eax],0x101aacb8
100246ce:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100246d1:	5e                   	pop    esi
100246d2:	5d                   	pop    ebp
100246d3:	c3                   	ret
100246d4:	33 c0                	xor    eax,eax
100246d6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100246d9:	5e                   	pop    esi
100246da:	5d                   	pop    ebp
100246db:	c3                   	ret
