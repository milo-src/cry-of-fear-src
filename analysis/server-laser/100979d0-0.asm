
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100979d0 <.text+0x969d0>:
100979d0:	55                   	push   ebp
100979d1:	8b ec                	mov    ebp,esp
100979d3:	83 ec 08             	sub    esp,0x8
100979d6:	ba d0 0f 1c 10       	mov    edx,0x101c0fd0
100979db:	53                   	push   ebx
100979dc:	56                   	push   esi
100979dd:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100979e0:	8b d9                	mov    ebx,ecx
100979e2:	57                   	push   edi
100979e3:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
100979e6:	8b c7                	mov    eax,edi
100979e8:	8a 08                	mov    cl,BYTE PTR [eax]
100979ea:	3a 0a                	cmp    cl,BYTE PTR [edx]
100979ec:	75 1a                	jne    0x10097a08
100979ee:	84 c9                	test   cl,cl
100979f0:	74 12                	je     0x10097a04
100979f2:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
100979f5:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
100979f8:	75 0e                	jne    0x10097a08
100979fa:	83 c0 02             	add    eax,0x2
100979fd:	83 c2 02             	add    edx,0x2
10097a00:	84 c9                	test   cl,cl
10097a02:	75 e4                	jne    0x100979e8
10097a04:	33 c0                	xor    eax,eax
10097a06:	eb 05                	jmp    0x10097a0d
10097a08:	1b c0                	sbb    eax,eax
10097a0a:	83 c8 01             	or     eax,0x1
10097a0d:	85 c0                	test   eax,eax
10097a0f:	75 22                	jne    0x10097a33
10097a11:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097a14:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10097a1a:	83 c4 04             	add    esp,0x4
10097a1d:	89 83 00 01 00 00    	mov    DWORD PTR [ebx+0x100],eax
10097a23:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097a2a:	5f                   	pop    edi
10097a2b:	5e                   	pop    esi
10097a2c:	5b                   	pop    ebx
10097a2d:	8b e5                	mov    esp,ebp
10097a2f:	5d                   	pop    ebp
10097a30:	c2 04 00             	ret    0x4
10097a33:	b9 dc 0f 1c 10       	mov    ecx,0x101c0fdc
10097a38:	8b c7                	mov    eax,edi
10097a3a:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
10097a40:	8a 10                	mov    dl,BYTE PTR [eax]
10097a42:	3a 11                	cmp    dl,BYTE PTR [ecx]
10097a44:	75 1a                	jne    0x10097a60
10097a46:	84 d2                	test   dl,dl
10097a48:	74 12                	je     0x10097a5c
10097a4a:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10097a4d:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10097a50:	75 0e                	jne    0x10097a60
10097a52:	83 c0 02             	add    eax,0x2
10097a55:	83 c1 02             	add    ecx,0x2
10097a58:	84 d2                	test   dl,dl
10097a5a:	75 e4                	jne    0x10097a40
10097a5c:	33 c0                	xor    eax,eax
10097a5e:	eb 05                	jmp    0x10097a65
10097a60:	1b c0                	sbb    eax,eax
10097a62:	83 c8 01             	or     eax,0x1
10097a65:	85 c0                	test   eax,eax
10097a67:	75 25                	jne    0x10097a8e
10097a69:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097a6c:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10097a72:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
10097a75:	83 c4 04             	add    esp,0x4
10097a78:	5f                   	pop    edi
10097a79:	89 81 d8 01 00 00    	mov    DWORD PTR [ecx+0x1d8],eax
10097a7f:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097a86:	5e                   	pop    esi
10097a87:	5b                   	pop    ebx
10097a88:	8b e5                	mov    esp,ebp
10097a8a:	5d                   	pop    ebp
10097a8b:	c2 04 00             	ret    0x4
10097a8e:	b9 e8 0f 1c 10       	mov    ecx,0x101c0fe8
10097a93:	8b c7                	mov    eax,edi
10097a95:	8a 10                	mov    dl,BYTE PTR [eax]
10097a97:	3a 11                	cmp    dl,BYTE PTR [ecx]
10097a99:	75 1a                	jne    0x10097ab5
10097a9b:	84 d2                	test   dl,dl
10097a9d:	74 12                	je     0x10097ab1
10097a9f:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10097aa2:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10097aa5:	75 0e                	jne    0x10097ab5
10097aa7:	83 c0 02             	add    eax,0x2
10097aaa:	83 c1 02             	add    ecx,0x2
10097aad:	84 d2                	test   dl,dl
10097aaf:	75 e4                	jne    0x10097a95
10097ab1:	33 c0                	xor    eax,eax
10097ab3:	eb 05                	jmp    0x10097aba
10097ab5:	1b c0                	sbb    eax,eax
10097ab7:	83 c8 01             	or     eax,0x1
10097aba:	85 c0                	test   eax,eax
10097abc:	75 21                	jne    0x10097adf
10097abe:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097ac1:	e8 98 3a 0d 00       	call   0x1016b55e
10097ac6:	83 c4 04             	add    esp,0x4
10097ac9:	89 83 04 01 00 00    	mov    DWORD PTR [ebx+0x104],eax
10097acf:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097ad6:	5f                   	pop    edi
10097ad7:	5e                   	pop    esi
10097ad8:	5b                   	pop    ebx
10097ad9:	8b e5                	mov    esp,ebp
10097adb:	5d                   	pop    ebp
10097adc:	c2 04 00             	ret    0x4
10097adf:	68 f8 0f 1c 10       	push   0x101c0ff8
10097ae4:	57                   	push   edi
10097ae5:	e8 b6 30 f7 ff       	call   0x1000aba0
10097aea:	83 c4 08             	add    esp,0x8
10097aed:	85 c0                	test   eax,eax
10097aef:	74 35                	je     0x10097b26
10097af1:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097af4:	e8 f3 7a 0d 00       	call   0x1016f5ec
10097af9:	dd 5d f8             	fstp   QWORD PTR [ebp-0x8]
10097afc:	f2 0f 2c 45 f8       	cvttsd2si eax,QWORD PTR [ebp-0x8]
10097b01:	83 c4 04             	add    esp,0x4
10097b04:	5f                   	pop    edi
10097b05:	66 0f 6e c0          	movd   xmm0,eax
10097b09:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10097b0c:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10097b0f:	f3 0f 11 80 48 01 00 	movss  DWORD PTR [eax+0x148],xmm0
10097b16:	00 
10097b17:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097b1e:	5e                   	pop    esi
10097b1f:	5b                   	pop    ebx
10097b20:	8b e5                	mov    esp,ebp
10097b22:	5d                   	pop    ebp
10097b23:	c2 04 00             	ret    0x4
10097b26:	68 b8 0e 1c 10       	push   0x101c0eb8
10097b2b:	57                   	push   edi
10097b2c:	e8 6f 30 f7 ff       	call   0x1000aba0
10097b31:	83 c4 08             	add    esp,0x8
10097b34:	85 c0                	test   eax,eax
10097b36:	74 24                	je     0x10097b5c
10097b38:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097b3b:	e8 1e 3a 0d 00       	call   0x1016b55e
10097b40:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
10097b43:	83 c4 04             	add    esp,0x4
10097b46:	5f                   	pop    edi
10097b47:	89 81 14 01 00 00    	mov    DWORD PTR [ecx+0x114],eax
10097b4d:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097b54:	5e                   	pop    esi
10097b55:	5b                   	pop    ebx
10097b56:	8b e5                	mov    esp,ebp
10097b58:	5d                   	pop    ebp
10097b59:	c2 04 00             	ret    0x4
10097b5c:	68 c8 0e 1c 10       	push   0x101c0ec8
10097b61:	57                   	push   edi
10097b62:	e8 39 30 f7 ff       	call   0x1000aba0
10097b67:	83 c4 08             	add    esp,0x8
10097b6a:	85 c0                	test   eax,eax
10097b6c:	74 2d                	je     0x10097b9b
10097b6e:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097b71:	e8 e8 39 0d 00       	call   0x1016b55e
10097b76:	83 c4 04             	add    esp,0x4
10097b79:	66 0f 6e c0          	movd   xmm0,eax
10097b7d:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10097b80:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10097b83:	5f                   	pop    edi
10097b84:	f3 0f 11 80 38 01 00 	movss  DWORD PTR [eax+0x138],xmm0
10097b8b:	00 
10097b8c:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097b93:	5e                   	pop    esi
10097b94:	5b                   	pop    ebx
10097b95:	8b e5                	mov    esp,ebp
10097b97:	5d                   	pop    ebp
10097b98:	c2 04 00             	ret    0x4
10097b9b:	68 e4 0e 1c 10       	push   0x101c0ee4
10097ba0:	57                   	push   edi
10097ba1:	e8 fa 2f f7 ff       	call   0x1000aba0
10097ba6:	83 c4 08             	add    esp,0x8
10097ba9:	85 c0                	test   eax,eax
10097bab:	74 25                	je     0x10097bd2
10097bad:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097bb0:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10097bb6:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
10097bb9:	83 c4 04             	add    esp,0x4
10097bbc:	5f                   	pop    edi
10097bbd:	89 81 b8 00 00 00    	mov    DWORD PTR [ecx+0xb8],eax
10097bc3:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097bca:	5e                   	pop    esi
10097bcb:	5b                   	pop    ebx
10097bcc:	8b e5                	mov    esp,ebp
10097bce:	5d                   	pop    ebp
10097bcf:	c2 04 00             	ret    0x4
10097bd2:	68 00 10 1c 10       	push   0x101c1000
10097bd7:	57                   	push   edi
10097bd8:	e8 c3 2f f7 ff       	call   0x1000aba0
10097bdd:	83 c4 08             	add    esp,0x8
10097be0:	85 c0                	test   eax,eax
10097be2:	74 22                	je     0x10097c06
10097be4:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097be7:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10097bed:	83 c4 04             	add    esp,0x4
10097bf0:	89 83 e4 00 00 00    	mov    DWORD PTR [ebx+0xe4],eax
10097bf6:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097bfd:	5f                   	pop    edi
10097bfe:	5e                   	pop    esi
10097bff:	5b                   	pop    ebx
10097c00:	8b e5                	mov    esp,ebp
10097c02:	5d                   	pop    ebp
10097c03:	c2 04 00             	ret    0x4
10097c06:	68 0c 10 1c 10       	push   0x101c100c
10097c0b:	57                   	push   edi
10097c0c:	e8 8f 2f f7 ff       	call   0x1000aba0
10097c11:	83 c4 08             	add    esp,0x8
10097c14:	85 c0                	test   eax,eax
10097c16:	74 22                	je     0x10097c3a
10097c18:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097c1b:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10097c21:	83 c4 04             	add    esp,0x4
10097c24:	89 83 e8 00 00 00    	mov    DWORD PTR [ebx+0xe8],eax
10097c2a:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097c31:	5f                   	pop    edi
10097c32:	5e                   	pop    esi
10097c33:	5b                   	pop    ebx
10097c34:	8b e5                	mov    esp,ebp
10097c36:	5d                   	pop    ebp
10097c37:	c2 04 00             	ret    0x4
10097c3a:	68 ec 0e 1c 10       	push   0x101c0eec
10097c3f:	57                   	push   edi
10097c40:	e8 5b 2f f7 ff       	call   0x1000aba0
10097c45:	83 c4 08             	add    esp,0x8
10097c48:	85 c0                	test   eax,eax
10097c4a:	74 2d                	je     0x10097c79
10097c4c:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097c4f:	e8 0a 39 0d 00       	call   0x1016b55e
10097c54:	83 c4 04             	add    esp,0x4
10097c57:	66 0f 6e c0          	movd   xmm0,eax
10097c5b:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10097c5e:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10097c61:	5f                   	pop    edi
10097c62:	f3 0f 11 80 34 01 00 	movss  DWORD PTR [eax+0x134],xmm0
10097c69:	00 
10097c6a:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097c71:	5e                   	pop    esi
10097c72:	5b                   	pop    ebx
10097c73:	8b e5                	mov    esp,ebp
10097c75:	5d                   	pop    ebp
10097c76:	c2 04 00             	ret    0x4
10097c79:	68 00 0f 1c 10       	push   0x101c0f00
10097c7e:	57                   	push   edi
10097c7f:	e8 1c 2f f7 ff       	call   0x1000aba0
10097c84:	83 c4 08             	add    esp,0x8
10097c87:	85 c0                	test   eax,eax
10097c89:	74 2e                	je     0x10097cb9
10097c8b:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097c8e:	e8 59 79 0d 00       	call   0x1016f5ec
10097c93:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10097c96:	83 c4 04             	add    esp,0x4
10097c99:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
10097c9c:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
10097ca1:	5f                   	pop    edi
10097ca2:	f3 0f 11 80 e4 01 00 	movss  DWORD PTR [eax+0x1e4],xmm0
10097ca9:	00 
10097caa:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097cb1:	5e                   	pop    esi
10097cb2:	5b                   	pop    ebx
10097cb3:	8b e5                	mov    esp,ebp
10097cb5:	5d                   	pop    ebp
10097cb6:	c2 04 00             	ret    0x4
10097cb9:	68 48 ff 1b 10       	push   0x101bff48
10097cbe:	57                   	push   edi
10097cbf:	e8 dc 2e f7 ff       	call   0x1000aba0
10097cc4:	83 c4 08             	add    esp,0x8
10097cc7:	85 c0                	test   eax,eax
10097cc9:	74 21                	je     0x10097cec
10097ccb:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097cce:	e8 8b 38 0d 00       	call   0x1016b55e
10097cd3:	83 c4 04             	add    esp,0x4
10097cd6:	89 83 f8 00 00 00    	mov    DWORD PTR [ebx+0xf8],eax
10097cdc:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097ce3:	5f                   	pop    edi
10097ce4:	5e                   	pop    esi
10097ce5:	5b                   	pop    ebx
10097ce6:	8b e5                	mov    esp,ebp
10097ce8:	5d                   	pop    ebp
10097ce9:	c2 04 00             	ret    0x4
10097cec:	68 58 ff 1b 10       	push   0x101bff58
10097cf1:	57                   	push   edi
10097cf2:	e8 a9 2e f7 ff       	call   0x1000aba0
10097cf7:	83 c4 08             	add    esp,0x8
10097cfa:	85 c0                	test   eax,eax
10097cfc:	74 21                	je     0x10097d1f
10097cfe:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097d01:	e8 58 38 0d 00       	call   0x1016b55e
10097d06:	83 c4 04             	add    esp,0x4
10097d09:	89 83 fc 00 00 00    	mov    DWORD PTR [ebx+0xfc],eax
10097d0f:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097d16:	5f                   	pop    edi
10097d17:	5e                   	pop    esi
10097d18:	5b                   	pop    ebx
10097d19:	8b e5                	mov    esp,ebp
10097d1b:	5d                   	pop    ebp
10097d1c:	c2 04 00             	ret    0x4
10097d1f:	56                   	push   esi
10097d20:	8b cb                	mov    ecx,ebx
10097d22:	e8 79 5e f7 ff       	call   0x1000dba0
10097d27:	5f                   	pop    edi
10097d28:	5e                   	pop    esi
10097d29:	5b                   	pop    ebx
10097d2a:	8b e5                	mov    esp,ebp
10097d2c:	5d                   	pop    ebp
10097d2d:	c2 04 00             	ret    0x4
