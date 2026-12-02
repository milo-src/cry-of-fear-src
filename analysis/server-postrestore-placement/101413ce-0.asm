
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

101413ce <.text+0x1403ce>:
101413ce:	53                   	push   ebx
101413cf:	8b d8                	mov    ebx,eax
101413d1:	c1 e0 08             	shl    eax,0x8
101413d4:	8b 54 24 08          	mov    edx,DWORD PTR [esp+0x8]
101413d8:	f7 c2 03 00 00 00    	test   edx,0x3
101413de:	74 15                	je     0x101413f5
101413e0:	8a 0a                	mov    cl,BYTE PTR [edx]
101413e2:	83 c2 01             	add    edx,0x1
101413e5:	3a cb                	cmp    cl,bl
101413e7:	74 59                	je     0x10141442
101413e9:	84 c9                	test   cl,cl
101413eb:	74 51                	je     0x1014143e
101413ed:	f7 c2 03 00 00 00    	test   edx,0x3
101413f3:	75 eb                	jne    0x101413e0
101413f5:	0b d8                	or     ebx,eax
101413f7:	57                   	push   edi
101413f8:	8b c3                	mov    eax,ebx
101413fa:	c1 e3 10             	shl    ebx,0x10
101413fd:	56                   	push   esi
101413fe:	0b d8                	or     ebx,eax
10141400:	8b 0a                	mov    ecx,DWORD PTR [edx]
10141402:	bf ff fe fe 7e       	mov    edi,0x7efefeff
10141407:	8b c1                	mov    eax,ecx
10141409:	8b f7                	mov    esi,edi
1014140b:	33 cb                	xor    ecx,ebx
1014140d:	03 f0                	add    esi,eax
1014140f:	03 f9                	add    edi,ecx
10141411:	83 f1 ff             	xor    ecx,0xffffffff
10141414:	83 f0 ff             	xor    eax,0xffffffff
10141417:	33 cf                	xor    ecx,edi
10141419:	33 c6                	xor    eax,esi
1014141b:	83 c2 04             	add    edx,0x4
1014141e:	81 e1 00 01 01 81    	and    ecx,0x81010100
10141424:	75 21                	jne    0x10141447
10141426:	25 00 01 01 81       	and    eax,0x81010100
1014142b:	74 d3                	je     0x10141400
1014142d:	25 00 01 01 01       	and    eax,0x1010100
10141432:	75 08                	jne    0x1014143c
10141434:	81 e6 00 00 00 80    	and    esi,0x80000000
1014143a:	75 c4                	jne    0x10141400
1014143c:	5e                   	pop    esi
1014143d:	5f                   	pop    edi
1014143e:	5b                   	pop    ebx
1014143f:	33 c0                	xor    eax,eax
10141441:	c3                   	ret
10141442:	8d 42 ff             	lea    eax,[edx-0x1]
10141445:	5b                   	pop    ebx
10141446:	c3                   	ret
10141447:	8b 42 fc             	mov    eax,DWORD PTR [edx-0x4]
1014144a:	3a c3                	cmp    al,bl
1014144c:	74 36                	je     0x10141484
1014144e:	84 c0                	test   al,al
10141450:	74 ea                	je     0x1014143c
10141452:	3a e3                	cmp    ah,bl
10141454:	74 27                	je     0x1014147d
10141456:	84 e4                	test   ah,ah
10141458:	74 e2                	je     0x1014143c
1014145a:	c1 e8 10             	shr    eax,0x10
1014145d:	3a c3                	cmp    al,bl
1014145f:	74 15                	je     0x10141476
10141461:	84 c0                	test   al,al
10141463:	74 d7                	je     0x1014143c
10141465:	3a e3                	cmp    ah,bl
10141467:	74 06                	je     0x1014146f
10141469:	84 e4                	test   ah,ah
1014146b:	74 cf                	je     0x1014143c
1014146d:	eb 91                	jmp    0x10141400
1014146f:	5e                   	pop    esi
10141470:	5f                   	pop    edi
10141471:	8d 42 ff             	lea    eax,[edx-0x1]
10141474:	5b                   	pop    ebx
10141475:	c3                   	ret
10141476:	8d 42 fe             	lea    eax,[edx-0x2]
10141479:	5e                   	pop    esi
1014147a:	5f                   	pop    edi
1014147b:	5b                   	pop    ebx
1014147c:	c3                   	ret
1014147d:	8d 42 fd             	lea    eax,[edx-0x3]
10141480:	5e                   	pop    esi
10141481:	5f                   	pop    edi
10141482:	5b                   	pop    ebx
10141483:	c3                   	ret
10141484:	8d 42 fc             	lea    eax,[edx-0x4]
10141487:	5e                   	pop    esi
10141488:	5f                   	pop    edi
10141489:	5b                   	pop    ebx
1014148a:	c3                   	ret
