
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010cf00 <.text+0x10bf00>:
1010cf00:	55                   	push   ebp
1010cf01:	8b ec                	mov    ebp,esp
1010cf03:	56                   	push   esi
1010cf04:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1010cf07:	ba b4 fe 1d 10       	mov    edx,0x101dfeb4
1010cf0c:	57                   	push   edi
1010cf0d:	8b f9                	mov    edi,ecx
1010cf0f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010cf12:	8a 08                	mov    cl,BYTE PTR [eax]
1010cf14:	3a 0a                	cmp    cl,BYTE PTR [edx]
1010cf16:	75 1a                	jne    0x1010cf32
1010cf18:	84 c9                	test   cl,cl
1010cf1a:	74 12                	je     0x1010cf2e
1010cf1c:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1010cf1f:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
1010cf22:	75 0e                	jne    0x1010cf32
1010cf24:	83 c0 02             	add    eax,0x2
1010cf27:	83 c2 02             	add    edx,0x2
1010cf2a:	84 c9                	test   cl,cl
1010cf2c:	75 e4                	jne    0x1010cf12
1010cf2e:	33 c0                	xor    eax,eax
1010cf30:	eb 05                	jmp    0x1010cf37
1010cf32:	1b c0                	sbb    eax,eax
1010cf34:	83 c8 01             	or     eax,0x1
1010cf37:	85 c0                	test   eax,eax
1010cf39:	75 1f                	jne    0x1010cf5a
1010cf3b:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010cf3e:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010cf44:	83 c4 04             	add    esp,0x4
1010cf47:	89 87 ec 00 00 00    	mov    DWORD PTR [edi+0xec],eax
1010cf4d:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010cf54:	5f                   	pop    edi
1010cf55:	5e                   	pop    esi
1010cf56:	5d                   	pop    ebp
1010cf57:	c2 04 00             	ret    0x4
1010cf5a:	56                   	push   esi
1010cf5b:	8b cf                	mov    ecx,edi
1010cf5d:	e8 5e 54 ff ff       	call   0x101023c0
1010cf62:	5f                   	pop    edi
1010cf63:	5e                   	pop    esi
1010cf64:	5d                   	pop    ebp
1010cf65:	c2 04 00             	ret    0x4
