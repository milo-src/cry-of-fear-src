
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100db0a0 <.text+0xda0a0>:
100db0a0:	55                   	push   ebp
100db0a1:	8b ec                	mov    ebp,esp
100db0a3:	51                   	push   ecx
100db0a4:	8b c1                	mov    eax,ecx
100db0a6:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100db0a9:	53                   	push   ebx
100db0aa:	56                   	push   esi
100db0ab:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100db0ae:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100db0b4:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100db0ba:	8b 15 88 31 22 10    	mov    edx,DWORD PTR ds:0x10223188
100db0c0:	be 01 00 00 00       	mov    esi,0x1
100db0c5:	83 c4 04             	add    esp,0x4
100db0c8:	8b d8                	mov    ebx,eax
100db0ca:	39 b2 90 00 00 00    	cmp    DWORD PTR [edx+0x90],esi
100db0d0:	7c 4e                	jl     0x100db120
100db0d2:	57                   	push   edi
100db0d3:	56                   	push   esi
100db0d4:	e8 a7 e5 03 00       	call   0x10119680
100db0d9:	8b f8                	mov    edi,eax
100db0db:	83 c4 04             	add    esp,0x4
100db0de:	85 ff                	test   edi,edi
100db0e0:	74 2f                	je     0x100db111
100db0e2:	3b f3                	cmp    esi,ebx
100db0e4:	74 2b                	je     0x100db111
100db0e6:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100db0ec:	85 c9                	test   ecx,ecx
100db0ee:	74 21                	je     0x100db111
100db0f0:	8b 01                	mov    eax,DWORD PTR [ecx]
100db0f2:	57                   	push   edi
100db0f3:	ff 75 fc             	push   DWORD PTR [ebp-0x4]
100db0f6:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100db0fc:	83 f8 01             	cmp    eax,0x1
100db0ff:	75 10                	jne    0x100db111
100db101:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
100db104:	8b 07                	mov    eax,DWORD PTR [edi]
100db106:	8b cf                	mov    ecx,edi
100db108:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100db10b:	ff 90 84 00 00 00    	call   DWORD PTR [eax+0x84]
100db111:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100db116:	46                   	inc    esi
100db117:	3b b0 90 00 00 00    	cmp    esi,DWORD PTR [eax+0x90]
100db11d:	7e b4                	jle    0x100db0d3
100db11f:	5f                   	pop    edi
100db120:	5e                   	pop    esi
100db121:	5b                   	pop    ebx
100db122:	8b e5                	mov    esp,ebp
100db124:	5d                   	pop    ebp
100db125:	c2 08 00             	ret    0x8
