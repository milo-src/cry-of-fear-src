
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1000fd40 <.text+0xed40>:
1000fd40:	55                   	push   ebp
1000fd41:	8b ec                	mov    ebp,esp
1000fd43:	56                   	push   esi
1000fd44:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1000fd47:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1000fd4a:	85 f6                	test   esi,esi
1000fd4c:	75 13                	jne    0x1000fd61
1000fd4e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1000fd54:	85 c0                	test   eax,eax
1000fd56:	74 06                	je     0x1000fd5e
1000fd58:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1000fd5e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1000fd61:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1000fd67:	85 c9                	test   ecx,ecx
1000fd69:	74 07                	je     0x1000fd72
1000fd6b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1000fd6e:	85 c0                	test   eax,eax
1000fd70:	75 27                	jne    0x1000fd99
1000fd72:	68 80 01 00 00       	push   0x180
1000fd77:	51                   	push   ecx
1000fd78:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1000fd7e:	83 c4 08             	add    esp,0x8
1000fd81:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1000fd84:	85 c0                	test   eax,eax
1000fd86:	74 0c                	je     0x1000fd94
1000fd88:	c7 00 10 43 1a 10    	mov    DWORD PTR [eax],0x101a4310
1000fd8e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1000fd91:	5e                   	pop    esi
1000fd92:	5d                   	pop    ebp
1000fd93:	c3                   	ret
1000fd94:	33 c0                	xor    eax,eax
1000fd96:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1000fd99:	5e                   	pop    esi
1000fd9a:	5d                   	pop    ebp
1000fd9b:	c3                   	ret
