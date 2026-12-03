
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1010b963 <.text+0x10a963>:
1010b963:	8b ff                	mov    edi,edi
1010b965:	55                   	push   ebp
1010b966:	8b ec                	mov    ebp,esp
1010b968:	56                   	push   esi
1010b969:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1010b96c:	57                   	push   edi
1010b96d:	8b 7d 0c             	mov    edi,DWORD PTR [ebp+0xc]
1010b970:	0f b6 0e             	movzx  ecx,BYTE PTR [esi]
1010b973:	8d 41 bf             	lea    eax,[ecx-0x41]
1010b976:	83 f8 19             	cmp    eax,0x19
1010b979:	77 03                	ja     0x1010b97e
1010b97b:	83 c1 20             	add    ecx,0x20
1010b97e:	0f b6 17             	movzx  edx,BYTE PTR [edi]
1010b981:	46                   	inc    esi
1010b982:	8d 42 bf             	lea    eax,[edx-0x41]
1010b985:	83 f8 19             	cmp    eax,0x19
1010b988:	77 03                	ja     0x1010b98d
1010b98a:	83 c2 20             	add    edx,0x20
1010b98d:	8b c1                	mov    eax,ecx
1010b98f:	47                   	inc    edi
1010b990:	2b c2                	sub    eax,edx
1010b992:	75 04                	jne    0x1010b998
1010b994:	85 c9                	test   ecx,ecx
1010b996:	75 d8                	jne    0x1010b970
1010b998:	5f                   	pop    edi
1010b999:	5e                   	pop    esi
1010b99a:	5d                   	pop    ebp
1010b99b:	c3                   	ret
