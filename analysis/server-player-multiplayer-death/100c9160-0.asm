
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c9160 <.text+0xc8160>:
100c9160:	55                   	push   ebp
100c9161:	8b ec                	mov    ebp,esp
100c9163:	8b 01                	mov    eax,DWORD PTR [ecx]
100c9165:	53                   	push   ebx
100c9166:	8b 5d 0c             	mov    ebx,DWORD PTR [ebp+0xc]
100c9169:	56                   	push   esi
100c916a:	57                   	push   edi
100c916b:	ff 75 10             	push   DWORD PTR [ebp+0x10]
100c916e:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100c9171:	53                   	push   ebx
100c9172:	57                   	push   edi
100c9173:	ff 50 78             	call   DWORD PTR [eax+0x78]
100c9176:	ff 87 50 26 00 00    	inc    DWORD PTR [edi+0x2650]
100c917c:	51                   	push   ecx
100c917d:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100c9184:	6a 03                	push   0x3
100c9186:	57                   	push   edi
100c9187:	57                   	push   edi
100c9188:	68 9c 63 1d 10       	push   0x101d639c
100c918d:	e8 5e 8e 03 00       	call   0x10101ff0
100c9192:	8b 83 0c 02 00 00    	mov    eax,DWORD PTR [ebx+0x20c]
100c9198:	83 c4 14             	add    esp,0x14
100c919b:	85 c0                	test   eax,eax
100c919d:	75 12                	jne    0x100c91b1
100c919f:	50                   	push   eax
100c91a0:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100c91a6:	83 c4 04             	add    esp,0x4
100c91a9:	85 c0                	test   eax,eax
100c91ab:	75 04                	jne    0x100c91b1
100c91ad:	33 f6                	xor    esi,esi
100c91af:	eb 0e                	jmp    0x100c91bf
100c91b1:	8b 70 7c             	mov    esi,DWORD PTR [eax+0x7c]
100c91b4:	85 f6                	test   esi,esi
100c91b6:	74 07                	je     0x100c91bf
100c91b8:	8b 06                	mov    eax,DWORD PTR [esi]
100c91ba:	8b ce                	mov    ecx,esi
100c91bc:	ff 50 50             	call   DWORD PTR [eax+0x50]
100c91bf:	39 5f 04             	cmp    DWORD PTR [edi+0x4],ebx
100c91c2:	74 2b                	je     0x100c91ef
100c91c4:	85 f6                	test   esi,esi
100c91c6:	74 27                	je     0x100c91ef
100c91c8:	8b 06                	mov    eax,DWORD PTR [esi]
100c91ca:	8b ce                	mov    ecx,esi
100c91cc:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100c91d2:	85 c0                	test   eax,eax
100c91d4:	74 19                	je     0x100c91ef
100c91d6:	51                   	push   ecx
100c91d7:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100c91de:	6a 03                	push   0x3
100c91e0:	56                   	push   esi
100c91e1:	56                   	push   esi
100c91e2:	68 ac 63 1d 10       	push   0x101d63ac
100c91e7:	e8 04 8e 03 00       	call   0x10101ff0
100c91ec:	83 c4 14             	add    esp,0x14
100c91ef:	5f                   	pop    edi
100c91f0:	5e                   	pop    esi
100c91f1:	5b                   	pop    ebx
100c91f2:	5d                   	pop    ebp
100c91f3:	c2 0c 00             	ret    0xc
