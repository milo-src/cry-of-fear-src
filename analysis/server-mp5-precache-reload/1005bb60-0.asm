
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005bb60 <.text+0x5ab60>:
1005bb60:	56                   	push   esi
1005bb61:	8b f1                	mov    esi,ecx
1005bb63:	8b 96 dc 01 00 00    	mov    edx,DWORD PTR [esi+0x1dc]
1005bb69:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005bb6f:	8b 8c 90 40 25 00 00 	mov    ecx,DWORD PTR [eax+edx*4+0x2540]
1005bb76:	85 c9                	test   ecx,ecx
1005bb78:	0f 8e d7 00 00 00    	jle    0x1005bc55
1005bb7e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005bb83:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1005bb8a:	00 
1005bb8b:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
1005bb8e:	0f 87 c1 00 00 00    	ja     0x1005bc55
1005bb94:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1005bb9a:	83 f8 01             	cmp    eax,0x1
1005bb9d:	0f 84 b2 00 00 00    	je     0x1005bc55
1005bba3:	83 f8 02             	cmp    eax,0x2
1005bba6:	0f 8f a9 00 00 00    	jg     0x1005bc55
1005bbac:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1005bbb3:	0f 85 9c 00 00 00    	jne    0x1005bc55
1005bbb9:	8b 96 e4 01 00 00    	mov    edx,DWORD PTR [esi+0x1e4]
1005bbbf:	b8 1e 00 00 00       	mov    eax,0x1e
1005bbc4:	2b c2                	sub    eax,edx
1005bbc6:	3b c1                	cmp    eax,ecx
1005bbc8:	7d 08                	jge    0x1005bbd2
1005bbca:	85 c0                	test   eax,eax
1005bbcc:	0f 84 83 00 00 00    	je     0x1005bc55
1005bbd2:	80 be a4 01 00 00 00 	cmp    BYTE PTR [esi+0x1a4],0x0
1005bbd9:	75 7a                	jne    0x1005bc55
1005bbdb:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1005bbe2:	74 09                	je     0x1005bbed
1005bbe4:	c6 86 a4 01 00 00 01 	mov    BYTE PTR [esi+0x1a4],0x1
1005bbeb:	5e                   	pop    esi
1005bbec:	c3                   	ret
1005bbed:	c7 86 38 01 00 00 00 	mov    DWORD PTR [esi+0x138],0x0
1005bbf4:	00 00 00 
1005bbf7:	c7 86 28 01 00 00 02 	mov    DWORD PTR [esi+0x128],0x2
1005bbfe:	00 00 00 
1005bc01:	c7 86 e4 01 00 00 00 	mov    DWORD PTR [esi+0x1e4],0x0
1005bc08:	00 00 00 
1005bc0b:	6a 00                	push   0x0
1005bc0d:	6a 00                	push   0x0
1005bc0f:	51                   	push   ecx
1005bc10:	c7 04 24 00 00 40 40 	mov    DWORD PTR [esp],0x40400000
1005bc17:	8b ce                	mov    ecx,esi
1005bc19:	85 d2                	test   edx,edx
1005bc1b:	74 1d                	je     0x1005bc3a
1005bc1d:	6a 02                	push   0x2
1005bc1f:	6a 1e                	push   0x1e
1005bc21:	e8 3a 09 0c 00       	call   0x1011c560
1005bc26:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1005bc2c:	6a 00                	push   0x0
1005bc2e:	68 f4 45 1b 10       	push   0x101b45f4
1005bc33:	e8 08 e6 08 00       	call   0x100ea240
1005bc38:	5e                   	pop    esi
1005bc39:	c3                   	ret
1005bc3a:	6a 03                	push   0x3
1005bc3c:	6a 1e                	push   0x1e
1005bc3e:	e8 1d 09 0c 00       	call   0x1011c560
1005bc43:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1005bc49:	6a 00                	push   0x0
1005bc4b:	68 00 46 1b 10       	push   0x101b4600
1005bc50:	e8 eb e5 08 00       	call   0x100ea240
1005bc55:	5e                   	pop    esi
1005bc56:	c3                   	ret
