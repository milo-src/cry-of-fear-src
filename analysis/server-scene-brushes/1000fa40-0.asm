
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1000fa40 <.text+0xea40>:
1000fa40:	55                   	push   ebp
1000fa41:	8b ec                	mov    ebp,esp
1000fa43:	56                   	push   esi
1000fa44:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1000fa47:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1000fa4a:	85 f6                	test   esi,esi
1000fa4c:	75 13                	jne    0x1000fa61
1000fa4e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1000fa54:	85 c0                	test   eax,eax
1000fa56:	74 06                	je     0x1000fa5e
1000fa58:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1000fa5e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1000fa61:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1000fa67:	85 c9                	test   ecx,ecx
1000fa69:	74 07                	je     0x1000fa72
1000fa6b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1000fa6e:	85 c0                	test   eax,eax
1000fa70:	75 27                	jne    0x1000fa99
1000fa72:	68 dc 00 00 00       	push   0xdc
1000fa77:	51                   	push   ecx
1000fa78:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1000fa7e:	83 c4 08             	add    esp,0x8
1000fa81:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1000fa84:	85 c0                	test   eax,eax
1000fa86:	74 0c                	je     0x1000fa94
1000fa88:	c7 00 d4 45 1a 10    	mov    DWORD PTR [eax],0x101a45d4
1000fa8e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1000fa91:	5e                   	pop    esi
1000fa92:	5d                   	pop    ebp
1000fa93:	c3                   	ret
1000fa94:	33 c0                	xor    eax,eax
1000fa96:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1000fa99:	5e                   	pop    esi
1000fa9a:	5d                   	pop    ebp
1000fa9b:	c3                   	ret
