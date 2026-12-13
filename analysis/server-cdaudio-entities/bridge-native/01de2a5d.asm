
D:\Steam\steamapps\common\Cry of Fear\hw.dll:     file format pei-i386


Disassembly of section .text:

01de2a5d <.text+0xe1a5d>:
 1de2a5d:	55                   	push   ebp
 1de2a5e:	8b ec                	mov    ebp,esp
 1de2a60:	83 ec 0c             	sub    esp,0xc
 1de2a63:	56                   	push   esi
 1de2a64:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
 1de2a67:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
 1de2a6a:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
 1de2a6e:	74 06                	je     0x1de2a76
 1de2a70:	83 7d 0c 00          	cmp    DWORD PTR [ebp+0xc],0x0
 1de2a74:	75 07                	jne    0x1de2a7d
 1de2a76:	33 c0                	xor    eax,eax
 1de2a78:	e9 b9 00 00 00       	jmp    0x1de2b36
 1de2a7d:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
 1de2a80:	0f be 11             	movsx  edx,BYTE PTR [ecx]
 1de2a83:	85 d2                	test   edx,edx
 1de2a85:	0f 84 a9 00 00 00    	je     0x1de2b34
 1de2a8b:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
 1de2a8e:	33 c9                	xor    ecx,ecx
 1de2a90:	8a 08                	mov    cl,BYTE PTR [eax]
 1de2a92:	51                   	push   ecx
 1de2a93:	e8 dc f9 08 00       	call   0x1e72474
 1de2a98:	83 c4 04             	add    esp,0x4
 1de2a9b:	8b f0                	mov    esi,eax
 1de2a9d:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
 1de2aa0:	33 c0                	xor    eax,eax
 1de2aa2:	8a 02                	mov    al,BYTE PTR [edx]
 1de2aa4:	50                   	push   eax
 1de2aa5:	e8 ca f9 08 00       	call   0x1e72474
 1de2aaa:	83 c4 04             	add    esp,0x4
 1de2aad:	3b f0                	cmp    esi,eax
 1de2aaf:	75 75                	jne    0x1de2b26
 1de2ab1:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
 1de2ab4:	83 c1 01             	add    ecx,0x1
 1de2ab7:	89 4d f8             	mov    DWORD PTR [ebp-0x8],ecx
 1de2aba:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
 1de2abd:	83 c2 01             	add    edx,0x1
 1de2ac0:	89 55 f4             	mov    DWORD PTR [ebp-0xc],edx
 1de2ac3:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
 1de2ac6:	0f be 08             	movsx  ecx,BYTE PTR [eax]
 1de2ac9:	85 c9                	test   ecx,ecx
 1de2acb:	74 4a                	je     0x1de2b17
 1de2acd:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
 1de2ad0:	0f be 02             	movsx  eax,BYTE PTR [edx]
 1de2ad3:	85 c0                	test   eax,eax
 1de2ad5:	75 04                	jne    0x1de2adb
 1de2ad7:	33 c0                	xor    eax,eax
 1de2ad9:	eb 5b                	jmp    0x1de2b36
 1de2adb:	8b 4d f8             	mov    ecx,DWORD PTR [ebp-0x8]
 1de2ade:	33 d2                	xor    edx,edx
 1de2ae0:	8a 11                	mov    dl,BYTE PTR [ecx]
 1de2ae2:	52                   	push   edx
 1de2ae3:	e8 8c f9 08 00       	call   0x1e72474
 1de2ae8:	83 c4 04             	add    esp,0x4
 1de2aeb:	8b f0                	mov    esi,eax
 1de2aed:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
 1de2af0:	33 c9                	xor    ecx,ecx
 1de2af2:	8a 08                	mov    cl,BYTE PTR [eax]
 1de2af4:	51                   	push   ecx
 1de2af5:	e8 7a f9 08 00       	call   0x1e72474
 1de2afa:	83 c4 04             	add    esp,0x4
 1de2afd:	3b f0                	cmp    esi,eax
 1de2aff:	74 02                	je     0x1de2b03
 1de2b01:	eb 14                	jmp    0x1de2b17
 1de2b03:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
 1de2b06:	83 c2 01             	add    edx,0x1
 1de2b09:	89 55 f8             	mov    DWORD PTR [ebp-0x8],edx
 1de2b0c:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
 1de2b0f:	83 c0 01             	add    eax,0x1
 1de2b12:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
 1de2b15:	eb ac                	jmp    0x1de2ac3
 1de2b17:	8b 4d f4             	mov    ecx,DWORD PTR [ebp-0xc]
 1de2b1a:	0f be 11             	movsx  edx,BYTE PTR [ecx]
 1de2b1d:	85 d2                	test   edx,edx
 1de2b1f:	75 05                	jne    0x1de2b26
 1de2b21:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
 1de2b24:	eb 10                	jmp    0x1de2b36
 1de2b26:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
 1de2b29:	83 c0 01             	add    eax,0x1
 1de2b2c:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
 1de2b2f:	e9 49 ff ff ff       	jmp    0x1de2a7d
 1de2b34:	33 c0                	xor    eax,eax
 1de2b36:	5e                   	pop    esi
 1de2b37:	8b e5                	mov    esp,ebp
 1de2b39:	5d                   	pop    ebp
 1de2b3a:	c3                   	ret
