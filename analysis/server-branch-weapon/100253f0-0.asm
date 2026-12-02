
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100253f0 <.text+0x243f0>:
100253f0:	55                   	push   ebp
100253f1:	8b ec                	mov    ebp,esp
100253f3:	56                   	push   esi
100253f4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100253f7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100253fa:	85 f6                	test   esi,esi
100253fc:	75 13                	jne    0x10025411
100253fe:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10025404:	85 c0                	test   eax,eax
10025406:	74 06                	je     0x1002540e
10025408:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1002540e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10025411:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10025417:	85 c9                	test   ecx,ecx
10025419:	74 07                	je     0x10025422
1002541b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1002541e:	85 c0                	test   eax,eax
10025420:	75 27                	jne    0x10025449
10025422:	68 00 02 00 00       	push   0x200
10025427:	51                   	push   ecx
10025428:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1002542e:	83 c4 08             	add    esp,0x8
10025431:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10025434:	85 c0                	test   eax,eax
10025436:	74 0c                	je     0x10025444
10025438:	c7 00 74 b1 1a 10    	mov    DWORD PTR [eax],0x101ab174
1002543e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10025441:	5e                   	pop    esi
10025442:	5d                   	pop    ebp
10025443:	c3                   	ret
10025444:	33 c0                	xor    eax,eax
10025446:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10025449:	5e                   	pop    esi
1002544a:	5d                   	pop    ebp
1002544b:	c3                   	ret
