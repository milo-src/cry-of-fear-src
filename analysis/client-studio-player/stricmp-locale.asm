
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1010b9e5 <.text+0x10a9e5>:
1010b9e5:	8b ff                	mov    edi,edi
1010b9e7:	55                   	push   ebp
1010b9e8:	8b ec                	mov    ebp,esp
1010b9ea:	83 ec 10             	sub    esp,0x10
1010b9ed:	56                   	push   esi
1010b9ee:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1010b9f1:	85 f6                	test   esi,esi
1010b9f3:	75 17                	jne    0x1010ba0c
1010b9f5:	e8 20 27 00 00       	call   0x1010e11a
1010b9fa:	c7 00 16 00 00 00    	mov    DWORD PTR [eax],0x16
1010ba00:	e8 c5 fc fe ff       	call   0x100fb6ca
1010ba05:	b8 ff ff ff 7f       	mov    eax,0x7fffffff
1010ba0a:	eb 64                	jmp    0x1010ba70
1010ba0c:	57                   	push   edi
1010ba0d:	8b 7d 0c             	mov    edi,DWORD PTR [ebp+0xc]
1010ba10:	85 ff                	test   edi,edi
1010ba12:	75 17                	jne    0x1010ba2b
1010ba14:	e8 01 27 00 00       	call   0x1010e11a
1010ba19:	c7 00 16 00 00 00    	mov    DWORD PTR [eax],0x16
1010ba1f:	e8 a6 fc fe ff       	call   0x100fb6ca
1010ba24:	b8 ff ff ff 7f       	mov    eax,0x7fffffff
1010ba29:	eb 44                	jmp    0x1010ba6f
1010ba2b:	53                   	push   ebx
1010ba2c:	ff 75 10             	push   DWORD PTR [ebp+0x10]
1010ba2f:	8d 4d f0             	lea    ecx,[ebp-0x10]
1010ba32:	e8 19 7b fd ff       	call   0x100e3550
1010ba37:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
1010ba3a:	8b 98 94 00 00 00    	mov    ebx,DWORD PTR [eax+0x94]
1010ba40:	0f b6 06             	movzx  eax,BYTE PTR [esi]
1010ba43:	46                   	inc    esi
1010ba44:	0f b6 0c 18          	movzx  ecx,BYTE PTR [eax+ebx*1]
1010ba48:	8a 07                	mov    al,BYTE PTR [edi]
1010ba4a:	8b d1                	mov    edx,ecx
1010ba4c:	0f b6 c0             	movzx  eax,al
1010ba4f:	47                   	inc    edi
1010ba50:	0f b6 04 18          	movzx  eax,BYTE PTR [eax+ebx*1]
1010ba54:	2b d0                	sub    edx,eax
1010ba56:	75 04                	jne    0x1010ba5c
1010ba58:	85 c9                	test   ecx,ecx
1010ba5a:	75 e4                	jne    0x1010ba40
1010ba5c:	80 7d fc 00          	cmp    BYTE PTR [ebp-0x4],0x0
1010ba60:	5b                   	pop    ebx
1010ba61:	74 0a                	je     0x1010ba6d
1010ba63:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
1010ba66:	83 a1 50 03 00 00 fd 	and    DWORD PTR [ecx+0x350],0xfffffffd
1010ba6d:	8b c2                	mov    eax,edx
1010ba6f:	5f                   	pop    edi
1010ba70:	5e                   	pop    esi
1010ba71:	c9                   	leave
1010ba72:	c3                   	ret
