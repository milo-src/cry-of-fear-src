
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

101135e0 <.text+0x1125e0>:
101135e0:	55                   	push   ebp
101135e1:	8b ec                	mov    ebp,esp
101135e3:	56                   	push   esi
101135e4:	57                   	push   edi
101135e5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
101135e8:	be 30 21 1a 10       	mov    esi,0x101a2130
101135ed:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101135f0:	8b 10                	mov    edx,DWORD PTR [eax]
101135f2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101135f7:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
101135fd:	0f 1f 00             	nop    DWORD PTR [eax]
10113600:	8a 02                	mov    al,BYTE PTR [edx]
10113602:	3a 06                	cmp    al,BYTE PTR [esi]
10113604:	75 1a                	jne    0x10113620
10113606:	84 c0                	test   al,al
10113608:	74 12                	je     0x1011361c
1011360a:	8a 42 01             	mov    al,BYTE PTR [edx+0x1]
1011360d:	3a 46 01             	cmp    al,BYTE PTR [esi+0x1]
10113610:	75 0e                	jne    0x10113620
10113612:	83 c2 02             	add    edx,0x2
10113615:	83 c6 02             	add    esi,0x2
10113618:	84 c0                	test   al,al
1011361a:	75 e4                	jne    0x10113600
1011361c:	33 c0                	xor    eax,eax
1011361e:	eb 05                	jmp    0x10113625
10113620:	1b c0                	sbb    eax,eax
10113622:	83 c8 01             	or     eax,0x1
10113625:	85 c0                	test   eax,eax
10113627:	75 06                	jne    0x1011362f
10113629:	57                   	push   edi
1011362a:	e8 11 67 ff ff       	call   0x10109d40
1011362f:	5f                   	pop    edi
10113630:	5e                   	pop    esi
10113631:	5d                   	pop    ebp
10113632:	c2 04 00             	ret    0x4
