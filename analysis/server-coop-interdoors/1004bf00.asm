
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1004bf00 <.text+0x4af00>:
1004bf00:	55                   	push   ebp
1004bf01:	8b ec                	mov    ebp,esp
1004bf03:	81 ec 84 00 00 00    	sub    esp,0x84
1004bf09:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
1004bf0e:	33 c5                	xor    eax,ebp
1004bf10:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1004bf13:	56                   	push   esi
1004bf14:	57                   	push   edi
1004bf15:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1004bf18:	8b f1                	mov    esi,ecx
1004bf1a:	85 ff                	test   edi,edi
1004bf1c:	0f 84 c6 01 00 00    	je     0x1004c0e8
1004bf22:	8b 07                	mov    eax,DWORD PTR [edi]
1004bf24:	8b cf                	mov    ecx,edi
1004bf26:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1004bf2c:	85 c0                	test   eax,eax
1004bf2e:	0f 84 b4 01 00 00    	je     0x1004c0e8
1004bf34:	80 be 00 01 00 00 00 	cmp    BYTE PTR [esi+0x100],0x0
1004bf3b:	0f 85 a7 01 00 00    	jne    0x1004c0e8
1004bf41:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
1004bf47:	f3 0f 10 86 28 01 00 	movss  xmm0,DWORD PTR [esi+0x128]
1004bf4e:	00 
1004bf4f:	0f 2f 01             	comiss xmm0,DWORD PTR [ecx]
1004bf52:	0f 87 90 01 00 00    	ja     0x1004c0e8
1004bf58:	8b 96 24 01 00 00    	mov    edx,DWORD PTR [esi+0x124]
1004bf5e:	53                   	push   ebx
1004bf5f:	85 d2                	test   edx,edx
1004bf61:	74 63                	je     0x1004bfc6
1004bf63:	8b 81 98 00 00 00    	mov    eax,DWORD PTR [ecx+0x98]
1004bf69:	03 c2                	add    eax,edx
1004bf6b:	50                   	push   eax
1004bf6c:	6a 00                	push   0x0
1004bf6e:	e8 1d c6 0c 00       	call   0x10118590
1004bf73:	83 c4 08             	add    esp,0x8
1004bf76:	85 c0                	test   eax,eax
1004bf78:	74 46                	je     0x1004bfc0
1004bf7a:	8b 58 04             	mov    ebx,DWORD PTR [eax+0x4]
1004bf7d:	68 84 0c 1b 10       	push   0x101b0c84
1004bf82:	53                   	push   ebx
1004bf83:	e8 68 eb fb ff       	call   0x1000aaf0
1004bf88:	83 c4 08             	add    esp,0x8
1004bf8b:	85 c0                	test   eax,eax
1004bf8d:	74 31                	je     0x1004bfc0
1004bf8f:	53                   	push   ebx
1004bf90:	e8 bb d6 ff ff       	call   0x10049650
1004bf95:	8b d8                	mov    ebx,eax
1004bf97:	83 c4 04             	add    esp,0x4
1004bf9a:	85 db                	test   ebx,ebx
1004bf9c:	74 13                	je     0x1004bfb1
1004bf9e:	8b cb                	mov    ecx,ebx
1004bfa0:	e8 3b f1 ff ff       	call   0x1004b0e0
1004bfa5:	85 c0                	test   eax,eax
1004bfa7:	74 08                	je     0x1004bfb1
1004bfa9:	57                   	push   edi
1004bfaa:	8b cb                	mov    ecx,ebx
1004bfac:	e8 9f fe ff ff       	call   0x1004be50
1004bfb1:	c7 86 24 01 00 00 00 	mov    DWORD PTR [esi+0x124],0x0
1004bfb8:	00 00 00 
1004bfbb:	e9 0e 01 00 00       	jmp    0x1004c0ce
1004bfc0:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
1004bfc6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004bfc9:	8b 80 9c 01 00 00    	mov    eax,DWORD PTR [eax+0x19c]
1004bfcf:	85 c0                	test   eax,eax
1004bfd1:	74 3d                	je     0x1004c010
1004bfd3:	8b 40 7c             	mov    eax,DWORD PTR [eax+0x7c]
1004bfd6:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1004bfd9:	8b 80 d4 01 00 00    	mov    eax,DWORD PTR [eax+0x1d4]
1004bfdf:	03 81 98 00 00 00    	add    eax,DWORD PTR [ecx+0x98]
1004bfe5:	50                   	push   eax
1004bfe6:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1004bfec:	68 90 0c 1b 10       	push   0x101b0c90
1004bff1:	50                   	push   eax
1004bff2:	e8 69 31 fd ff       	call   0x1001f160
1004bff7:	6a 00                	push   0x0
1004bff9:	6a 05                	push   0x5
1004bffb:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1004c001:	50                   	push   eax
1004c002:	57                   	push   edi
1004c003:	e8 08 d8 0c 00       	call   0x10119810
1004c008:	83 c4 1c             	add    esp,0x1c
1004c00b:	e9 be 00 00 00       	jmp    0x1004c0ce
1004c010:	8b 07                	mov    eax,DWORD PTR [edi]
1004c012:	8b cf                	mov    ecx,edi
1004c014:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1004c01a:	85 c0                	test   eax,eax
1004c01c:	74 24                	je     0x1004c042
1004c01e:	83 be 04 01 00 00 00 	cmp    DWORD PTR [esi+0x104],0x0
1004c025:	74 1b                	je     0x1004c042
1004c027:	ff 77 04             	push   DWORD PTR [edi+0x4]
1004c02a:	e8 b1 65 fc ff       	call   0x100125e0
1004c02f:	83 c4 04             	add    esp,0x4
1004c032:	85 c0                	test   eax,eax
1004c034:	74 0c                	je     0x1004c042
1004c036:	8b 8e 04 01 00 00    	mov    ecx,DWORD PTR [esi+0x104]
1004c03c:	89 88 ec 05 00 00    	mov    DWORD PTR [eax+0x5ec],ecx
1004c042:	8b ce                	mov    ecx,esi
1004c044:	e8 97 f0 ff ff       	call   0x1004b0e0
1004c049:	85 c0                	test   eax,eax
1004c04b:	74 68                	je     0x1004c0b5
1004c04d:	8b 8e 18 01 00 00    	mov    ecx,DWORD PTR [esi+0x118]
1004c053:	85 c9                	test   ecx,ecx
1004c055:	74 1b                	je     0x1004c072
1004c057:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004c05c:	6a 00                	push   0x0
1004c05e:	6a 05                	push   0x5
1004c060:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1004c066:	03 c1                	add    eax,ecx
1004c068:	50                   	push   eax
1004c069:	57                   	push   edi
1004c06a:	e8 a1 d7 0c 00       	call   0x10119810
1004c06f:	83 c4 10             	add    esp,0x10
1004c072:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1004c075:	8b 91 f4 01 00 00    	mov    edx,DWORD PTR [ecx+0x1f4]
1004c07b:	85 d2                	test   edx,edx
1004c07d:	74 4f                	je     0x1004c0ce
1004c07f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004c084:	6a 64                	push   0x64
1004c086:	6a 00                	push   0x0
1004c088:	83 ec 08             	sub    esp,0x8
1004c08b:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1004c091:	03 c2                	add    eax,edx
1004c093:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1004c09a:	3f 
1004c09b:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1004c0a2:	50                   	push   eax
1004c0a3:	6a 04                	push   0x4
1004c0a5:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1004c0ab:	e8 40 09 0b 00       	call   0x100fc9f0
1004c0b0:	83 c4 1c             	add    esp,0x1c
1004c0b3:	eb 19                	jmp    0x1004c0ce
1004c0b5:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1004c0b8:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1004c0bb:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
1004c0c1:	89 81 9c 01 00 00    	mov    DWORD PTR [ecx+0x19c],eax
1004c0c7:	8b ce                	mov    ecx,esi
1004c0c9:	e8 c2 fa ff ff       	call   0x1004bb90
1004c0ce:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004c0d3:	5b                   	pop    ebx
1004c0d4:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1004c0d8:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1004c0df:	10 
1004c0e0:	f3 0f 11 86 28 01 00 	movss  DWORD PTR [esi+0x128],xmm0
1004c0e7:	00 
1004c0e8:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1004c0eb:	5f                   	pop    edi
1004c0ec:	33 cd                	xor    ecx,ebp
1004c0ee:	5e                   	pop    esi
1004c0ef:	e8 bf 1a 0f 00       	call   0x1013dbb3
1004c0f4:	8b e5                	mov    esp,ebp
1004c0f6:	5d                   	pop    ebp
1004c0f7:	c2 10 00             	ret    0x10
