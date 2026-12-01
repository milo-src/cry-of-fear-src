
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b8240 <.text+0xb7240>:
100b8240:	55                   	push   ebp
100b8241:	8b ec                	mov    ebp,esp
100b8243:	83 ec 0c             	sub    esp,0xc
100b8246:	56                   	push   esi
100b8247:	8b 75 14             	mov    esi,DWORD PTR [ebp+0x14]
100b824a:	8a 06                	mov    al,BYTE PTR [esi]
100b824c:	3c 30                	cmp    al,0x30
100b824e:	7c 04                	jl     0x100b8254
100b8250:	3c 39                	cmp    al,0x39
100b8252:	7e 04                	jle    0x100b8258
100b8254:	3c 2d                	cmp    al,0x2d
100b8256:	75 32                	jne    0x100b828a
100b8258:	8d 45 f4             	lea    eax,[ebp-0xc]
100b825b:	56                   	push   esi
100b825c:	50                   	push   eax
100b825d:	e8 2e 23 06 00       	call   0x1011a590
100b8262:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100b8265:	83 c4 08             	add    esp,0x8
100b8268:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
100b826d:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100b8271:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
100b8276:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100b827b:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100b8280:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100b8285:	5e                   	pop    esi
100b8286:	8b e5                	mov    esp,ebp
100b8288:	5d                   	pop    ebp
100b8289:	c3                   	ret
100b828a:	ff 75 10             	push   DWORD PTR [ebp+0x10]
100b828d:	56                   	push   esi
100b828e:	6a 00                	push   0x0
100b8290:	e8 6b 02 06 00       	call   0x10118500
100b8295:	83 c4 0c             	add    esp,0xc
100b8298:	85 c0                	test   eax,eax
100b829a:	74 15                	je     0x100b82b1
100b829c:	ff 75 10             	push   DWORD PTR [ebp+0x10]
100b829f:	8b 10                	mov    edx,DWORD PTR [eax]
100b82a1:	8b c8                	mov    ecx,eax
100b82a3:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100b82a6:	56                   	push   esi
100b82a7:	ff 52 1c             	call   DWORD PTR [edx+0x1c]
100b82aa:	8b c6                	mov    eax,esi
100b82ac:	5e                   	pop    esi
100b82ad:	8b e5                	mov    esp,ebp
100b82af:	5d                   	pop    ebp
100b82b0:	c3                   	ret
100b82b1:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
100b82b4:	56                   	push   esi
100b82b5:	8b 50 04             	mov    edx,DWORD PTR [eax+0x4]
100b82b8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b82bd:	8b 88 98 00 00 00    	mov    ecx,DWORD PTR [eax+0x98]
100b82c3:	8b 82 d0 01 00 00    	mov    eax,DWORD PTR [edx+0x1d0]
100b82c9:	03 c1                	add    eax,ecx
100b82cb:	50                   	push   eax
100b82cc:	8b 02                	mov    eax,DWORD PTR [edx]
100b82ce:	03 c1                	add    eax,ecx
100b82d0:	50                   	push   eax
100b82d1:	68 e0 2b 1d 10       	push   0x101d2be0
100b82d6:	6a 04                	push   0x4
100b82d8:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100b82de:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100b82e1:	83 c4 14             	add    esp,0x14
100b82e4:	f3 0f 10 05 34 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f34
100b82eb:	10 
100b82ec:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100b82f0:	f3 0f 10 05 38 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f38
100b82f7:	10 
100b82f8:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100b82fd:	f3 0f 10 05 3c 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f3c
100b8304:	10 
100b8305:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100b830a:	5e                   	pop    esi
100b830b:	8b e5                	mov    esp,ebp
100b830d:	5d                   	pop    ebp
100b830e:	c3                   	ret
