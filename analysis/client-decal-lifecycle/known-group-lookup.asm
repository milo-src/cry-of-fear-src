
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10058cc0 <.text+0x57cc0>:
10058cc0:	55                   	push   ebp
10058cc1:	8b ec                	mov    ebp,esp
10058cc3:	56                   	push   esi
10058cc4:	8b 35 40 e9 1b 10    	mov    esi,DWORD PTR ds:0x101be940
10058cca:	57                   	push   edi
10058ccb:	85 f6                	test   esi,esi
10058ccd:	74 37                	je     0x10058d06
10058ccf:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10058cd2:	8b c7                	mov    eax,edi
10058cd4:	8b ce                	mov    ecx,esi
10058cd6:	8a 11                	mov    dl,BYTE PTR [ecx]
10058cd8:	3a 10                	cmp    dl,BYTE PTR [eax]
10058cda:	75 1a                	jne    0x10058cf6
10058cdc:	84 d2                	test   dl,dl
10058cde:	74 12                	je     0x10058cf2
10058ce0:	8a 51 01             	mov    dl,BYTE PTR [ecx+0x1]
10058ce3:	3a 50 01             	cmp    dl,BYTE PTR [eax+0x1]
10058ce6:	75 0e                	jne    0x10058cf6
10058ce8:	83 c1 02             	add    ecx,0x2
10058ceb:	83 c0 02             	add    eax,0x2
10058cee:	84 d2                	test   dl,dl
10058cf0:	75 e4                	jne    0x10058cd6
10058cf2:	33 c0                	xor    eax,eax
10058cf4:	eb 05                	jmp    0x10058cfb
10058cf6:	1b c0                	sbb    eax,eax
10058cf8:	83 c8 01             	or     eax,0x1
10058cfb:	85 c0                	test   eax,eax
10058cfd:	74 0d                	je     0x10058d0c
10058cff:	8b 76 10             	mov    esi,DWORD PTR [esi+0x10]
10058d02:	85 f6                	test   esi,esi
10058d04:	75 cc                	jne    0x10058cd2
10058d06:	5f                   	pop    edi
10058d07:	33 c0                	xor    eax,eax
10058d09:	5e                   	pop    esi
10058d0a:	5d                   	pop    ebp
10058d0b:	c3                   	ret
10058d0c:	5f                   	pop    edi
10058d0d:	8b c6                	mov    eax,esi
10058d0f:	5e                   	pop    esi
10058d10:	5d                   	pop    ebp
10058d11:	c3                   	ret
