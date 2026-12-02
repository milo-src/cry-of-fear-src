
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1010bba9 <.text+0x10aba9>:
1010bba9:	8b ff                	mov    edi,edi
1010bbab:	55                   	push   ebp
1010bbac:	8b ec                	mov    ebp,esp
1010bbae:	51                   	push   ecx
1010bbaf:	51                   	push   ecx
1010bbb0:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1010bbb3:	33 c0                	xor    eax,eax
1010bbb5:	53                   	push   ebx
1010bbb6:	8b 5d 0c             	mov    ebx,DWORD PTR [ebp+0xc]
1010bbb9:	56                   	push   esi
1010bbba:	57                   	push   edi
1010bbbb:	89 5d fc             	mov    DWORD PTR [ebp-0x4],ebx
1010bbbe:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
1010bbc1:	38 45 18             	cmp    BYTE PTR [ebp+0x18],al
1010bbc4:	74 11                	je     0x1010bbd7
1010bbc6:	8d 43 01             	lea    eax,[ebx+0x1]
1010bbc9:	c6 03 2d             	mov    BYTE PTR [ebx],0x2d
1010bbcc:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1010bbcf:	33 c0                	xor    eax,eax
1010bbd1:	40                   	inc    eax
1010bbd2:	f7 d9                	neg    ecx
1010bbd4:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
1010bbd7:	8b 5d fc             	mov    ebx,DWORD PTR [ebp-0x4]
1010bbda:	8b 75 f8             	mov    esi,DWORD PTR [ebp-0x8]
1010bbdd:	89 5d fc             	mov    DWORD PTR [ebp-0x4],ebx
1010bbe0:	33 d2                	xor    edx,edx
1010bbe2:	8b c1                	mov    eax,ecx
1010bbe4:	f7 75 14             	div    DWORD PTR [ebp+0x14]
1010bbe7:	6a 09                	push   0x9
1010bbe9:	8b c8                	mov    ecx,eax
1010bbeb:	8b fb                	mov    edi,ebx
1010bbed:	8d 43 01             	lea    eax,[ebx+0x1]
1010bbf0:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
1010bbf3:	58                   	pop    eax
1010bbf4:	3b c2                	cmp    eax,edx
1010bbf6:	1a c0                	sbb    al,al
1010bbf8:	24 27                	and    al,0x27
1010bbfa:	04 30                	add    al,0x30
1010bbfc:	02 c2                	add    al,dl
1010bbfe:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
1010bc01:	46                   	inc    esi
1010bc02:	88 03                	mov    BYTE PTR [ebx],al
1010bc04:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
1010bc07:	85 c9                	test   ecx,ecx
1010bc09:	74 06                	je     0x1010bc11
1010bc0b:	8b da                	mov    ebx,edx
1010bc0d:	3b f0                	cmp    esi,eax
1010bc0f:	72 cf                	jb     0x1010bbe0
1010bc11:	8b 5d 0c             	mov    ebx,DWORD PTR [ebp+0xc]
1010bc14:	3b f0                	cmp    esi,eax
1010bc16:	8b 75 fc             	mov    esi,DWORD PTR [ebp-0x4]
1010bc19:	72 16                	jb     0x1010bc31
1010bc1b:	c6 03 00             	mov    BYTE PTR [ebx],0x0
1010bc1e:	e8 f7 24 00 00       	call   0x1010e11a
1010bc23:	6a 22                	push   0x22
1010bc25:	5e                   	pop    esi
1010bc26:	89 30                	mov    DWORD PTR [eax],esi
1010bc28:	e8 9d fa fe ff       	call   0x100fb6ca
1010bc2d:	8b c6                	mov    eax,esi
1010bc2f:	eb 13                	jmp    0x1010bc44
1010bc31:	c6 02 00             	mov    BYTE PTR [edx],0x0
1010bc34:	8a 06                	mov    al,BYTE PTR [esi]
1010bc36:	8a 0f                	mov    cl,BYTE PTR [edi]
1010bc38:	88 07                	mov    BYTE PTR [edi],al
1010bc3a:	4f                   	dec    edi
1010bc3b:	88 0e                	mov    BYTE PTR [esi],cl
1010bc3d:	46                   	inc    esi
1010bc3e:	3b f7                	cmp    esi,edi
1010bc40:	72 f2                	jb     0x1010bc34
1010bc42:	33 c0                	xor    eax,eax
1010bc44:	5f                   	pop    edi
1010bc45:	5e                   	pop    esi
1010bc46:	5b                   	pop    ebx
1010bc47:	c9                   	leave
1010bc48:	c3                   	ret
