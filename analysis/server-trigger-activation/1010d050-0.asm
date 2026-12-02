
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010d050 <.text+0x10c050>:
1010d050:	55                   	push   ebp
1010d051:	8b ec                	mov    ebp,esp
1010d053:	53                   	push   ebx
1010d054:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
1010d057:	ba 00 0f 1c 10       	mov    edx,0x101c0f00
1010d05c:	56                   	push   esi
1010d05d:	57                   	push   edi
1010d05e:	8b f9                	mov    edi,ecx
1010d060:	8b 73 04             	mov    esi,DWORD PTR [ebx+0x4]
1010d063:	8b c6                	mov    eax,esi
1010d065:	8a 08                	mov    cl,BYTE PTR [eax]
1010d067:	3a 0a                	cmp    cl,BYTE PTR [edx]
1010d069:	75 1a                	jne    0x1010d085
1010d06b:	84 c9                	test   cl,cl
1010d06d:	74 12                	je     0x1010d081
1010d06f:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1010d072:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
1010d075:	75 0e                	jne    0x1010d085
1010d077:	83 c0 02             	add    eax,0x2
1010d07a:	83 c2 02             	add    edx,0x2
1010d07d:	84 c9                	test   cl,cl
1010d07f:	75 e4                	jne    0x1010d065
1010d081:	33 c0                	xor    eax,eax
1010d083:	eb 05                	jmp    0x1010d08a
1010d085:	1b c0                	sbb    eax,eax
1010d087:	83 c8 01             	or     eax,0x1
1010d08a:	85 c0                	test   eax,eax
1010d08c:	75 2c                	jne    0x1010d0ba
1010d08e:	ff 73 08             	push   DWORD PTR [ebx+0x8]
1010d091:	e8 56 25 06 00       	call   0x1016f5ec
1010d096:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010d099:	83 c4 04             	add    esp,0x4
1010d09c:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
1010d09f:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
1010d0a4:	5f                   	pop    edi
1010d0a5:	f3 0f 11 80 e4 01 00 	movss  DWORD PTR [eax+0x1e4],xmm0
1010d0ac:	00 
1010d0ad:	5e                   	pop    esi
1010d0ae:	c7 43 0c 01 00 00 00 	mov    DWORD PTR [ebx+0xc],0x1
1010d0b5:	5b                   	pop    ebx
1010d0b6:	5d                   	pop    ebp
1010d0b7:	c2 04 00             	ret    0x4
1010d0ba:	b9 94 18 1e 10       	mov    ecx,0x101e1894
1010d0bf:	8b c6                	mov    eax,esi
1010d0c1:	8a 10                	mov    dl,BYTE PTR [eax]
1010d0c3:	3a 11                	cmp    dl,BYTE PTR [ecx]
1010d0c5:	75 1a                	jne    0x1010d0e1
1010d0c7:	84 d2                	test   dl,dl
1010d0c9:	74 12                	je     0x1010d0dd
1010d0cb:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1010d0ce:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1010d0d1:	75 0e                	jne    0x1010d0e1
1010d0d3:	83 c0 02             	add    eax,0x2
1010d0d6:	83 c1 02             	add    ecx,0x2
1010d0d9:	84 d2                	test   dl,dl
1010d0db:	75 e4                	jne    0x1010d0c1
1010d0dd:	33 c0                	xor    eax,eax
1010d0df:	eb 05                	jmp    0x1010d0e6
1010d0e1:	1b c0                	sbb    eax,eax
1010d0e3:	83 c8 01             	or     eax,0x1
1010d0e6:	85 c0                	test   eax,eax
1010d0e8:	75 1f                	jne    0x1010d109
1010d0ea:	ff 73 08             	push   DWORD PTR [ebx+0x8]
1010d0ed:	e8 6c e4 05 00       	call   0x1016b55e
1010d0f2:	83 c4 04             	add    esp,0x4
1010d0f5:	09 87 78 01 00 00    	or     DWORD PTR [edi+0x178],eax
1010d0fb:	c7 43 0c 01 00 00 00 	mov    DWORD PTR [ebx+0xc],0x1
1010d102:	5f                   	pop    edi
1010d103:	5e                   	pop    esi
1010d104:	5b                   	pop    ebx
1010d105:	5d                   	pop    ebp
1010d106:	c2 04 00             	ret    0x4
1010d109:	b8 a0 18 1e 10       	mov    eax,0x101e18a0
1010d10e:	66 90                	xchg   ax,ax
1010d110:	8a 0e                	mov    cl,BYTE PTR [esi]
1010d112:	3a 08                	cmp    cl,BYTE PTR [eax]
1010d114:	75 1a                	jne    0x1010d130
1010d116:	84 c9                	test   cl,cl
1010d118:	74 12                	je     0x1010d12c
1010d11a:	8a 4e 01             	mov    cl,BYTE PTR [esi+0x1]
1010d11d:	3a 48 01             	cmp    cl,BYTE PTR [eax+0x1]
1010d120:	75 0e                	jne    0x1010d130
1010d122:	83 c6 02             	add    esi,0x2
1010d125:	83 c0 02             	add    eax,0x2
1010d128:	84 c9                	test   cl,cl
1010d12a:	75 e4                	jne    0x1010d110
1010d12c:	33 c0                	xor    eax,eax
1010d12e:	eb 05                	jmp    0x1010d135
1010d130:	1b c0                	sbb    eax,eax
1010d132:	83 c8 01             	or     eax,0x1
1010d135:	85 c0                	test   eax,eax
1010d137:	75 45                	jne    0x1010d17e
1010d139:	ff 73 08             	push   DWORD PTR [ebx+0x8]
1010d13c:	e8 1d e4 05 00       	call   0x1016b55e
1010d141:	83 c4 04             	add    esp,0x4
1010d144:	83 e8 01             	sub    eax,0x1
1010d147:	74 13                	je     0x1010d15c
1010d149:	83 e8 01             	sub    eax,0x1
1010d14c:	74 18                	je     0x1010d166
1010d14e:	5f                   	pop    edi
1010d14f:	5e                   	pop    esi
1010d150:	c7 43 0c 01 00 00 00 	mov    DWORD PTR [ebx+0xc],0x1
1010d157:	5b                   	pop    ebx
1010d158:	5d                   	pop    ebp
1010d159:	c2 04 00             	ret    0x4
1010d15c:	81 8f 78 01 00 00 00 	or     DWORD PTR [edi+0x178],0x2000
1010d163:	20 00 00 
1010d166:	81 8f 78 01 00 00 00 	or     DWORD PTR [edi+0x178],0x1000
1010d16d:	10 00 00 
1010d170:	5f                   	pop    edi
1010d171:	5e                   	pop    esi
1010d172:	c7 43 0c 01 00 00 00 	mov    DWORD PTR [ebx+0xc],0x1
1010d179:	5b                   	pop    ebx
1010d17a:	5d                   	pop    ebp
1010d17b:	c2 04 00             	ret    0x4
1010d17e:	53                   	push   ebx
1010d17f:	8b cf                	mov    ecx,edi
1010d181:	e8 fa 52 ff ff       	call   0x10102480
1010d186:	5f                   	pop    edi
1010d187:	5e                   	pop    esi
1010d188:	5b                   	pop    ebx
1010d189:	5d                   	pop    ebp
1010d18a:	c2 04 00             	ret    0x4
