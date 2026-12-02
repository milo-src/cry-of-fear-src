
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001c150 <.text+0x1b150>:
1001c150:	68 a0 8c 1a 10       	push   0x101a8ca0
1001c155:	57                   	push   edi
1001c156:	e8 45 ea fe ff       	call   0x1000aba0
1001c15b:	83 c4 08             	add    esp,0x8
1001c15e:	85 c0                	test   eax,eax
1001c160:	0f 84 7e 00 00 00    	je     0x1001c1e4
1001c166:	53                   	push   ebx
1001c167:	e8 74 64 ff ff       	call   0x100125e0
1001c16c:	8b f0                	mov    esi,eax
1001c16e:	83 c4 04             	add    esp,0x4
1001c171:	85 f6                	test   esi,esi
1001c173:	0f 84 c7 0a 00 00    	je     0x1001cc40
1001c179:	8d 8e 70 03 00 00    	lea    ecx,[esi+0x370]
1001c17f:	e8 fc b5 ff ff       	call   0x10017780
1001c184:	85 c0                	test   eax,eax
1001c186:	0f 84 b4 0a 00 00    	je     0x1001cc40
1001c18c:	8d 8e 70 03 00 00    	lea    ecx,[esi+0x370]
1001c192:	e8 09 b6 ff ff       	call   0x100177a0
1001c197:	0f 57 c0             	xorps  xmm0,xmm0
1001c19a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1001c19d:	f3 0f 10 88 64 01 00 	movss  xmm1,DWORD PTR [eax+0x164]
1001c1a4:	00 
1001c1a5:	0f 2e c8             	ucomiss xmm1,xmm0
1001c1a8:	9f                   	lahf
1001c1a9:	f6 c4 44             	test   ah,0x44
1001c1ac:	0f 8b 8e 0a 00 00    	jnp    0x1001cc40
1001c1b2:	8d 8e 70 03 00 00    	lea    ecx,[esi+0x370]
1001c1b8:	e8 e3 b5 ff ff       	call   0x100177a0
1001c1bd:	51                   	push   ecx
1001c1be:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1001c1c5:	8b c8                	mov    ecx,eax
1001c1c7:	6a 03                	push   0x3
1001c1c9:	8b 10                	mov    edx,DWORD PTR [eax]
1001c1cb:	56                   	push   esi
1001c1cc:	56                   	push   esi
1001c1cd:	ff 92 e8 00 00 00    	call   DWORD PTR [edx+0xe8]
1001c1d3:	5f                   	pop    edi
1001c1d4:	5e                   	pop    esi
1001c1d5:	5b                   	pop    ebx
1001c1d6:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1001c1d9:	33 cd                	xor    ecx,ebp
1001c1db:	e8 d3 19 12 00       	call   0x1013dbb3
1001c1e0:	8b e5                	mov    esp,ebp
1001c1e2:	5d                   	pop    ebp
1001c1e3:	c3                   	ret
