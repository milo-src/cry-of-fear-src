
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010cb40 <.text+0x10bb40>:
1010cb40:	55                   	push   ebp
1010cb41:	8b ec                	mov    ebp,esp
1010cb43:	56                   	push   esi
1010cb44:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1010cb47:	ba b0 19 1c 10       	mov    edx,0x101c19b0
1010cb4c:	57                   	push   edi
1010cb4d:	8b f9                	mov    edi,ecx
1010cb4f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010cb52:	8a 08                	mov    cl,BYTE PTR [eax]
1010cb54:	3a 0a                	cmp    cl,BYTE PTR [edx]
1010cb56:	75 1a                	jne    0x1010cb72
1010cb58:	84 c9                	test   cl,cl
1010cb5a:	74 12                	je     0x1010cb6e
1010cb5c:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1010cb5f:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
1010cb62:	75 0e                	jne    0x1010cb72
1010cb64:	83 c0 02             	add    eax,0x2
1010cb67:	83 c2 02             	add    edx,0x2
1010cb6a:	84 c9                	test   cl,cl
1010cb6c:	75 e4                	jne    0x1010cb52
1010cb6e:	33 c0                	xor    eax,eax
1010cb70:	eb 05                	jmp    0x1010cb77
1010cb72:	1b c0                	sbb    eax,eax
1010cb74:	83 c8 01             	or     eax,0x1
1010cb77:	85 c0                	test   eax,eax
1010cb79:	75 2b                	jne    0x1010cba6
1010cb7b:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010cb7e:	e8 69 2a 06 00       	call   0x1016f5ec
1010cb83:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010cb86:	83 c4 04             	add    esp,0x4
1010cb89:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
1010cb8c:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
1010cb91:	f3 0f 11 80 48 01 00 	movss  DWORD PTR [eax+0x148],xmm0
1010cb98:	00 
1010cb99:	5f                   	pop    edi
1010cb9a:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010cba1:	5e                   	pop    esi
1010cba2:	5d                   	pop    ebp
1010cba3:	c2 04 00             	ret    0x4
1010cba6:	56                   	push   esi
1010cba7:	8b cf                	mov    ecx,edi
1010cba9:	e8 f2 0f f0 ff       	call   0x1000dba0
1010cbae:	5f                   	pop    edi
1010cbaf:	5e                   	pop    esi
1010cbb0:	5d                   	pop    ebp
1010cbb1:	c2 04 00             	ret    0x4
