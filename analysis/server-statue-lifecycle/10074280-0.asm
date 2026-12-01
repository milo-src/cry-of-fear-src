
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10074280 <.text+0x73280>:
10074280:	55                   	push   ebp
10074281:	8b ec                	mov    ebp,esp
10074283:	56                   	push   esi
10074284:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10074287:	ba dc a8 1b 10       	mov    edx,0x101ba8dc
1007428c:	57                   	push   edi
1007428d:	8b f9                	mov    edi,ecx
1007428f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074292:	8a 08                	mov    cl,BYTE PTR [eax]
10074294:	3a 0a                	cmp    cl,BYTE PTR [edx]
10074296:	75 1a                	jne    0x100742b2
10074298:	84 c9                	test   cl,cl
1007429a:	74 12                	je     0x100742ae
1007429c:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1007429f:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
100742a2:	75 0e                	jne    0x100742b2
100742a4:	83 c0 02             	add    eax,0x2
100742a7:	83 c2 02             	add    edx,0x2
100742aa:	84 c9                	test   cl,cl
100742ac:	75 e4                	jne    0x10074292
100742ae:	33 c0                	xor    eax,eax
100742b0:	eb 05                	jmp    0x100742b7
100742b2:	1b c0                	sbb    eax,eax
100742b4:	83 c8 01             	or     eax,0x1
100742b7:	85 c0                	test   eax,eax
100742b9:	75 1e                	jne    0x100742d9
100742bb:	ff 76 08             	push   DWORD PTR [esi+0x8]
100742be:	e8 9b 72 0f 00       	call   0x1016b55e
100742c3:	83 c4 04             	add    esp,0x4
100742c6:	89 87 00 01 00 00    	mov    DWORD PTR [edi+0x100],eax
100742cc:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100742d3:	5f                   	pop    edi
100742d4:	5e                   	pop    esi
100742d5:	5d                   	pop    ebp
100742d6:	c2 04 00             	ret    0x4
100742d9:	56                   	push   esi
100742da:	8b cf                	mov    ecx,edi
100742dc:	e8 bf 98 f9 ff       	call   0x1000dba0
100742e1:	5f                   	pop    edi
100742e2:	5e                   	pop    esi
100742e3:	5d                   	pop    ebp
100742e4:	c2 04 00             	ret    0x4
