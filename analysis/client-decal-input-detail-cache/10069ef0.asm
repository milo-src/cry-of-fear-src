
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10069ef0 <.text+0x68ef0>:
10069ef0:	55                   	push   ebp
10069ef1:	8b ec                	mov    ebp,esp
10069ef3:	56                   	push   esi
10069ef4:	8b 35 4c 11 4e 10    	mov    esi,DWORD PTR ds:0x104e114c
10069efa:	57                   	push   edi
10069efb:	85 f6                	test   esi,esi
10069efd:	74 37                	je     0x10069f36
10069eff:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10069f02:	8b c7                	mov    eax,edi
10069f04:	8b ce                	mov    ecx,esi
10069f06:	8a 11                	mov    dl,BYTE PTR [ecx]
10069f08:	3a 10                	cmp    dl,BYTE PTR [eax]
10069f0a:	75 1a                	jne    0x10069f26
10069f0c:	84 d2                	test   dl,dl
10069f0e:	74 12                	je     0x10069f22
10069f10:	8a 51 01             	mov    dl,BYTE PTR [ecx+0x1]
10069f13:	3a 50 01             	cmp    dl,BYTE PTR [eax+0x1]
10069f16:	75 0e                	jne    0x10069f26
10069f18:	83 c1 02             	add    ecx,0x2
10069f1b:	83 c0 02             	add    eax,0x2
10069f1e:	84 d2                	test   dl,dl
10069f20:	75 e4                	jne    0x10069f06
10069f22:	33 c0                	xor    eax,eax
10069f24:	eb 05                	jmp    0x10069f2b
10069f26:	1b c0                	sbb    eax,eax
10069f28:	83 c8 01             	or     eax,0x1
10069f2b:	85 c0                	test   eax,eax
10069f2d:	74 0d                	je     0x10069f3c
10069f2f:	8b 76 28             	mov    esi,DWORD PTR [esi+0x28]
10069f32:	85 f6                	test   esi,esi
10069f34:	75 cc                	jne    0x10069f02
10069f36:	5f                   	pop    edi
10069f37:	33 c0                	xor    eax,eax
10069f39:	5e                   	pop    esi
10069f3a:	5d                   	pop    ebp
10069f3b:	c3                   	ret
10069f3c:	5f                   	pop    edi
10069f3d:	8b c6                	mov    eax,esi
10069f3f:	5e                   	pop    esi
10069f40:	5d                   	pop    ebp
10069f41:	c3                   	ret
