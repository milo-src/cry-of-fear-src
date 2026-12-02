
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1008fa40 <.text+0x8ea40>:
1008fa40:	55                   	push   ebp
1008fa41:	8b ec                	mov    ebp,esp
1008fa43:	56                   	push   esi
1008fa44:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1008fa47:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008fa4a:	85 f6                	test   esi,esi
1008fa4c:	75 13                	jne    0x1008fa61
1008fa4e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1008fa54:	85 c0                	test   eax,eax
1008fa56:	74 06                	je     0x1008fa5e
1008fa58:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1008fa5e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008fa61:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1008fa67:	85 c9                	test   ecx,ecx
1008fa69:	74 07                	je     0x1008fa72
1008fa6b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1008fa6e:	85 c0                	test   eax,eax
1008fa70:	75 27                	jne    0x1008fa99
1008fa72:	68 f8 00 00 00       	push   0xf8
1008fa77:	51                   	push   ecx
1008fa78:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1008fa7e:	83 c4 08             	add    esp,0x8
1008fa81:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1008fa84:	85 c0                	test   eax,eax
1008fa86:	74 0c                	je     0x1008fa94
1008fa88:	c7 00 68 a5 1c 10    	mov    DWORD PTR [eax],0x101ca568
1008fa8e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1008fa91:	5e                   	pop    esi
1008fa92:	5d                   	pop    ebp
1008fa93:	c3                   	ret
1008fa94:	33 c0                	xor    eax,eax
1008fa96:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1008fa99:	5e                   	pop    esi
1008fa9a:	5d                   	pop    ebp
1008fa9b:	c3                   	ret
