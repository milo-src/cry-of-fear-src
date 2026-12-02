
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010cf70 <.text+0x10bf70>:
1010cf70:	55                   	push   ebp
1010cf71:	8b ec                	mov    ebp,esp
1010cf73:	56                   	push   esi
1010cf74:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1010cf77:	ba 98 23 1e 10       	mov    edx,0x101e2398
1010cf7c:	57                   	push   edi
1010cf7d:	8b f9                	mov    edi,ecx
1010cf7f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010cf82:	8a 08                	mov    cl,BYTE PTR [eax]
1010cf84:	3a 0a                	cmp    cl,BYTE PTR [edx]
1010cf86:	75 1a                	jne    0x1010cfa2
1010cf88:	84 c9                	test   cl,cl
1010cf8a:	74 12                	je     0x1010cf9e
1010cf8c:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1010cf8f:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
1010cf92:	75 0e                	jne    0x1010cfa2
1010cf94:	83 c0 02             	add    eax,0x2
1010cf97:	83 c2 02             	add    edx,0x2
1010cf9a:	84 c9                	test   cl,cl
1010cf9c:	75 e4                	jne    0x1010cf82
1010cf9e:	33 c0                	xor    eax,eax
1010cfa0:	eb 05                	jmp    0x1010cfa7
1010cfa2:	1b c0                	sbb    eax,eax
1010cfa4:	83 c8 01             	or     eax,0x1
1010cfa7:	85 c0                	test   eax,eax
1010cfa9:	75 23                	jne    0x1010cfce
1010cfab:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010cfae:	e8 39 26 06 00       	call   0x1016f5ec
1010cfb3:	83 c4 04             	add    esp,0x4
1010cfb6:	e8 95 0f 03 00       	call   0x1013df50
1010cfbb:	89 87 4c 01 00 00    	mov    DWORD PTR [edi+0x14c],eax
1010cfc1:	5f                   	pop    edi
1010cfc2:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010cfc9:	5e                   	pop    esi
1010cfca:	5d                   	pop    ebp
1010cfcb:	c2 04 00             	ret    0x4
1010cfce:	56                   	push   esi
1010cfcf:	8b cf                	mov    ecx,edi
1010cfd1:	e8 aa 54 ff ff       	call   0x10102480
1010cfd6:	5f                   	pop    edi
1010cfd7:	5e                   	pop    esi
1010cfd8:	5d                   	pop    ebp
1010cfd9:	c2 04 00             	ret    0x4
