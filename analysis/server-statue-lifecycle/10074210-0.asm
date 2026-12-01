
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10074210 <.text+0x73210>:
10074210:	55                   	push   ebp
10074211:	8b ec                	mov    ebp,esp
10074213:	56                   	push   esi
10074214:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10074217:	ba dc a8 1b 10       	mov    edx,0x101ba8dc
1007421c:	57                   	push   edi
1007421d:	8b f9                	mov    edi,ecx
1007421f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074222:	8a 08                	mov    cl,BYTE PTR [eax]
10074224:	3a 0a                	cmp    cl,BYTE PTR [edx]
10074226:	75 1a                	jne    0x10074242
10074228:	84 c9                	test   cl,cl
1007422a:	74 12                	je     0x1007423e
1007422c:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1007422f:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
10074232:	75 0e                	jne    0x10074242
10074234:	83 c0 02             	add    eax,0x2
10074237:	83 c2 02             	add    edx,0x2
1007423a:	84 c9                	test   cl,cl
1007423c:	75 e4                	jne    0x10074222
1007423e:	33 c0                	xor    eax,eax
10074240:	eb 05                	jmp    0x10074247
10074242:	1b c0                	sbb    eax,eax
10074244:	83 c8 01             	or     eax,0x1
10074247:	85 c0                	test   eax,eax
10074249:	75 1e                	jne    0x10074269
1007424b:	ff 76 08             	push   DWORD PTR [esi+0x8]
1007424e:	e8 0b 73 0f 00       	call   0x1016b55e
10074253:	83 c4 04             	add    esp,0x4
10074256:	89 87 00 01 00 00    	mov    DWORD PTR [edi+0x100],eax
1007425c:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10074263:	5f                   	pop    edi
10074264:	5e                   	pop    esi
10074265:	5d                   	pop    ebp
10074266:	c2 04 00             	ret    0x4
10074269:	56                   	push   esi
1007426a:	8b cf                	mov    ecx,edi
1007426c:	e8 2f 99 f9 ff       	call   0x1000dba0
10074271:	5f                   	pop    edi
10074272:	5e                   	pop    esi
10074273:	5d                   	pop    ebp
10074274:	c2 04 00             	ret    0x4
