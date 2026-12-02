
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ace50 <.text+0xabe50>:
100ace50:	55                   	push   ebp
100ace51:	8b ec                	mov    ebp,esp
100ace53:	83 ec 18             	sub    esp,0x18
100ace56:	53                   	push   ebx
100ace57:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
100ace5a:	56                   	push   esi
100ace5b:	57                   	push   edi
100ace5c:	8b f9                	mov    edi,ecx
100ace5e:	be 14 b5 1c 10       	mov    esi,0x101cb514
100ace63:	8b 53 04             	mov    edx,DWORD PTR [ebx+0x4]
100ace66:	8b c2                	mov    eax,edx
100ace68:	8a 08                	mov    cl,BYTE PTR [eax]
100ace6a:	3a 0e                	cmp    cl,BYTE PTR [esi]
100ace6c:	75 1a                	jne    0x100ace88
100ace6e:	84 c9                	test   cl,cl
100ace70:	74 12                	je     0x100ace84
100ace72:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
100ace75:	3a 4e 01             	cmp    cl,BYTE PTR [esi+0x1]
100ace78:	75 0e                	jne    0x100ace88
100ace7a:	83 c0 02             	add    eax,0x2
100ace7d:	83 c6 02             	add    esi,0x2
100ace80:	84 c9                	test   cl,cl
100ace82:	75 e4                	jne    0x100ace68
100ace84:	33 c0                	xor    eax,eax
100ace86:	eb 05                	jmp    0x100ace8d
100ace88:	1b c0                	sbb    eax,eax
100ace8a:	83 c8 01             	or     eax,0x1
100ace8d:	85 c0                	test   eax,eax
100ace8f:	0f 85 09 01 00 00    	jne    0x100acf9e
100ace95:	ff 73 08             	push   DWORD PTR [ebx+0x8]
100ace98:	e8 c1 e6 0b 00       	call   0x1016b55e
100ace9d:	83 c4 04             	add    esp,0x4
100acea0:	c7 43 0c 01 00 00 00 	mov    DWORD PTR [ebx+0xc],0x1
100acea7:	83 e8 00             	sub    eax,0x0
100aceaa:	0f 84 a8 00 00 00    	je     0x100acf58
100aceb0:	83 e8 02             	sub    eax,0x2
100aceb3:	74 77                	je     0x100acf2c
100aceb5:	83 e8 01             	sub    eax,0x1
100aceb8:	74 46                	je     0x100acf00
100aceba:	8d 45 f4             	lea    eax,[ebp-0xc]
100acebd:	c7 45 f4 00 00 80 41 	mov    DWORD PTR [ebp-0xc],0x41800000
100acec4:	50                   	push   eax
100acec5:	8d 45 e8             	lea    eax,[ebp-0x18]
100acec8:	c7 45 f8 00 00 80 41 	mov    DWORD PTR [ebp-0x8],0x41800000
100acecf:	50                   	push   eax
100aced0:	ff 77 04             	push   DWORD PTR [edi+0x4]
100aced3:	c7 45 fc 00 00 10 42 	mov    DWORD PTR [ebp-0x4],0x42100000
100aceda:	c7 45 e8 00 00 80 c1 	mov    DWORD PTR [ebp-0x18],0xc1800000
100acee1:	c7 45 ec 00 00 80 c1 	mov    DWORD PTR [ebp-0x14],0xc1800000
100acee8:	c7 45 f0 00 00 10 c2 	mov    DWORD PTR [ebp-0x10],0xc2100000
100aceef:	e8 3c d1 06 00       	call   0x1011a030
100acef4:	83 c4 0c             	add    esp,0xc
100acef7:	5f                   	pop    edi
100acef8:	5e                   	pop    esi
100acef9:	5b                   	pop    ebx
100acefa:	8b e5                	mov    esp,ebp
100acefc:	5d                   	pop    ebp
100acefd:	c2 04 00             	ret    0x4
100acf00:	c7 45 e8 00 00 80 41 	mov    DWORD PTR [ebp-0x18],0x41800000
100acf07:	c7 45 ec 00 00 80 41 	mov    DWORD PTR [ebp-0x14],0x41800000
100acf0e:	c7 45 f0 00 00 90 41 	mov    DWORD PTR [ebp-0x10],0x41900000
100acf15:	c7 45 f4 00 00 80 c1 	mov    DWORD PTR [ebp-0xc],0xc1800000
100acf1c:	c7 45 f8 00 00 80 c1 	mov    DWORD PTR [ebp-0x8],0xc1800000
100acf23:	c7 45 fc 00 00 90 c1 	mov    DWORD PTR [ebp-0x4],0xc1900000
100acf2a:	eb 56                	jmp    0x100acf82
100acf2c:	c7 45 e8 00 00 00 42 	mov    DWORD PTR [ebp-0x18],0x42000000
100acf33:	c7 45 ec 00 00 00 42 	mov    DWORD PTR [ebp-0x14],0x42000000
100acf3a:	c7 45 f0 00 00 10 42 	mov    DWORD PTR [ebp-0x10],0x42100000
100acf41:	c7 45 f4 00 00 00 c2 	mov    DWORD PTR [ebp-0xc],0xc2000000
100acf48:	c7 45 f8 00 00 00 c2 	mov    DWORD PTR [ebp-0x8],0xc2000000
100acf4f:	c7 45 fc 00 00 10 c2 	mov    DWORD PTR [ebp-0x4],0xc2100000
100acf56:	eb 2a                	jmp    0x100acf82
100acf58:	c7 45 e8 00 00 00 41 	mov    DWORD PTR [ebp-0x18],0x41000000
100acf5f:	c7 45 ec 00 00 00 41 	mov    DWORD PTR [ebp-0x14],0x41000000
100acf66:	c7 45 f0 00 00 00 41 	mov    DWORD PTR [ebp-0x10],0x41000000
100acf6d:	c7 45 f4 00 00 00 c1 	mov    DWORD PTR [ebp-0xc],0xc1000000
100acf74:	c7 45 f8 00 00 00 c1 	mov    DWORD PTR [ebp-0x8],0xc1000000
100acf7b:	c7 45 fc 00 00 00 c1 	mov    DWORD PTR [ebp-0x4],0xc1000000
100acf82:	8d 45 e8             	lea    eax,[ebp-0x18]
100acf85:	50                   	push   eax
100acf86:	8d 45 f4             	lea    eax,[ebp-0xc]
100acf89:	50                   	push   eax
100acf8a:	ff 77 04             	push   DWORD PTR [edi+0x4]
100acf8d:	e8 9e d0 06 00       	call   0x1011a030
100acf92:	83 c4 0c             	add    esp,0xc
100acf95:	5f                   	pop    edi
100acf96:	5e                   	pop    esi
100acf97:	5b                   	pop    ebx
100acf98:	8b e5                	mov    esp,ebp
100acf9a:	5d                   	pop    ebp
100acf9b:	c2 04 00             	ret    0x4
100acf9e:	b8 1c b5 1c 10       	mov    eax,0x101cb51c
100acfa3:	8a 0a                	mov    cl,BYTE PTR [edx]
100acfa5:	3a 08                	cmp    cl,BYTE PTR [eax]
100acfa7:	75 1a                	jne    0x100acfc3
100acfa9:	84 c9                	test   cl,cl
100acfab:	74 12                	je     0x100acfbf
100acfad:	8a 4a 01             	mov    cl,BYTE PTR [edx+0x1]
100acfb0:	3a 48 01             	cmp    cl,BYTE PTR [eax+0x1]
100acfb3:	75 0e                	jne    0x100acfc3
100acfb5:	83 c2 02             	add    edx,0x2
100acfb8:	83 c0 02             	add    eax,0x2
100acfbb:	84 c9                	test   cl,cl
100acfbd:	75 e4                	jne    0x100acfa3
100acfbf:	33 c0                	xor    eax,eax
100acfc1:	eb 05                	jmp    0x100acfc8
100acfc3:	1b c0                	sbb    eax,eax
100acfc5:	83 c8 01             	or     eax,0x1
100acfc8:	85 c0                	test   eax,eax
100acfca:	75 29                	jne    0x100acff5
100acfcc:	ff 73 08             	push   DWORD PTR [ebx+0x8]
100acfcf:	e8 18 26 0c 00       	call   0x1016f5ec
100acfd4:	83 c4 04             	add    esp,0x4
100acfd7:	e8 74 0f 09 00       	call   0x1013df50
100acfdc:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100acfdf:	5f                   	pop    edi
100acfe0:	5e                   	pop    esi
100acfe1:	89 81 10 01 00 00    	mov    DWORD PTR [ecx+0x110],eax
100acfe7:	c7 43 0c 01 00 00 00 	mov    DWORD PTR [ebx+0xc],0x1
100acfee:	5b                   	pop    ebx
100acfef:	8b e5                	mov    esp,ebp
100acff1:	5d                   	pop    ebp
100acff2:	c2 04 00             	ret    0x4
100acff5:	53                   	push   ebx
100acff6:	8b cf                	mov    ecx,edi
100acff8:	e8 93 fb ff ff       	call   0x100acb90
100acffd:	5f                   	pop    edi
100acffe:	5e                   	pop    esi
100acfff:	5b                   	pop    ebx
100ad000:	8b e5                	mov    esp,ebp
100ad002:	5d                   	pop    ebp
100ad003:	c2 04 00             	ret    0x4
