
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1006f090 <.text+0x6e090>:
1006f090:	55                   	push   ebp
1006f091:	8b ec                	mov    ebp,esp
1006f093:	83 ec 08             	sub    esp,0x8
1006f096:	53                   	push   ebx
1006f097:	8b 1d 18 a3 13 10    	mov    ebx,DWORD PTR ds:0x1013a318
1006f09d:	56                   	push   esi
1006f09e:	57                   	push   edi
1006f09f:	ff d3                	call   ebx
1006f0a1:	85 c0                	test   eax,eax
1006f0a3:	74 49                	je     0x1006f0ee
1006f0a5:	ff d3                	call   ebx
1006f0a7:	8b c8                	mov    ecx,eax
1006f0a9:	8b 10                	mov    edx,DWORD PTR [eax]
1006f0ab:	ff 52 2c             	call   DWORD PTR [edx+0x2c]
1006f0ae:	8b f8                	mov    edi,eax
1006f0b0:	ff d3                	call   ebx
1006f0b2:	8b c8                	mov    ecx,eax
1006f0b4:	8b 10                	mov    edx,DWORD PTR [eax]
1006f0b6:	ff 52 2c             	call   DWORD PTR [edx+0x2c]
1006f0b9:	85 c0                	test   eax,eax
1006f0bb:	7e 31                	jle    0x1006f0ee
1006f0bd:	33 f6                	xor    esi,esi
1006f0bf:	85 ff                	test   edi,edi
1006f0c1:	7e 2b                	jle    0x1006f0ee
1006f0c3:	ff d3                	call   ebx
1006f0c5:	56                   	push   esi
1006f0c6:	8d 4d f8             	lea    ecx,[ebp-0x8]
1006f0c9:	51                   	push   ecx
1006f0ca:	8b 10                	mov    edx,DWORD PTR [eax]
1006f0cc:	8b c8                	mov    ecx,eax
1006f0ce:	ff 52 30             	call   DWORD PTR [edx+0x30]
1006f0d1:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1006f0d4:	25 00 00 f0 00       	and    eax,0xf00000
1006f0d9:	3d 00 00 70 00       	cmp    eax,0x700000
1006f0de:	75 09                	jne    0x1006f0e9
1006f0e0:	81 7d f8 ca d6 29 00 	cmp    DWORD PTR [ebp-0x8],0x29d6ca
1006f0e7:	74 0e                	je     0x1006f0f7
1006f0e9:	46                   	inc    esi
1006f0ea:	3b f7                	cmp    esi,edi
1006f0ec:	7c d5                	jl     0x1006f0c3
1006f0ee:	5f                   	pop    edi
1006f0ef:	5e                   	pop    esi
1006f0f0:	33 c0                	xor    eax,eax
1006f0f2:	5b                   	pop    ebx
1006f0f3:	8b e5                	mov    esp,ebp
1006f0f5:	5d                   	pop    ebp
1006f0f6:	c3                   	ret
1006f0f7:	5f                   	pop    edi
1006f0f8:	5e                   	pop    esi
1006f0f9:	b8 01 00 00 00       	mov    eax,0x1
1006f0fe:	5b                   	pop    ebx
1006f0ff:	8b e5                	mov    esp,ebp
1006f101:	5d                   	pop    ebp
1006f102:	c3                   	ret
