
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010bd90 <.text+0x10ad90>:
1010bd90:	55                   	push   ebp
1010bd91:	8b ec                	mov    ebp,esp
1010bd93:	53                   	push   ebx
1010bd94:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
1010bd97:	ba 78 6a 1c 10       	mov    edx,0x101c6a78
1010bd9c:	56                   	push   esi
1010bd9d:	57                   	push   edi
1010bd9e:	8b f1                	mov    esi,ecx
1010bda0:	8b 7b 04             	mov    edi,DWORD PTR [ebx+0x4]
1010bda3:	8b c7                	mov    eax,edi
1010bda5:	8a 08                	mov    cl,BYTE PTR [eax]
1010bda7:	3a 0a                	cmp    cl,BYTE PTR [edx]
1010bda9:	75 1a                	jne    0x1010bdc5
1010bdab:	84 c9                	test   cl,cl
1010bdad:	74 12                	je     0x1010bdc1
1010bdaf:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1010bdb2:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
1010bdb5:	75 0e                	jne    0x1010bdc5
1010bdb7:	83 c0 02             	add    eax,0x2
1010bdba:	83 c2 02             	add    edx,0x2
1010bdbd:	84 c9                	test   cl,cl
1010bdbf:	75 e4                	jne    0x1010bda5
1010bdc1:	33 c0                	xor    eax,eax
1010bdc3:	eb 05                	jmp    0x1010bdca
1010bdc5:	1b c0                	sbb    eax,eax
1010bdc7:	83 c8 01             	or     eax,0x1
1010bdca:	85 c0                	test   eax,eax
1010bdcc:	75 77                	jne    0x1010be45
1010bdce:	8b 4b 08             	mov    ecx,DWORD PTR [ebx+0x8]
1010bdd1:	8b d1                	mov    edx,ecx
1010bdd3:	8d 7a 01             	lea    edi,[edx+0x1]
1010bdd6:	8a 02                	mov    al,BYTE PTR [edx]
1010bdd8:	42                   	inc    edx
1010bdd9:	84 c0                	test   al,al
1010bddb:	75 f9                	jne    0x1010bdd6
1010bddd:	2b d7                	sub    edx,edi
1010bddf:	83 fa 20             	cmp    edx,0x20
1010bde2:	72 14                	jb     0x1010bdf8
1010bde4:	51                   	push   ecx
1010bde5:	68 94 27 1e 10       	push   0x101e2794
1010bdea:	6a 04                	push   0x4
1010bdec:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010bdf2:	8b 4b 08             	mov    ecx,DWORD PTR [ebx+0x8]
1010bdf5:	83 c4 0c             	add    esp,0xc
1010bdf8:	8d be 80 01 00 00    	lea    edi,[esi+0x180]
1010bdfe:	8b d7                	mov    edx,edi
1010be00:	2b d1                	sub    edx,ecx
1010be02:	8a 01                	mov    al,BYTE PTR [ecx]
1010be04:	8d 49 01             	lea    ecx,[ecx+0x1]
1010be07:	88 44 0a ff          	mov    BYTE PTR [edx+ecx*1-0x1],al
1010be0b:	84 c0                	test   al,al
1010be0d:	75 f3                	jne    0x1010be02
1010be0f:	8a 07                	mov    al,BYTE PTR [edi]
1010be11:	84 c0                	test   al,al
1010be13:	0f 84 a7 00 00 00    	je     0x1010bec0
1010be19:	8b f7                	mov    esi,edi
1010be1b:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
1010be20:	0f be c0             	movsx  eax,al
1010be23:	50                   	push   eax
1010be24:	e8 a2 1a 06 00       	call   0x1016d8cb
1010be29:	46                   	inc    esi
1010be2a:	88 07                	mov    BYTE PTR [edi],al
1010be2c:	83 c4 04             	add    esp,0x4
1010be2f:	8b fe                	mov    edi,esi
1010be31:	8a 06                	mov    al,BYTE PTR [esi]
1010be33:	84 c0                	test   al,al
1010be35:	75 e9                	jne    0x1010be20
1010be37:	5f                   	pop    edi
1010be38:	5e                   	pop    esi
1010be39:	c7 43 0c 01 00 00 00 	mov    DWORD PTR [ebx+0xc],0x1
1010be40:	5b                   	pop    ebx
1010be41:	5d                   	pop    ebp
1010be42:	c2 04 00             	ret    0x4
1010be45:	b9 b8 27 1e 10       	mov    ecx,0x101e27b8
1010be4a:	8b c7                	mov    eax,edi
1010be4c:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
1010be50:	8a 10                	mov    dl,BYTE PTR [eax]
1010be52:	3a 11                	cmp    dl,BYTE PTR [ecx]
1010be54:	75 1a                	jne    0x1010be70
1010be56:	84 d2                	test   dl,dl
1010be58:	74 12                	je     0x1010be6c
1010be5a:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1010be5d:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1010be60:	75 0e                	jne    0x1010be70
1010be62:	83 c0 02             	add    eax,0x2
1010be65:	83 c1 02             	add    ecx,0x2
1010be68:	84 d2                	test   dl,dl
1010be6a:	75 e4                	jne    0x1010be50
1010be6c:	33 c0                	xor    eax,eax
1010be6e:	eb 05                	jmp    0x1010be75
1010be70:	1b c0                	sbb    eax,eax
1010be72:	83 c8 01             	or     eax,0x1
1010be75:	85 c0                	test   eax,eax
1010be77:	75 55                	jne    0x1010bece
1010be79:	8b 4b 08             	mov    ecx,DWORD PTR [ebx+0x8]
1010be7c:	8b d1                	mov    edx,ecx
1010be7e:	8d 7a 01             	lea    edi,[edx+0x1]
1010be81:	8a 02                	mov    al,BYTE PTR [edx]
1010be83:	42                   	inc    edx
1010be84:	84 c0                	test   al,al
1010be86:	75 f9                	jne    0x1010be81
1010be88:	2b d7                	sub    edx,edi
1010be8a:	83 fa 20             	cmp    edx,0x20
1010be8d:	72 14                	jb     0x1010bea3
1010be8f:	51                   	push   ecx
1010be90:	68 c4 27 1e 10       	push   0x101e27c4
1010be95:	6a 04                	push   0x4
1010be97:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010be9d:	8b 4b 08             	mov    ecx,DWORD PTR [ebx+0x8]
1010bea0:	83 c4 0c             	add    esp,0xc
1010bea3:	2b f1                	sub    esi,ecx
1010bea5:	66 66 66 0f 1f 84 00 	data16 data16 nop WORD PTR [eax+eax*1+0x0]
1010beac:	00 00 00 00 
1010beb0:	8a 01                	mov    al,BYTE PTR [ecx]
1010beb2:	8d 49 01             	lea    ecx,[ecx+0x1]
1010beb5:	88 84 0e 9f 01 00 00 	mov    BYTE PTR [esi+ecx*1+0x19f],al
1010bebc:	84 c0                	test   al,al
1010bebe:	75 f0                	jne    0x1010beb0
1010bec0:	5f                   	pop    edi
1010bec1:	5e                   	pop    esi
1010bec2:	c7 43 0c 01 00 00 00 	mov    DWORD PTR [ebx+0xc],0x1
1010bec9:	5b                   	pop    ebx
1010beca:	5d                   	pop    ebp
1010becb:	c2 04 00             	ret    0x4
1010bece:	b9 f0 56 1a 10       	mov    ecx,0x101a56f0
1010bed3:	8b c7                	mov    eax,edi
1010bed5:	8a 10                	mov    dl,BYTE PTR [eax]
1010bed7:	3a 11                	cmp    dl,BYTE PTR [ecx]
1010bed9:	75 1a                	jne    0x1010bef5
1010bedb:	84 d2                	test   dl,dl
1010bedd:	74 12                	je     0x1010bef1
1010bedf:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1010bee2:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1010bee5:	75 0e                	jne    0x1010bef5
1010bee7:	83 c0 02             	add    eax,0x2
1010beea:	83 c1 02             	add    ecx,0x2
1010beed:	84 d2                	test   dl,dl
1010beef:	75 e4                	jne    0x1010bed5
1010bef1:	33 c0                	xor    eax,eax
1010bef3:	eb 05                	jmp    0x1010befa
1010bef5:	1b c0                	sbb    eax,eax
1010bef7:	83 c8 01             	or     eax,0x1
1010befa:	85 c0                	test   eax,eax
1010befc:	75 20                	jne    0x1010bf1e
1010befe:	ff 73 08             	push   DWORD PTR [ebx+0x8]
1010bf01:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010bf07:	83 c4 04             	add    esp,0x4
1010bf0a:	89 86 c0 01 00 00    	mov    DWORD PTR [esi+0x1c0],eax
1010bf10:	c7 43 0c 01 00 00 00 	mov    DWORD PTR [ebx+0xc],0x1
1010bf17:	5f                   	pop    edi
1010bf18:	5e                   	pop    esi
1010bf19:	5b                   	pop    ebx
1010bf1a:	5d                   	pop    ebp
1010bf1b:	c2 04 00             	ret    0x4
1010bf1e:	68 ec 27 1e 10       	push   0x101e27ec
1010bf23:	57                   	push   edi
1010bf24:	e8 77 ec ef ff       	call   0x1000aba0
1010bf29:	83 c4 08             	add    esp,0x8
1010bf2c:	85 c0                	test   eax,eax
1010bf2e:	74 1f                	je     0x1010bf4f
1010bf30:	ff 73 08             	push   DWORD PTR [ebx+0x8]
1010bf33:	e8 b4 36 06 00       	call   0x1016f5ec
1010bf38:	83 c4 04             	add    esp,0x4
1010bf3b:	d9 9e c4 01 00 00    	fstp   DWORD PTR [esi+0x1c4]
1010bf41:	c7 43 0c 01 00 00 00 	mov    DWORD PTR [ebx+0xc],0x1
1010bf48:	5f                   	pop    edi
1010bf49:	5e                   	pop    esi
1010bf4a:	5b                   	pop    ebx
1010bf4b:	5d                   	pop    ebp
1010bf4c:	c2 04 00             	ret    0x4
1010bf4f:	53                   	push   ebx
1010bf50:	8b ce                	mov    ecx,esi
1010bf52:	e8 29 65 ff ff       	call   0x10102480
1010bf57:	5f                   	pop    edi
1010bf58:	5e                   	pop    esi
1010bf59:	5b                   	pop    ebx
1010bf5a:	5d                   	pop    ebp
1010bf5b:	c2 04 00             	ret    0x4
