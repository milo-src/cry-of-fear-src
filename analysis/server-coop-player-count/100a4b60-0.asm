
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a4b60 <.text+0xa3b60>:
100a4b60:	56                   	push   esi
100a4b61:	8b f1                	mov    esi,ecx
100a4b63:	57                   	push   edi
100a4b64:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a4b67:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
100a4b6e:	74 07                	je     0x100a4b77
100a4b70:	e8 8b 58 06 00       	call   0x1010a400
100a4b75:	eb 05                	jmp    0x100a4b7c
100a4b77:	e8 f4 58 06 00       	call   0x1010a470
100a4b7c:	68 30 21 1a 10       	push   0x101a2130
100a4b81:	6a 00                	push   0x0
100a4b83:	8b f8                	mov    edi,eax
100a4b85:	e8 d6 38 07 00       	call   0x10118460
100a4b8a:	83 c4 08             	add    esp,0x8
100a4b8d:	85 c0                	test   eax,eax
100a4b8f:	74 7d                	je     0x100a4c0e
100a4b91:	4f                   	dec    edi
100a4b92:	83 ff 03             	cmp    edi,0x3
100a4b95:	77 77                	ja     0x100a4c0e
100a4b97:	ff 24 bd 14 4c 0a 10 	jmp    DWORD PTR [edi*4+0x100a4c14]
100a4b9e:	8b 8e dc 00 00 00    	mov    ecx,DWORD PTR [esi+0xdc]
100a4ba4:	eb 42                	jmp    0x100a4be8
100a4ba6:	8b 8e e0 00 00 00    	mov    ecx,DWORD PTR [esi+0xe0]
100a4bac:	eb 3a                	jmp    0x100a4be8
100a4bae:	83 be dc 00 00 00 00 	cmp    DWORD PTR [esi+0xdc],0x0
100a4bb5:	74 57                	je     0x100a4c0e
100a4bb7:	51                   	push   ecx
100a4bb8:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a4bbf:	6a 03                	push   0x3
100a4bc1:	50                   	push   eax
100a4bc2:	50                   	push   eax
100a4bc3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a4bc8:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100a4bce:	03 86 e4 00 00 00    	add    eax,DWORD PTR [esi+0xe4]
100a4bd4:	50                   	push   eax
100a4bd5:	e8 16 d4 05 00       	call   0x10101ff0
100a4bda:	83 c4 14             	add    esp,0x14
100a4bdd:	5f                   	pop    edi
100a4bde:	5e                   	pop    esi
100a4bdf:	c2 10 00             	ret    0x10
100a4be2:	8b 8e e8 00 00 00    	mov    ecx,DWORD PTR [esi+0xe8]
100a4be8:	85 c9                	test   ecx,ecx
100a4bea:	74 22                	je     0x100a4c0e
100a4bec:	51                   	push   ecx
100a4bed:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a4bf4:	6a 03                	push   0x3
100a4bf6:	50                   	push   eax
100a4bf7:	50                   	push   eax
100a4bf8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a4bfd:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100a4c03:	03 c1                	add    eax,ecx
100a4c05:	50                   	push   eax
100a4c06:	e8 e5 d3 05 00       	call   0x10101ff0
100a4c0b:	83 c4 14             	add    esp,0x14
100a4c0e:	5f                   	pop    edi
100a4c0f:	5e                   	pop    esi
100a4c10:	c2 10 00             	ret    0x10
