
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100433f0 <.text+0x423f0>:
100433f0:	55                   	push   ebp
100433f1:	8b ec                	mov    ebp,esp
100433f3:	56                   	push   esi
100433f4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100433f7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100433fa:	85 f6                	test   esi,esi
100433fc:	75 13                	jne    0x10043411
100433fe:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10043404:	85 c0                	test   eax,eax
10043406:	74 06                	je     0x1004340e
10043408:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1004340e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10043411:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10043417:	85 c9                	test   ecx,ecx
10043419:	74 07                	je     0x10043422
1004341b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1004341e:	85 c0                	test   eax,eax
10043420:	75 27                	jne    0x10043449
10043422:	68 e0 00 00 00       	push   0xe0
10043427:	51                   	push   ecx
10043428:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1004342e:	83 c4 08             	add    esp,0x8
10043431:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10043434:	85 c0                	test   eax,eax
10043436:	74 0c                	je     0x10043444
10043438:	c7 00 d0 03 1b 10    	mov    DWORD PTR [eax],0x101b03d0
1004343e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10043441:	5e                   	pop    esi
10043442:	5d                   	pop    ebp
10043443:	c3                   	ret
10043444:	33 c0                	xor    eax,eax
10043446:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10043449:	5e                   	pop    esi
1004344a:	5d                   	pop    ebp
1004344b:	c3                   	ret
