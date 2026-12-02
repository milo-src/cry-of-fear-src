
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b8110 <.text+0xb7110>:
100b8110:	55                   	push   ebp
100b8111:	8b ec                	mov    ebp,esp
100b8113:	83 ec 0c             	sub    esp,0xc
100b8116:	56                   	push   esi
100b8117:	8b 75 14             	mov    esi,DWORD PTR [ebp+0x14]
100b811a:	8a 06                	mov    al,BYTE PTR [esi]
100b811c:	3c 30                	cmp    al,0x30
100b811e:	7c 04                	jl     0x100b8124
100b8120:	3c 39                	cmp    al,0x39
100b8122:	7e 04                	jle    0x100b8128
100b8124:	3c 2d                	cmp    al,0x2d
100b8126:	75 32                	jne    0x100b815a
100b8128:	8d 45 f4             	lea    eax,[ebp-0xc]
100b812b:	56                   	push   esi
100b812c:	50                   	push   eax
100b812d:	e8 5e 24 06 00       	call   0x1011a590
100b8132:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100b8135:	83 c4 08             	add    esp,0x8
100b8138:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
100b813d:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100b8141:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
100b8146:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100b814b:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100b8150:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100b8155:	5e                   	pop    esi
100b8156:	8b e5                	mov    esp,ebp
100b8158:	5d                   	pop    ebp
100b8159:	c3                   	ret
100b815a:	ff 75 10             	push   DWORD PTR [ebp+0x10]
100b815d:	56                   	push   esi
100b815e:	6a 00                	push   0x0
100b8160:	e8 9b 03 06 00       	call   0x10118500
100b8165:	83 c4 0c             	add    esp,0xc
100b8168:	85 c0                	test   eax,eax
100b816a:	74 15                	je     0x100b8181
100b816c:	ff 75 10             	push   DWORD PTR [ebp+0x10]
100b816f:	8b 10                	mov    edx,DWORD PTR [eax]
100b8171:	8b c8                	mov    ecx,eax
100b8173:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100b8176:	56                   	push   esi
100b8177:	ff 52 18             	call   DWORD PTR [edx+0x18]
100b817a:	8b c6                	mov    eax,esi
100b817c:	5e                   	pop    esi
100b817d:	8b e5                	mov    esp,ebp
100b817f:	5d                   	pop    ebp
100b8180:	c3                   	ret
100b8181:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
100b8184:	56                   	push   esi
100b8185:	8b 50 04             	mov    edx,DWORD PTR [eax+0x4]
100b8188:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b818d:	8b 88 98 00 00 00    	mov    ecx,DWORD PTR [eax+0x98]
100b8193:	8b 82 d0 01 00 00    	mov    eax,DWORD PTR [edx+0x1d0]
100b8199:	03 c1                	add    eax,ecx
100b819b:	50                   	push   eax
100b819c:	8b 02                	mov    eax,DWORD PTR [edx]
100b819e:	03 c1                	add    eax,ecx
100b81a0:	50                   	push   eax
100b81a1:	68 a8 2b 1d 10       	push   0x101d2ba8
100b81a6:	6a 04                	push   0x4
100b81a8:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100b81ae:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100b81b1:	83 c4 14             	add    esp,0x14
100b81b4:	f3 0f 10 05 34 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f34
100b81bb:	10 
100b81bc:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100b81c0:	f3 0f 10 05 38 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f38
100b81c7:	10 
100b81c8:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100b81cd:	f3 0f 10 05 3c 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f3c
100b81d4:	10 
100b81d5:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100b81da:	5e                   	pop    esi
100b81db:	8b e5                	mov    esp,ebp
100b81dd:	5d                   	pop    ebp
100b81de:	c3                   	ret
