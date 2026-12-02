
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10090760 <.text+0x8f760>:
10090760:	55                   	push   ebp
10090761:	8b ec                	mov    ebp,esp
10090763:	56                   	push   esi
10090764:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10090767:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1009076a:	85 f6                	test   esi,esi
1009076c:	75 13                	jne    0x10090781
1009076e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10090774:	85 c0                	test   eax,eax
10090776:	74 06                	je     0x1009077e
10090778:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1009077e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10090781:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10090787:	85 c9                	test   ecx,ecx
10090789:	74 07                	je     0x10090792
1009078b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1009078e:	85 c0                	test   eax,eax
10090790:	75 27                	jne    0x100907b9
10090792:	68 dc 00 00 00       	push   0xdc
10090797:	51                   	push   ecx
10090798:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1009079e:	83 c4 08             	add    esp,0x8
100907a1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100907a4:	85 c0                	test   eax,eax
100907a6:	74 0c                	je     0x100907b4
100907a8:	c7 00 5c 81 1c 10    	mov    DWORD PTR [eax],0x101c815c
100907ae:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100907b1:	5e                   	pop    esi
100907b2:	5d                   	pop    ebp
100907b3:	c3                   	ret
100907b4:	33 c0                	xor    eax,eax
100907b6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100907b9:	5e                   	pop    esi
100907ba:	5d                   	pop    ebp
100907bb:	c3                   	ret
