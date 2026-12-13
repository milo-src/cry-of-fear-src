
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010ce90 <.text+0x10be90>:
1010ce90:	55                   	push   ebp
1010ce91:	8b ec                	mov    ebp,esp
1010ce93:	56                   	push   esi
1010ce94:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1010ce97:	ba a4 fe 1d 10       	mov    edx,0x101dfea4
1010ce9c:	57                   	push   edi
1010ce9d:	8b f9                	mov    edi,ecx
1010ce9f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010cea2:	8a 08                	mov    cl,BYTE PTR [eax]
1010cea4:	3a 0a                	cmp    cl,BYTE PTR [edx]
1010cea6:	75 1a                	jne    0x1010cec2
1010cea8:	84 c9                	test   cl,cl
1010ceaa:	74 12                	je     0x1010cebe
1010ceac:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1010ceaf:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
1010ceb2:	75 0e                	jne    0x1010cec2
1010ceb4:	83 c0 02             	add    eax,0x2
1010ceb7:	83 c2 02             	add    edx,0x2
1010ceba:	84 c9                	test   cl,cl
1010cebc:	75 e4                	jne    0x1010cea2
1010cebe:	33 c0                	xor    eax,eax
1010cec0:	eb 05                	jmp    0x1010cec7
1010cec2:	1b c0                	sbb    eax,eax
1010cec4:	83 c8 01             	or     eax,0x1
1010cec7:	85 c0                	test   eax,eax
1010cec9:	75 1f                	jne    0x1010ceea
1010cecb:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010cece:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010ced4:	83 c4 04             	add    esp,0x4
1010ced7:	89 87 ec 00 00 00    	mov    DWORD PTR [edi+0xec],eax
1010cedd:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010cee4:	5f                   	pop    edi
1010cee5:	5e                   	pop    esi
1010cee6:	5d                   	pop    ebp
1010cee7:	c2 04 00             	ret    0x4
1010ceea:	56                   	push   esi
1010ceeb:	8b cf                	mov    ecx,edi
1010ceed:	e8 ce 54 ff ff       	call   0x101023c0
1010cef2:	5f                   	pop    edi
1010cef3:	5e                   	pop    esi
1010cef4:	5d                   	pop    ebp
1010cef5:	c2 04 00             	ret    0x4
