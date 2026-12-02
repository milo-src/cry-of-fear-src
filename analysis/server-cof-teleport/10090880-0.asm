
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10090880 <.text+0x8f880>:
10090880:	55                   	push   ebp
10090881:	8b ec                	mov    ebp,esp
10090883:	56                   	push   esi
10090884:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10090887:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1009088a:	85 f6                	test   esi,esi
1009088c:	75 13                	jne    0x100908a1
1009088e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10090894:	85 c0                	test   eax,eax
10090896:	74 06                	je     0x1009089e
10090898:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1009089e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100908a1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100908a7:	85 c9                	test   ecx,ecx
100908a9:	74 07                	je     0x100908b2
100908ab:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100908ae:	85 c0                	test   eax,eax
100908b0:	75 27                	jne    0x100908d9
100908b2:	68 dc 00 00 00       	push   0xdc
100908b7:	51                   	push   ecx
100908b8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100908be:	83 c4 08             	add    esp,0x8
100908c1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100908c4:	85 c0                	test   eax,eax
100908c6:	74 0c                	je     0x100908d4
100908c8:	c7 00 94 48 1c 10    	mov    DWORD PTR [eax],0x101c4894
100908ce:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100908d1:	5e                   	pop    esi
100908d2:	5d                   	pop    ebp
100908d3:	c3                   	ret
100908d4:	33 c0                	xor    eax,eax
100908d6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100908d9:	5e                   	pop    esi
100908da:	5d                   	pop    ebp
100908db:	c3                   	ret
