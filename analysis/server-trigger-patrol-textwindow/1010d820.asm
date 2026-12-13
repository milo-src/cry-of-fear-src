
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010d820 <.text+0x10c820>:
1010d820:	55                   	push   ebp
1010d821:	8b ec                	mov    ebp,esp
1010d823:	56                   	push   esi
1010d824:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1010d827:	ba 28 fe 1d 10       	mov    edx,0x101dfe28
1010d82c:	57                   	push   edi
1010d82d:	8b f9                	mov    edi,ecx
1010d82f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010d832:	8a 08                	mov    cl,BYTE PTR [eax]
1010d834:	3a 0a                	cmp    cl,BYTE PTR [edx]
1010d836:	75 1a                	jne    0x1010d852
1010d838:	84 c9                	test   cl,cl
1010d83a:	74 12                	je     0x1010d84e
1010d83c:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1010d83f:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
1010d842:	75 0e                	jne    0x1010d852
1010d844:	83 c0 02             	add    eax,0x2
1010d847:	83 c2 02             	add    edx,0x2
1010d84a:	84 c9                	test   cl,cl
1010d84c:	75 e4                	jne    0x1010d832
1010d84e:	33 c0                	xor    eax,eax
1010d850:	eb 05                	jmp    0x1010d857
1010d852:	1b c0                	sbb    eax,eax
1010d854:	83 c8 01             	or     eax,0x1
1010d857:	85 c0                	test   eax,eax
1010d859:	75 1f                	jne    0x1010d87a
1010d85b:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010d85e:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010d864:	83 c4 04             	add    esp,0x4
1010d867:	89 87 ec 00 00 00    	mov    DWORD PTR [edi+0xec],eax
1010d86d:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010d874:	5f                   	pop    edi
1010d875:	5e                   	pop    esi
1010d876:	5d                   	pop    ebp
1010d877:	c2 04 00             	ret    0x4
1010d87a:	56                   	push   esi
1010d87b:	8b cf                	mov    ecx,edi
1010d87d:	e8 3e 4b ff ff       	call   0x101023c0
1010d882:	5f                   	pop    edi
1010d883:	5e                   	pop    esi
1010d884:	5d                   	pop    ebp
1010d885:	c2 04 00             	ret    0x4
