
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10082fc0 <.text+0x81fc0>:
10082fc0:	55                   	push   ebp
10082fc1:	8b ec                	mov    ebp,esp
10082fc3:	53                   	push   ebx
10082fc4:	56                   	push   esi
10082fc5:	57                   	push   edi
10082fc6:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10082fc9:	8b d9                	mov    ebx,ecx
10082fcb:	ba d4 e0 1b 10       	mov    edx,0x101be0d4
10082fd0:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
10082fd3:	8b c6                	mov    eax,esi
10082fd5:	8a 08                	mov    cl,BYTE PTR [eax]
10082fd7:	3a 0a                	cmp    cl,BYTE PTR [edx]
10082fd9:	75 1a                	jne    0x10082ff5
10082fdb:	84 c9                	test   cl,cl
10082fdd:	74 12                	je     0x10082ff1
10082fdf:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
10082fe2:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
10082fe5:	75 0e                	jne    0x10082ff5
10082fe7:	83 c0 02             	add    eax,0x2
10082fea:	83 c2 02             	add    edx,0x2
10082fed:	84 c9                	test   cl,cl
10082fef:	75 e4                	jne    0x10082fd5
10082ff1:	33 c0                	xor    eax,eax
10082ff3:	eb 05                	jmp    0x10082ffa
10082ff5:	1b c0                	sbb    eax,eax
10082ff7:	83 c8 01             	or     eax,0x1
10082ffa:	85 c0                	test   eax,eax
10082ffc:	75 22                	jne    0x10083020
10082ffe:	ff 77 08             	push   DWORD PTR [edi+0x8]
10083001:	e8 58 85 0e 00       	call   0x1016b55e
10083006:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
10083009:	83 c4 04             	add    esp,0x4
1008300c:	89 81 48 02 00 00    	mov    DWORD PTR [ecx+0x248],eax
10083012:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10083019:	5f                   	pop    edi
1008301a:	5e                   	pop    esi
1008301b:	5b                   	pop    ebx
1008301c:	5d                   	pop    ebp
1008301d:	c2 04 00             	ret    0x4
10083020:	b9 7c 24 1a 10       	mov    ecx,0x101a247c
10083025:	8b c6                	mov    eax,esi
10083027:	8a 10                	mov    dl,BYTE PTR [eax]
10083029:	3a 11                	cmp    dl,BYTE PTR [ecx]
1008302b:	75 1a                	jne    0x10083047
1008302d:	84 d2                	test   dl,dl
1008302f:	74 12                	je     0x10083043
10083031:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10083034:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10083037:	75 0e                	jne    0x10083047
10083039:	83 c0 02             	add    eax,0x2
1008303c:	83 c1 02             	add    ecx,0x2
1008303f:	84 d2                	test   dl,dl
10083041:	75 e4                	jne    0x10083027
10083043:	33 c0                	xor    eax,eax
10083045:	eb 05                	jmp    0x1008304c
10083047:	1b c0                	sbb    eax,eax
10083049:	83 c8 01             	or     eax,0x1
1008304c:	85 c0                	test   eax,eax
1008304e:	75 1d                	jne    0x1008306d
10083050:	ff 77 08             	push   DWORD PTR [edi+0x8]
10083053:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10083059:	83 c4 04             	add    esp,0x4
1008305c:	89 43 18             	mov    DWORD PTR [ebx+0x18],eax
1008305f:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10083066:	5f                   	pop    edi
10083067:	5e                   	pop    esi
10083068:	5b                   	pop    ebx
10083069:	5d                   	pop    ebp
1008306a:	c2 04 00             	ret    0x4
1008306d:	b9 88 24 1a 10       	mov    ecx,0x101a2488
10083072:	8b c6                	mov    eax,esi
10083074:	8a 10                	mov    dl,BYTE PTR [eax]
10083076:	3a 11                	cmp    dl,BYTE PTR [ecx]
10083078:	75 1a                	jne    0x10083094
1008307a:	84 d2                	test   dl,dl
1008307c:	74 12                	je     0x10083090
1008307e:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10083081:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10083084:	75 0e                	jne    0x10083094
10083086:	83 c0 02             	add    eax,0x2
10083089:	83 c1 02             	add    ecx,0x2
1008308c:	84 d2                	test   dl,dl
1008308e:	75 e4                	jne    0x10083074
10083090:	33 c0                	xor    eax,eax
10083092:	eb 05                	jmp    0x10083099
10083094:	1b c0                	sbb    eax,eax
10083096:	83 c8 01             	or     eax,0x1
10083099:	85 c0                	test   eax,eax
1008309b:	75 1c                	jne    0x100830b9
1008309d:	ff 77 08             	push   DWORD PTR [edi+0x8]
100830a0:	e8 b9 84 0e 00       	call   0x1016b55e
100830a5:	83 c4 04             	add    esp,0x4
100830a8:	89 43 60             	mov    DWORD PTR [ebx+0x60],eax
100830ab:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100830b2:	5f                   	pop    edi
100830b3:	5e                   	pop    esi
100830b4:	5b                   	pop    ebx
100830b5:	5d                   	pop    ebp
100830b6:	c2 04 00             	ret    0x4
100830b9:	b8 90 24 1a 10       	mov    eax,0x101a2490
100830be:	66 90                	xchg   ax,ax
100830c0:	8a 0e                	mov    cl,BYTE PTR [esi]
100830c2:	3a 08                	cmp    cl,BYTE PTR [eax]
100830c4:	75 1a                	jne    0x100830e0
100830c6:	84 c9                	test   cl,cl
100830c8:	74 12                	je     0x100830dc
100830ca:	8a 4e 01             	mov    cl,BYTE PTR [esi+0x1]
100830cd:	3a 48 01             	cmp    cl,BYTE PTR [eax+0x1]
100830d0:	75 0e                	jne    0x100830e0
100830d2:	83 c6 02             	add    esi,0x2
100830d5:	83 c0 02             	add    eax,0x2
100830d8:	84 c9                	test   cl,cl
100830da:	75 e4                	jne    0x100830c0
100830dc:	33 c0                	xor    eax,eax
100830de:	eb 05                	jmp    0x100830e5
100830e0:	1b c0                	sbb    eax,eax
100830e2:	83 c8 01             	or     eax,0x1
100830e5:	85 c0                	test   eax,eax
100830e7:	75 1c                	jne    0x10083105
100830e9:	ff 77 08             	push   DWORD PTR [edi+0x8]
100830ec:	e8 6d 84 0e 00       	call   0x1016b55e
100830f1:	83 c4 04             	add    esp,0x4
100830f4:	89 43 64             	mov    DWORD PTR [ebx+0x64],eax
100830f7:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100830fe:	5f                   	pop    edi
100830ff:	5e                   	pop    esi
10083100:	5b                   	pop    ebx
10083101:	5d                   	pop    ebp
10083102:	c2 04 00             	ret    0x4
10083105:	c7 47 0c 00 00 00 00 	mov    DWORD PTR [edi+0xc],0x0
1008310c:	5f                   	pop    edi
1008310d:	5e                   	pop    esi
1008310e:	5b                   	pop    ebx
1008310f:	5d                   	pop    ebp
10083110:	c2 04 00             	ret    0x4
