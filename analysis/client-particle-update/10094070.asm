
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10094070 <.text+0x93070>:
10094070:	55                   	push   ebp
10094071:	8b ec                	mov    ebp,esp
10094073:	83 ec 0c             	sub    esp,0xc
10094076:	53                   	push   ebx
10094077:	56                   	push   esi
10094078:	57                   	push   edi
10094079:	8b f9                	mov    edi,ecx
1009407b:	89 7d f8             	mov    DWORD PTR [ebp-0x8],edi
1009407e:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
10094084:	8b 37                	mov    esi,DWORD PTR [edi]
10094086:	33 db                	xor    ebx,ebx
10094088:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1009408b:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10094090:	f3 0f 5c 47 04       	subss  xmm0,DWORD PTR [edi+0x4]
10094095:	6a 01                	push   0x1
10094097:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
1009409c:	e8 7f ff ff ff       	call   0x10094020
100940a1:	83 c4 04             	add    esp,0x4
100940a4:	85 f6                	test   esi,esi
100940a6:	74 64                	je     0x1009410c
100940a8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
100940af:	00 
100940b0:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
100940b5:	83 ec 08             	sub    esp,0x8
100940b8:	8b 06                	mov    eax,DWORD PTR [esi]
100940ba:	8b ce                	mov    ecx,esi
100940bc:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
100940c2:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100940c7:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100940cc:	ff 10                	call   DWORD PTR [eax]
100940ce:	8b 7e 08             	mov    edi,DWORD PTR [esi+0x8]
100940d1:	85 c0                	test   eax,eax
100940d3:	74 1b                	je     0x100940f0
100940d5:	6a 0c                	push   0xc
100940d7:	56                   	push   esi
100940d8:	e8 c7 01 02 00       	call   0x100b42a4
100940dd:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
100940e0:	83 c4 08             	add    esp,0x8
100940e3:	85 db                	test   ebx,ebx
100940e5:	74 05                	je     0x100940ec
100940e7:	89 7b 08             	mov    DWORD PTR [ebx+0x8],edi
100940ea:	eb 09                	jmp    0x100940f5
100940ec:	89 38                	mov    DWORD PTR [eax],edi
100940ee:	eb 05                	jmp    0x100940f5
100940f0:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
100940f3:	8b de                	mov    ebx,esi
100940f5:	8b f7                	mov    esi,edi
100940f7:	85 ff                	test   edi,edi
100940f9:	75 b5                	jne    0x100940b0
100940fb:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10094100:	5f                   	pop    edi
10094101:	5e                   	pop    esi
10094102:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10094107:	5b                   	pop    ebx
10094108:	8b e5                	mov    esp,ebp
1009410a:	5d                   	pop    ebp
1009410b:	c3                   	ret
1009410c:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10094111:	f3 0f 11 47 04       	movss  DWORD PTR [edi+0x4],xmm0
10094116:	5f                   	pop    edi
10094117:	5e                   	pop    esi
10094118:	5b                   	pop    ebx
10094119:	8b e5                	mov    esp,ebp
1009411b:	5d                   	pop    ebp
1009411c:	c3                   	ret
