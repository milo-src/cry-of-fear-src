
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011d4e0 <.text+0x11c4e0>:
1011d4e0:	56                   	push   esi
1011d4e1:	8b f1                	mov    esi,ecx
1011d4e3:	33 d2                	xor    edx,edx
1011d4e5:	8d 86 e0 00 00 00    	lea    eax,[esi+0xe0]
1011d4eb:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
1011d4f0:	83 38 00             	cmp    DWORD PTR [eax],0x0
1011d4f3:	75 26                	jne    0x1011d51b
1011d4f5:	42                   	inc    edx
1011d4f6:	83 c0 04             	add    eax,0x4
1011d4f9:	83 fa 06             	cmp    edx,0x6
1011d4fc:	7c f2                	jl     0x1011d4f0
1011d4fe:	33 c9                	xor    ecx,ecx
1011d500:	8d 86 f8 00 00 00    	lea    eax,[esi+0xf8]
1011d506:	83 38 00             	cmp    DWORD PTR [eax],0x0
1011d509:	75 10                	jne    0x1011d51b
1011d50b:	41                   	inc    ecx
1011d50c:	83 c0 04             	add    eax,0x4
1011d50f:	83 f9 20             	cmp    ecx,0x20
1011d512:	7c f2                	jl     0x1011d506
1011d514:	b8 01 00 00 00       	mov    eax,0x1
1011d519:	5e                   	pop    esi
1011d51a:	c3                   	ret
1011d51b:	33 c0                	xor    eax,eax
1011d51d:	5e                   	pop    esi
1011d51e:	c3                   	ret
