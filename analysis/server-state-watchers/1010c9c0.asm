
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010c9c0 <.text+0x10b9c0>:
1010c9c0:	55                   	push   ebp
1010c9c1:	8b ec                	mov    ebp,esp
1010c9c3:	81 ec 84 00 00 00    	sub    esp,0x84
1010c9c9:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
1010c9ce:	33 c5                	xor    eax,ebp
1010c9d0:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1010c9d3:	53                   	push   ebx
1010c9d4:	56                   	push   esi
1010c9d5:	57                   	push   edi
1010c9d6:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1010c9d9:	8b f1                	mov    esi,ecx
1010c9db:	ba 58 fc 1d 10       	mov    edx,0x101dfc58
1010c9e0:	8b 5f 04             	mov    ebx,DWORD PTR [edi+0x4]
1010c9e3:	8b c3                	mov    eax,ebx
1010c9e5:	8a 08                	mov    cl,BYTE PTR [eax]
1010c9e7:	3a 0a                	cmp    cl,BYTE PTR [edx]
1010c9e9:	75 1a                	jne    0x1010ca05
1010c9eb:	84 c9                	test   cl,cl
1010c9ed:	74 12                	je     0x1010ca01
1010c9ef:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1010c9f2:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
1010c9f5:	75 0e                	jne    0x1010ca05
1010c9f7:	83 c0 02             	add    eax,0x2
1010c9fa:	83 c2 02             	add    edx,0x2
1010c9fd:	84 c9                	test   cl,cl
1010c9ff:	75 e4                	jne    0x1010c9e5
1010ca01:	33 c0                	xor    eax,eax
1010ca03:	eb 05                	jmp    0x1010ca0a
1010ca05:	1b c0                	sbb    eax,eax
1010ca07:	83 c8 01             	or     eax,0x1
1010ca0a:	85 c0                	test   eax,eax
1010ca0c:	75 30                	jne    0x1010ca3e
1010ca0e:	ff 77 08             	push   DWORD PTR [edi+0x8]
1010ca11:	e8 d6 2b 06 00       	call   0x1016f5ec
1010ca16:	83 c4 04             	add    esp,0x4
1010ca19:	e8 32 15 03 00       	call   0x1013df50
1010ca1e:	89 86 80 01 00 00    	mov    DWORD PTR [esi+0x180],eax
1010ca24:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1010ca2b:	5f                   	pop    edi
1010ca2c:	5e                   	pop    esi
1010ca2d:	5b                   	pop    ebx
1010ca2e:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1010ca31:	33 cd                	xor    ecx,ebp
1010ca33:	e8 7b 11 03 00       	call   0x1013dbb3
1010ca38:	8b e5                	mov    esp,ebp
1010ca3a:	5d                   	pop    ebp
1010ca3b:	c2 04 00             	ret    0x4
1010ca3e:	b9 e0 0e 1e 10       	mov    ecx,0x101e0ee0
1010ca43:	8b c3                	mov    eax,ebx
1010ca45:	8a 10                	mov    dl,BYTE PTR [eax]
1010ca47:	3a 11                	cmp    dl,BYTE PTR [ecx]
1010ca49:	75 1a                	jne    0x1010ca65
1010ca4b:	84 d2                	test   dl,dl
1010ca4d:	74 12                	je     0x1010ca61
1010ca4f:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1010ca52:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1010ca55:	75 0e                	jne    0x1010ca65
1010ca57:	83 c0 02             	add    eax,0x2
1010ca5a:	83 c1 02             	add    ecx,0x2
1010ca5d:	84 d2                	test   dl,dl
1010ca5f:	75 e4                	jne    0x1010ca45
1010ca61:	33 c0                	xor    eax,eax
1010ca63:	eb 05                	jmp    0x1010ca6a
1010ca65:	1b c0                	sbb    eax,eax
1010ca67:	83 c8 01             	or     eax,0x1
1010ca6a:	8b 8e 84 01 00 00    	mov    ecx,DWORD PTR [esi+0x184]
1010ca70:	85 c0                	test   eax,eax
1010ca72:	75 39                	jne    0x1010caad
1010ca74:	83 f9 10             	cmp    ecx,0x10
1010ca77:	7d 0e                	jge    0x1010ca87
1010ca79:	ff 77 08             	push   DWORD PTR [edi+0x8]
1010ca7c:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010ca82:	83 c4 04             	add    esp,0x4
1010ca85:	eb 48                	jmp    0x1010cacf
1010ca87:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010ca8c:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1010ca8f:	6a 10                	push   0x10
1010ca91:	8b 88 98 00 00 00    	mov    ecx,DWORD PTR [eax+0x98]
1010ca97:	8b 82 d0 01 00 00    	mov    eax,DWORD PTR [edx+0x1d0]
1010ca9d:	03 c1                	add    eax,ecx
1010ca9f:	50                   	push   eax
1010caa0:	8b 02                	mov    eax,DWORD PTR [edx]
1010caa2:	03 c1                	add    eax,ecx
1010caa4:	50                   	push   eax
1010caa5:	53                   	push   ebx
1010caa6:	68 ec 0e 1e 10       	push   0x101e0eec
1010caab:	eb 73                	jmp    0x1010cb20
1010caad:	83 f9 10             	cmp    ecx,0x10
1010cab0:	7d 4a                	jge    0x1010cafc
1010cab2:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1010cab8:	50                   	push   eax
1010cab9:	53                   	push   ebx
1010caba:	e8 a1 dc 00 00       	call   0x1011a760
1010cabf:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1010cac5:	50                   	push   eax
1010cac6:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010cacc:	83 c4 0c             	add    esp,0xc
1010cacf:	8b 8e 84 01 00 00    	mov    ecx,DWORD PTR [esi+0x184]
1010cad5:	89 84 8e 88 01 00 00 	mov    DWORD PTR [esi+ecx*4+0x188],eax
1010cadc:	ff 86 84 01 00 00    	inc    DWORD PTR [esi+0x184]
1010cae2:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1010cae9:	5f                   	pop    edi
1010caea:	5e                   	pop    esi
1010caeb:	5b                   	pop    ebx
1010caec:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1010caef:	33 cd                	xor    ecx,ebp
1010caf1:	e8 bd 10 03 00       	call   0x1013dbb3
1010caf6:	8b e5                	mov    esp,ebp
1010caf8:	5d                   	pop    ebp
1010caf9:	c2 04 00             	ret    0x4
1010cafc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010cb01:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1010cb04:	6a 10                	push   0x10
1010cb06:	8b 88 98 00 00 00    	mov    ecx,DWORD PTR [eax+0x98]
1010cb0c:	8b 82 d0 01 00 00    	mov    eax,DWORD PTR [edx+0x1d0]
1010cb12:	03 c1                	add    eax,ecx
1010cb14:	50                   	push   eax
1010cb15:	8b 02                	mov    eax,DWORD PTR [edx]
1010cb17:	03 c1                	add    eax,ecx
1010cb19:	50                   	push   eax
1010cb1a:	53                   	push   ebx
1010cb1b:	68 1c 0f 1e 10       	push   0x101e0f1c
1010cb20:	6a 01                	push   0x1
1010cb22:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010cb28:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1010cb2b:	83 c4 18             	add    esp,0x18
1010cb2e:	33 cd                	xor    ecx,ebp
1010cb30:	5f                   	pop    edi
1010cb31:	5e                   	pop    esi
1010cb32:	5b                   	pop    ebx
1010cb33:	e8 7b 10 03 00       	call   0x1013dbb3
1010cb38:	8b e5                	mov    esp,ebp
1010cb3a:	5d                   	pop    ebp
1010cb3b:	c2 04 00             	ret    0x4
