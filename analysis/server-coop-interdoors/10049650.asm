
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10049650 <.text+0x48650>:
10049650:	55                   	push   ebp
10049651:	8b ec                	mov    ebp,esp
10049653:	56                   	push   esi
10049654:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10049657:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1004965a:	85 f6                	test   esi,esi
1004965c:	75 13                	jne    0x10049671
1004965e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10049664:	85 c0                	test   eax,eax
10049666:	74 06                	je     0x1004966e
10049668:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1004966e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10049671:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10049677:	85 c9                	test   ecx,ecx
10049679:	74 07                	je     0x10049682
1004967b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1004967e:	85 c0                	test   eax,eax
10049680:	75 27                	jne    0x100496a9
10049682:	68 34 01 00 00       	push   0x134
10049687:	51                   	push   ecx
10049688:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1004968e:	83 c4 08             	add    esp,0x8
10049691:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10049694:	85 c0                	test   eax,eax
10049696:	74 0c                	je     0x100496a4
10049698:	c7 00 60 10 1b 10    	mov    DWORD PTR [eax],0x101b1060
1004969e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100496a1:	5e                   	pop    esi
100496a2:	5d                   	pop    ebp
100496a3:	c3                   	ret
100496a4:	33 c0                	xor    eax,eax
100496a6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100496a9:	5e                   	pop    esi
100496aa:	5d                   	pop    ebp
100496ab:	c3                   	ret
