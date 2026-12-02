
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10107830 <.text+0x106830>:
10107830:	55                   	push   ebp
10107831:	8b ec                	mov    ebp,esp
10107833:	56                   	push   esi
10107834:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10107837:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1010783a:	85 f6                	test   esi,esi
1010783c:	75 13                	jne    0x10107851
1010783e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10107844:	85 c0                	test   eax,eax
10107846:	74 06                	je     0x1010784e
10107848:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1010784e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10107851:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10107857:	85 c9                	test   ecx,ecx
10107859:	74 07                	je     0x10107862
1010785b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1010785e:	85 c0                	test   eax,eax
10107860:	75 27                	jne    0x10107889
10107862:	68 1c 01 00 00       	push   0x11c
10107867:	51                   	push   ecx
10107868:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1010786e:	83 c4 08             	add    esp,0x8
10107871:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10107874:	85 c0                	test   eax,eax
10107876:	74 0c                	je     0x10107884
10107878:	c7 00 d0 12 1e 10    	mov    DWORD PTR [eax],0x101e12d0
1010787e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10107881:	5e                   	pop    esi
10107882:	5d                   	pop    ebp
10107883:	c3                   	ret
10107884:	33 c0                	xor    eax,eax
10107886:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10107889:	5e                   	pop    esi
1010788a:	5d                   	pop    ebp
1010788b:	c3                   	ret
