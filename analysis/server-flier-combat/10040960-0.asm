
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10040960 <.text+0x3f960>:
10040960:	55                   	push   ebp
10040961:	8b ec                	mov    ebp,esp
10040963:	53                   	push   ebx
10040964:	56                   	push   esi
10040965:	57                   	push   edi
10040966:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10040969:	8b f1                	mov    esi,ecx
1004096b:	8d 47 f4             	lea    eax,[edi-0xc]
1004096e:	83 f8 1d             	cmp    eax,0x1d
10040971:	77 76                	ja     0x100409e9
10040973:	0f b6 80 0c 0a 04 10 	movzx  eax,BYTE PTR [eax+0x10040a0c]
1004097a:	ff 24 85 f8 09 04 10 	jmp    DWORD PTR [eax*4+0x100409f8]
10040981:	5f                   	pop    edi
10040982:	5e                   	pop    esi
10040983:	b8 14 23 21 10       	mov    eax,0x10212314
10040988:	5b                   	pop    ebx
10040989:	5d                   	pop    ebp
1004098a:	c2 04 00             	ret    0x4
1004098d:	5f                   	pop    edi
1004098e:	5e                   	pop    esi
1004098f:	b8 a0 23 21 10       	mov    eax,0x102123a0
10040994:	5b                   	pop    ebx
10040995:	5d                   	pop    ebp
10040996:	c2 04 00             	ret    0x4
10040999:	5f                   	pop    edi
1004099a:	5e                   	pop    esi
1004099b:	b8 ec 23 21 10       	mov    eax,0x102123ec
100409a0:	5b                   	pop    ebx
100409a1:	5d                   	pop    ebp
100409a2:	c2 04 00             	ret    0x4
100409a5:	8d 8e 84 01 00 00    	lea    ecx,[esi+0x184]
100409ab:	e8 d0 6d fd ff       	call   0x10017780
100409b0:	85 c0                	test   eax,eax
100409b2:	74 35                	je     0x100409e9
100409b4:	8d 8e 84 01 00 00    	lea    ecx,[esi+0x184]
100409ba:	e8 e1 6d fd ff       	call   0x100177a0
100409bf:	8b c8                	mov    ecx,eax
100409c1:	8b 10                	mov    edx,DWORD PTR [eax]
100409c3:	ff 92 bc 00 00 00    	call   DWORD PTR [edx+0xbc]
100409c9:	85 c0                	test   eax,eax
100409cb:	74 1c                	je     0x100409e9
100409cd:	f6 86 80 01 00 00 20 	test   BYTE PTR [esi+0x180],0x20
100409d4:	75 13                	jne    0x100409e9
100409d6:	8b 06                	mov    eax,DWORD PTR [esi]
100409d8:	8b ce                	mov    ecx,esi
100409da:	6a 18                	push   0x18
100409dc:	ff 90 8c 01 00 00    	call   DWORD PTR [eax+0x18c]
100409e2:	5f                   	pop    edi
100409e3:	5e                   	pop    esi
100409e4:	5b                   	pop    ebx
100409e5:	5d                   	pop    ebp
100409e6:	c2 04 00             	ret    0x4
100409e9:	57                   	push   edi
100409ea:	8b ce                	mov    ecx,esi
100409ec:	e8 7f c0 04 00       	call   0x1008ca70
100409f1:	5f                   	pop    edi
100409f2:	5e                   	pop    esi
100409f3:	5b                   	pop    ebx
100409f4:	5d                   	pop    ebp
100409f5:	c2 04 00             	ret    0x4
