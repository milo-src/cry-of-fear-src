
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c8920 <.text+0xc7920>:
100c8920:	55                   	push   ebp
100c8921:	8b ec                	mov    ebp,esp
100c8923:	83 ec 08             	sub    esp,0x8
100c8926:	53                   	push   ebx
100c8927:	56                   	push   esi
100c8928:	57                   	push   edi
100c8929:	8b 7d 0c             	mov    edi,DWORD PTR [ebp+0xc]
100c892c:	33 c0                	xor    eax,eax
100c892e:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
100c8931:	8b cf                	mov    ecx,edi
100c8933:	83 cb ff             	or     ebx,0xffffffff
100c8936:	8b 07                	mov    eax,DWORD PTR [edi]
100c8938:	ff 90 48 01 00 00    	call   DWORD PTR [eax+0x148]
100c893e:	85 c0                	test   eax,eax
100c8940:	0f 84 c3 00 00 00    	je     0x100c8a09
100c8946:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
100c8949:	33 c0                	xor    eax,eax
100c894b:	81 c1 14 25 00 00    	add    ecx,0x2514
100c8951:	89 45 0c             	mov    DWORD PTR [ebp+0xc],eax
100c8954:	89 4d fc             	mov    DWORD PTR [ebp-0x4],ecx
100c8957:	8b 31                	mov    esi,DWORD PTR [ecx]
100c8959:	85 f6                	test   esi,esi
100c895b:	74 7b                	je     0x100c89d8
100c895d:	0f 1f 00             	nop    DWORD PTR [eax]
100c8960:	6b 86 68 01 00 00 2c 	imul   eax,DWORD PTR [esi+0x168],0x2c
100c8967:	8b 88 b0 18 23 10    	mov    ecx,DWORD PTR [eax+0x102318b0]
100c896d:	83 f9 ff             	cmp    ecx,0xffffffff
100c8970:	7e 30                	jle    0x100c89a2
100c8972:	6b 87 68 01 00 00 2c 	imul   eax,DWORD PTR [edi+0x168],0x2c
100c8979:	3b 88 b0 18 23 10    	cmp    ecx,DWORD PTR [eax+0x102318b0]
100c897f:	75 21                	jne    0x100c89a2
100c8981:	3b f7                	cmp    esi,edi
100c8983:	74 1d                	je     0x100c89a2
100c8985:	8b 06                	mov    eax,DWORD PTR [esi]
100c8987:	8b ce                	mov    ecx,esi
100c8989:	ff 90 40 01 00 00    	call   DWORD PTR [eax+0x140]
100c898f:	85 c0                	test   eax,eax
100c8991:	74 35                	je     0x100c89c8
100c8993:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
100c8996:	56                   	push   esi
100c8997:	e8 b4 d4 02 00       	call   0x100f5e50
100c899c:	85 c0                	test   eax,eax
100c899e:	75 5b                	jne    0x100c89fb
100c89a0:	eb 26                	jmp    0x100c89c8
100c89a2:	3b cb                	cmp    ecx,ebx
100c89a4:	7e 22                	jle    0x100c89c8
100c89a6:	3b f7                	cmp    esi,edi
100c89a8:	74 1e                	je     0x100c89c8
100c89aa:	8b 06                	mov    eax,DWORD PTR [esi]
100c89ac:	8b ce                	mov    ecx,esi
100c89ae:	ff 90 40 01 00 00    	call   DWORD PTR [eax+0x140]
100c89b4:	85 c0                	test   eax,eax
100c89b6:	74 10                	je     0x100c89c8
100c89b8:	6b 86 68 01 00 00 2c 	imul   eax,DWORD PTR [esi+0x168],0x2c
100c89bf:	89 75 f8             	mov    DWORD PTR [ebp-0x8],esi
100c89c2:	8b 98 b0 18 23 10    	mov    ebx,DWORD PTR [eax+0x102318b0]
100c89c8:	8b b6 64 01 00 00    	mov    esi,DWORD PTR [esi+0x164]
100c89ce:	85 f6                	test   esi,esi
100c89d0:	75 8e                	jne    0x100c8960
100c89d2:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
100c89d5:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100c89d8:	40                   	inc    eax
100c89d9:	83 c1 04             	add    ecx,0x4
100c89dc:	89 45 0c             	mov    DWORD PTR [ebp+0xc],eax
100c89df:	89 4d fc             	mov    DWORD PTR [ebp-0x4],ecx
100c89e2:	83 f8 06             	cmp    eax,0x6
100c89e5:	0f 8c 6c ff ff ff    	jl     0x100c8957
100c89eb:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
100c89ee:	85 c0                	test   eax,eax
100c89f0:	74 17                	je     0x100c8a09
100c89f2:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
100c89f5:	50                   	push   eax
100c89f6:	e8 55 d4 02 00       	call   0x100f5e50
100c89fb:	5f                   	pop    edi
100c89fc:	5e                   	pop    esi
100c89fd:	b8 01 00 00 00       	mov    eax,0x1
100c8a02:	5b                   	pop    ebx
100c8a03:	8b e5                	mov    esp,ebp
100c8a05:	5d                   	pop    ebp
100c8a06:	c2 08 00             	ret    0x8
100c8a09:	5f                   	pop    edi
100c8a0a:	5e                   	pop    esi
100c8a0b:	33 c0                	xor    eax,eax
100c8a0d:	5b                   	pop    ebx
100c8a0e:	8b e5                	mov    esp,ebp
100c8a10:	5d                   	pop    ebp
100c8a11:	c2 08 00             	ret    0x8
