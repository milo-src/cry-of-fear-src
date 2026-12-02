
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100aaa50 <.text+0xa9a50>:
100aaa50:	55                   	push   ebp
100aaa51:	8b ec                	mov    ebp,esp
100aaa53:	53                   	push   ebx
100aaa54:	56                   	push   esi
100aaa55:	57                   	push   edi
100aaa56:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100aaa59:	8b d9                	mov    ebx,ecx
100aaa5b:	ba dc ab 1c 10       	mov    edx,0x101cabdc
100aaa60:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
100aaa63:	8b c6                	mov    eax,esi
100aaa65:	8a 08                	mov    cl,BYTE PTR [eax]
100aaa67:	3a 0a                	cmp    cl,BYTE PTR [edx]
100aaa69:	75 1a                	jne    0x100aaa85
100aaa6b:	84 c9                	test   cl,cl
100aaa6d:	74 12                	je     0x100aaa81
100aaa6f:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
100aaa72:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
100aaa75:	75 0e                	jne    0x100aaa85
100aaa77:	83 c0 02             	add    eax,0x2
100aaa7a:	83 c2 02             	add    edx,0x2
100aaa7d:	84 c9                	test   cl,cl
100aaa7f:	75 e4                	jne    0x100aaa65
100aaa81:	33 c0                	xor    eax,eax
100aaa83:	eb 05                	jmp    0x100aaa8a
100aaa85:	1b c0                	sbb    eax,eax
100aaa87:	83 c8 01             	or     eax,0x1
100aaa8a:	85 c0                	test   eax,eax
100aaa8c:	75 1f                	jne    0x100aaaad
100aaa8e:	ff 77 08             	push   DWORD PTR [edi+0x8]
100aaa91:	e8 c8 0a 0c 00       	call   0x1016b55e
100aaa96:	83 c4 04             	add    esp,0x4
100aaa99:	89 83 68 03 00 00    	mov    DWORD PTR [ebx+0x368],eax
100aaa9f:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100aaaa6:	5f                   	pop    edi
100aaaa7:	5e                   	pop    esi
100aaaa8:	5b                   	pop    ebx
100aaaa9:	5d                   	pop    ebp
100aaaaa:	c2 04 00             	ret    0x4
100aaaad:	b9 7c 24 1a 10       	mov    ecx,0x101a247c
100aaab2:	8b c6                	mov    eax,esi
100aaab4:	8a 10                	mov    dl,BYTE PTR [eax]
100aaab6:	3a 11                	cmp    dl,BYTE PTR [ecx]
100aaab8:	75 1a                	jne    0x100aaad4
100aaaba:	84 d2                	test   dl,dl
100aaabc:	74 12                	je     0x100aaad0
100aaabe:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100aaac1:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100aaac4:	75 0e                	jne    0x100aaad4
100aaac6:	83 c0 02             	add    eax,0x2
100aaac9:	83 c1 02             	add    ecx,0x2
100aaacc:	84 d2                	test   dl,dl
100aaace:	75 e4                	jne    0x100aaab4
100aaad0:	33 c0                	xor    eax,eax
100aaad2:	eb 05                	jmp    0x100aaad9
100aaad4:	1b c0                	sbb    eax,eax
100aaad6:	83 c8 01             	or     eax,0x1
100aaad9:	85 c0                	test   eax,eax
100aaadb:	75 1d                	jne    0x100aaafa
100aaadd:	ff 77 08             	push   DWORD PTR [edi+0x8]
100aaae0:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
100aaae6:	83 c4 04             	add    esp,0x4
100aaae9:	89 43 18             	mov    DWORD PTR [ebx+0x18],eax
100aaaec:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100aaaf3:	5f                   	pop    edi
100aaaf4:	5e                   	pop    esi
100aaaf5:	5b                   	pop    ebx
100aaaf6:	5d                   	pop    ebp
100aaaf7:	c2 04 00             	ret    0x4
100aaafa:	b9 88 24 1a 10       	mov    ecx,0x101a2488
100aaaff:	8b c6                	mov    eax,esi
100aab01:	8a 10                	mov    dl,BYTE PTR [eax]
100aab03:	3a 11                	cmp    dl,BYTE PTR [ecx]
100aab05:	75 1a                	jne    0x100aab21
100aab07:	84 d2                	test   dl,dl
100aab09:	74 12                	je     0x100aab1d
100aab0b:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100aab0e:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100aab11:	75 0e                	jne    0x100aab21
100aab13:	83 c0 02             	add    eax,0x2
100aab16:	83 c1 02             	add    ecx,0x2
100aab19:	84 d2                	test   dl,dl
100aab1b:	75 e4                	jne    0x100aab01
100aab1d:	33 c0                	xor    eax,eax
100aab1f:	eb 05                	jmp    0x100aab26
100aab21:	1b c0                	sbb    eax,eax
100aab23:	83 c8 01             	or     eax,0x1
100aab26:	85 c0                	test   eax,eax
100aab28:	75 1c                	jne    0x100aab46
100aab2a:	ff 77 08             	push   DWORD PTR [edi+0x8]
100aab2d:	e8 2c 0a 0c 00       	call   0x1016b55e
100aab32:	83 c4 04             	add    esp,0x4
100aab35:	89 43 60             	mov    DWORD PTR [ebx+0x60],eax
100aab38:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100aab3f:	5f                   	pop    edi
100aab40:	5e                   	pop    esi
100aab41:	5b                   	pop    ebx
100aab42:	5d                   	pop    ebp
100aab43:	c2 04 00             	ret    0x4
100aab46:	b8 90 24 1a 10       	mov    eax,0x101a2490
100aab4b:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
100aab50:	8a 0e                	mov    cl,BYTE PTR [esi]
100aab52:	3a 08                	cmp    cl,BYTE PTR [eax]
100aab54:	75 1a                	jne    0x100aab70
100aab56:	84 c9                	test   cl,cl
100aab58:	74 12                	je     0x100aab6c
100aab5a:	8a 4e 01             	mov    cl,BYTE PTR [esi+0x1]
100aab5d:	3a 48 01             	cmp    cl,BYTE PTR [eax+0x1]
100aab60:	75 0e                	jne    0x100aab70
100aab62:	83 c6 02             	add    esi,0x2
100aab65:	83 c0 02             	add    eax,0x2
100aab68:	84 c9                	test   cl,cl
100aab6a:	75 e4                	jne    0x100aab50
100aab6c:	33 c0                	xor    eax,eax
100aab6e:	eb 05                	jmp    0x100aab75
100aab70:	1b c0                	sbb    eax,eax
100aab72:	83 c8 01             	or     eax,0x1
100aab75:	85 c0                	test   eax,eax
100aab77:	75 1c                	jne    0x100aab95
100aab79:	ff 77 08             	push   DWORD PTR [edi+0x8]
100aab7c:	e8 dd 09 0c 00       	call   0x1016b55e
100aab81:	83 c4 04             	add    esp,0x4
100aab84:	89 43 64             	mov    DWORD PTR [ebx+0x64],eax
100aab87:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100aab8e:	5f                   	pop    edi
100aab8f:	5e                   	pop    esi
100aab90:	5b                   	pop    ebx
100aab91:	5d                   	pop    ebp
100aab92:	c2 04 00             	ret    0x4
100aab95:	c7 47 0c 00 00 00 00 	mov    DWORD PTR [edi+0xc],0x0
100aab9c:	5f                   	pop    edi
100aab9d:	5e                   	pop    esi
100aab9e:	5b                   	pop    ebx
100aab9f:	5d                   	pop    ebp
100aaba0:	c2 04 00             	ret    0x4
