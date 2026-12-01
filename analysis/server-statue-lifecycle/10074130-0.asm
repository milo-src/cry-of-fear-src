
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10074130 <.text+0x73130>:
10074130:	55                   	push   ebp
10074131:	8b ec                	mov    ebp,esp
10074133:	56                   	push   esi
10074134:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10074137:	ba dc a8 1b 10       	mov    edx,0x101ba8dc
1007413c:	57                   	push   edi
1007413d:	8b f9                	mov    edi,ecx
1007413f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074142:	8a 08                	mov    cl,BYTE PTR [eax]
10074144:	3a 0a                	cmp    cl,BYTE PTR [edx]
10074146:	75 1a                	jne    0x10074162
10074148:	84 c9                	test   cl,cl
1007414a:	74 12                	je     0x1007415e
1007414c:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1007414f:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
10074152:	75 0e                	jne    0x10074162
10074154:	83 c0 02             	add    eax,0x2
10074157:	83 c2 02             	add    edx,0x2
1007415a:	84 c9                	test   cl,cl
1007415c:	75 e4                	jne    0x10074142
1007415e:	33 c0                	xor    eax,eax
10074160:	eb 05                	jmp    0x10074167
10074162:	1b c0                	sbb    eax,eax
10074164:	83 c8 01             	or     eax,0x1
10074167:	85 c0                	test   eax,eax
10074169:	75 1e                	jne    0x10074189
1007416b:	ff 76 08             	push   DWORD PTR [esi+0x8]
1007416e:	e8 eb 73 0f 00       	call   0x1016b55e
10074173:	83 c4 04             	add    esp,0x4
10074176:	89 87 00 01 00 00    	mov    DWORD PTR [edi+0x100],eax
1007417c:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10074183:	5f                   	pop    edi
10074184:	5e                   	pop    esi
10074185:	5d                   	pop    ebp
10074186:	c2 04 00             	ret    0x4
10074189:	56                   	push   esi
1007418a:	8b cf                	mov    ecx,edi
1007418c:	e8 0f 9a f9 ff       	call   0x1000dba0
10074191:	5f                   	pop    edi
10074192:	5e                   	pop    esi
10074193:	5d                   	pop    ebp
10074194:	c2 04 00             	ret    0x4
