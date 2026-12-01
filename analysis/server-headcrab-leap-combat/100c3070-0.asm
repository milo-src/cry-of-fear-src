
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c3070 <.text+0xc2070>:
100c3070:	55                   	push   ebp
100c3071:	8b ec                	mov    ebp,esp
100c3073:	53                   	push   ebx
100c3074:	57                   	push   edi
100c3075:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100c3078:	8b d9                	mov    ebx,ecx
100c307a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100c307d:	f3 0f 10 80 70 01 00 	movss  xmm0,DWORD PTR [eax+0x170]
100c3084:	00 
100c3085:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
100c308c:	9f                   	lahf
100c308d:	f6 c4 44             	test   ah,0x44
100c3090:	0f 8b 9a 00 00 00    	jnp    0x100c3130
100c3096:	8b 07                	mov    eax,DWORD PTR [edi]
100c3098:	8b cf                	mov    ecx,edi
100c309a:	56                   	push   esi
100c309b:	ff 50 50             	call   DWORD PTR [eax+0x50]
100c309e:	8b 13                	mov    edx,DWORD PTR [ebx]
100c30a0:	8b cb                	mov    ecx,ebx
100c30a2:	8b f0                	mov    esi,eax
100c30a4:	ff 52 50             	call   DWORD PTR [edx+0x50]
100c30a7:	3b f0                	cmp    esi,eax
100c30a9:	0f 84 80 00 00 00    	je     0x100c312f
100c30af:	8b 73 04             	mov    esi,DWORD PTR [ebx+0x4]
100c30b2:	f7 86 a8 01 00 00 00 	test   DWORD PTR [esi+0x1a8],0x200
100c30b9:	02 00 00 
100c30bc:	75 6a                	jne    0x100c3128
100c30be:	8b 03                	mov    eax,DWORD PTR [ebx]
100c30c0:	8b cb                	mov    ecx,ebx
100c30c2:	8b b6 0c 02 00 00    	mov    esi,DWORD PTR [esi+0x20c]
100c30c8:	ff 90 48 02 00 00    	call   DWORD PTR [eax+0x248]
100c30ce:	50                   	push   eax
100c30cf:	8b 03                	mov    eax,DWORD PTR [ebx]
100c30d1:	6a 00                	push   0x0
100c30d3:	51                   	push   ecx
100c30d4:	8b cb                	mov    ecx,ebx
100c30d6:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
100c30dd:	8b 80 4c 02 00 00    	mov    eax,DWORD PTR [eax+0x24c]
100c30e3:	ff d0                	call   eax
100c30e5:	51                   	push   ecx
100c30e6:	d9 1c 24             	fstp   DWORD PTR [esp]
100c30e9:	6a 00                	push   0x0
100c30eb:	6a 00                	push   0x0
100c30ed:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100c30f3:	83 c4 08             	add    esp,0x8
100c30f6:	8b 04 85 8c 77 21 10 	mov    eax,DWORD PTR [eax*4+0x1021778c]
100c30fd:	50                   	push   eax
100c30fe:	6a 01                	push   0x1
100c3100:	56                   	push   esi
100c3101:	e8 ea 98 03 00       	call   0x100fc9f0
100c3106:	8b 03                	mov    eax,DWORD PTR [ebx]
100c3108:	83 c4 1c             	add    esp,0x1c
100c310b:	8b 3f                	mov    edi,DWORD PTR [edi]
100c310d:	8b cb                	mov    ecx,ebx
100c310f:	8b 73 04             	mov    esi,DWORD PTR [ebx+0x4]
100c3112:	8b 80 44 02 00 00    	mov    eax,DWORD PTR [eax+0x244]
100c3118:	6a 04                	push   0x4
100c311a:	ff d0                	call   eax
100c311c:	51                   	push   ecx
100c311d:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
100c3120:	d9 1c 24             	fstp   DWORD PTR [esp]
100c3123:	56                   	push   esi
100c3124:	56                   	push   esi
100c3125:	ff 57 64             	call   DWORD PTR [edi+0x64]
100c3128:	c7 43 7c 00 00 00 00 	mov    DWORD PTR [ebx+0x7c],0x0
100c312f:	5e                   	pop    esi
100c3130:	5f                   	pop    edi
100c3131:	5b                   	pop    ebx
100c3132:	5d                   	pop    ebp
100c3133:	c2 04 00             	ret    0x4
