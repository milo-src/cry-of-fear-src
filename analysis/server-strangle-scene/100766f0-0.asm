
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100766f0 <.text+0x756f0>:
100766f0:	55                   	push   ebp
100766f1:	8b ec                	mov    ebp,esp
100766f3:	56                   	push   esi
100766f4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100766f7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100766fa:	85 f6                	test   esi,esi
100766fc:	75 13                	jne    0x10076711
100766fe:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10076704:	85 c0                	test   eax,eax
10076706:	74 06                	je     0x1007670e
10076708:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1007670e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10076711:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10076717:	85 c9                	test   ecx,ecx
10076719:	74 07                	je     0x10076722
1007671b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1007671e:	85 c0                	test   eax,eax
10076720:	75 27                	jne    0x10076749
10076722:	68 e8 00 00 00       	push   0xe8
10076727:	51                   	push   ecx
10076728:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1007672e:	83 c4 08             	add    esp,0x8
10076731:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10076734:	85 c0                	test   eax,eax
10076736:	74 0c                	je     0x10076744
10076738:	c7 00 c8 ae 1b 10    	mov    DWORD PTR [eax],0x101baec8
1007673e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10076741:	5e                   	pop    esi
10076742:	5d                   	pop    ebp
10076743:	c3                   	ret
10076744:	33 c0                	xor    eax,eax
10076746:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10076749:	5e                   	pop    esi
1007674a:	5d                   	pop    ebp
1007674b:	c3                   	ret
