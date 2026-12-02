
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100adea0 <.text+0xacea0>:
100adea0:	55                   	push   ebp
100adea1:	8b ec                	mov    ebp,esp
100adea3:	56                   	push   esi
100adea4:	57                   	push   edi
100adea5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100adea8:	be dc ec 1b 10       	mov    esi,0x101becdc
100adead:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100adeb0:	8b 10                	mov    edx,DWORD PTR [eax]
100adeb2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100adeb7:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
100adebd:	0f 1f 00             	nop    DWORD PTR [eax]
100adec0:	8a 02                	mov    al,BYTE PTR [edx]
100adec2:	3a 06                	cmp    al,BYTE PTR [esi]
100adec4:	75 1a                	jne    0x100adee0
100adec6:	84 c0                	test   al,al
100adec8:	74 12                	je     0x100adedc
100adeca:	8a 42 01             	mov    al,BYTE PTR [edx+0x1]
100adecd:	3a 46 01             	cmp    al,BYTE PTR [esi+0x1]
100aded0:	75 0e                	jne    0x100adee0
100aded2:	83 c2 02             	add    edx,0x2
100aded5:	83 c6 02             	add    esi,0x2
100aded8:	84 c0                	test   al,al
100adeda:	75 e4                	jne    0x100adec0
100adedc:	33 c0                	xor    eax,eax
100adede:	eb 05                	jmp    0x100adee5
100adee0:	1b c0                	sbb    eax,eax
100adee2:	83 c8 01             	or     eax,0x1
100adee5:	85 c0                	test   eax,eax
100adee7:	74 08                	je     0x100adef1
100adee9:	6a 01                	push   0x1
100adeeb:	57                   	push   edi
100adeec:	e8 5f f2 ff ff       	call   0x100ad150
100adef1:	5f                   	pop    edi
100adef2:	5e                   	pop    esi
100adef3:	5d                   	pop    ebp
100adef4:	c2 04 00             	ret    0x4
