
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c79e0 <.text+0xc69e0>:
100c79e0:	55                   	push   ebp
100c79e1:	8b ec                	mov    ebp,esp
100c79e3:	81 ec 0c 04 00 00    	sub    esp,0x40c
100c79e9:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
100c79ee:	33 c5                	xor    eax,ebp
100c79f0:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100c79f3:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
100c79f6:	53                   	push   ebx
100c79f7:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
100c79fa:	56                   	push   esi
100c79fb:	57                   	push   edi
100c79fc:	68 cc 84 1a 10       	push   0x101a84cc
100c7a01:	50                   	push   eax
100c7a02:	ff 15 f4 30 22 10    	call   DWORD PTR ds:0x102230f4
100c7a08:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100c7a0b:	89 85 f4 fb ff ff    	mov    DWORD PTR [ebp-0x40c],eax
100c7a11:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100c7a17:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100c7a1d:	8b 35 90 31 22 10    	mov    esi,DWORD PTR ds:0x10223190
100c7a23:	83 c4 0c             	add    esp,0xc
100c7a26:	8b 3d 88 31 22 10    	mov    edi,DWORD PTR ds:0x10223188
100c7a2c:	89 85 f8 fb ff ff    	mov    DWORD PTR [ebp-0x408],eax
100c7a32:	c7 85 fc fe ff ff 70 	mov    DWORD PTR [ebp-0x104],0x696c6f70
100c7a39:	6f 6c 69 
100c7a3c:	c7 85 00 ff ff ff 63 	mov    DWORD PTR [ebp-0x100],0x316563
100c7a43:	65 31 00 
100c7a46:	c7 85 fc fd ff ff 70 	mov    DWORD PTR [ebp-0x204],0x696c6f70
100c7a4d:	6f 6c 69 
100c7a50:	c7 85 00 fe ff ff 63 	mov    DWORD PTR [ebp-0x200],0x326563
100c7a57:	65 32 00 
100c7a5a:	c7 85 fc fc ff ff 70 	mov    DWORD PTR [ebp-0x304],0x696c6f70
100c7a61:	6f 6c 69 
100c7a64:	c7 85 00 fd ff ff 63 	mov    DWORD PTR [ebp-0x300],0x336563
100c7a6b:	65 33 00 
100c7a6e:	c7 85 fc fb ff ff 70 	mov    DWORD PTR [ebp-0x404],0x696c6f70
100c7a75:	6f 6c 69 
100c7a78:	c7 85 00 fc ff ff 63 	mov    DWORD PTR [ebp-0x400],0x346563
100c7a7f:	65 34 00 
100c7a82:	85 f6                	test   esi,esi
100c7a84:	0f 84 9a 00 00 00    	je     0x100c7b24
100c7a8a:	8b 86 e0 00 00 00    	mov    eax,DWORD PTR [esi+0xe0]
100c7a90:	85 c0                	test   eax,eax
100c7a92:	74 1c                	je     0x100c7ab0
100c7a94:	8b 8f 98 00 00 00    	mov    ecx,DWORD PTR [edi+0x98]
100c7a9a:	8d 95 fc fe ff ff    	lea    edx,[ebp-0x104]
100c7aa0:	03 c8                	add    ecx,eax
100c7aa2:	8a 01                	mov    al,BYTE PTR [ecx]
100c7aa4:	8d 49 01             	lea    ecx,[ecx+0x1]
100c7aa7:	88 02                	mov    BYTE PTR [edx],al
100c7aa9:	8d 52 01             	lea    edx,[edx+0x1]
100c7aac:	84 c0                	test   al,al
100c7aae:	75 f2                	jne    0x100c7aa2
100c7ab0:	8b 86 e4 00 00 00    	mov    eax,DWORD PTR [esi+0xe4]
100c7ab6:	85 c0                	test   eax,eax
100c7ab8:	74 1c                	je     0x100c7ad6
100c7aba:	8b 8f 98 00 00 00    	mov    ecx,DWORD PTR [edi+0x98]
100c7ac0:	8d 95 fc fd ff ff    	lea    edx,[ebp-0x204]
100c7ac6:	03 c8                	add    ecx,eax
100c7ac8:	8a 01                	mov    al,BYTE PTR [ecx]
100c7aca:	8d 49 01             	lea    ecx,[ecx+0x1]
100c7acd:	88 02                	mov    BYTE PTR [edx],al
100c7acf:	8d 52 01             	lea    edx,[edx+0x1]
100c7ad2:	84 c0                	test   al,al
100c7ad4:	75 f2                	jne    0x100c7ac8
100c7ad6:	8b 86 e8 00 00 00    	mov    eax,DWORD PTR [esi+0xe8]
100c7adc:	85 c0                	test   eax,eax
100c7ade:	74 1e                	je     0x100c7afe
100c7ae0:	8b 8f 98 00 00 00    	mov    ecx,DWORD PTR [edi+0x98]
100c7ae6:	8d 95 fc fc ff ff    	lea    edx,[ebp-0x304]
100c7aec:	03 c8                	add    ecx,eax
100c7aee:	66 90                	xchg   ax,ax
100c7af0:	8a 01                	mov    al,BYTE PTR [ecx]
100c7af2:	8d 49 01             	lea    ecx,[ecx+0x1]
100c7af5:	88 02                	mov    BYTE PTR [edx],al
100c7af7:	8d 52 01             	lea    edx,[edx+0x1]
100c7afa:	84 c0                	test   al,al
100c7afc:	75 f2                	jne    0x100c7af0
100c7afe:	8b 86 ec 00 00 00    	mov    eax,DWORD PTR [esi+0xec]
100c7b04:	85 c0                	test   eax,eax
100c7b06:	74 1c                	je     0x100c7b24
100c7b08:	8b 8f 98 00 00 00    	mov    ecx,DWORD PTR [edi+0x98]
100c7b0e:	8d 95 fc fb ff ff    	lea    edx,[ebp-0x404]
100c7b14:	03 c8                	add    ecx,eax
100c7b16:	8a 01                	mov    al,BYTE PTR [ecx]
100c7b18:	8d 49 01             	lea    ecx,[ecx+0x1]
100c7b1b:	88 02                	mov    BYTE PTR [edx],al
100c7b1d:	8d 52 01             	lea    edx,[edx+0x1]
100c7b20:	84 c0                	test   al,al
100c7b22:	75 f2                	jne    0x100c7b16
100c7b24:	be 01 00 00 00       	mov    esi,0x1
100c7b29:	39 b7 90 00 00 00    	cmp    DWORD PTR [edi+0x90],esi
100c7b2f:	0f 8c e4 01 00 00    	jl     0x100c7d19
100c7b35:	8b bd f4 fb ff ff    	mov    edi,DWORD PTR [ebp-0x40c]
100c7b3b:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
100c7b40:	56                   	push   esi
100c7b41:	e8 3a 1b 05 00       	call   0x10119680
100c7b46:	83 c4 04             	add    esp,0x4
100c7b49:	85 c0                	test   eax,eax
100c7b4b:	0f 84 58 01 00 00    	je     0x100c7ca9
100c7b51:	3b c3                	cmp    eax,ebx
100c7b53:	0f 85 50 01 00 00    	jne    0x100c7ca9
100c7b59:	8d 46 ff             	lea    eax,[esi-0x1]
100c7b5c:	83 f8 03             	cmp    eax,0x3
100c7b5f:	0f 87 0e 01 00 00    	ja     0x100c7c73
100c7b65:	8d 46 ff             	lea    eax,[esi-0x1]
100c7b68:	ff 24 85 2c 7d 0c 10 	jmp    DWORD PTR [eax*4+0x100c7d2c]
100c7b6f:	8d 8d fc fe ff ff    	lea    ecx,[ebp-0x104]
100c7b75:	8b c7                	mov    eax,edi
100c7b77:	8a 10                	mov    dl,BYTE PTR [eax]
100c7b79:	3a 11                	cmp    dl,BYTE PTR [ecx]
100c7b7b:	75 1a                	jne    0x100c7b97
100c7b7d:	84 d2                	test   dl,dl
100c7b7f:	74 12                	je     0x100c7b93
100c7b81:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100c7b84:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100c7b87:	75 0e                	jne    0x100c7b97
100c7b89:	83 c0 02             	add    eax,0x2
100c7b8c:	83 c1 02             	add    ecx,0x2
100c7b8f:	84 d2                	test   dl,dl
100c7b91:	75 e4                	jne    0x100c7b77
100c7b93:	33 c0                	xor    eax,eax
100c7b95:	eb 05                	jmp    0x100c7b9c
100c7b97:	1b c0                	sbb    eax,eax
100c7b99:	83 c8 01             	or     eax,0x1
100c7b9c:	85 c0                	test   eax,eax
100c7b9e:	0f 84 05 01 00 00    	je     0x100c7ca9
100c7ba4:	8d 8d fc fe ff ff    	lea    ecx,[ebp-0x104]
100c7baa:	51                   	push   ecx
100c7bab:	e9 23 01 00 00       	jmp    0x100c7cd3
100c7bb0:	8d 8d fc fd ff ff    	lea    ecx,[ebp-0x204]
100c7bb6:	8b c7                	mov    eax,edi
100c7bb8:	8a 10                	mov    dl,BYTE PTR [eax]
100c7bba:	3a 11                	cmp    dl,BYTE PTR [ecx]
100c7bbc:	75 1a                	jne    0x100c7bd8
100c7bbe:	84 d2                	test   dl,dl
100c7bc0:	74 12                	je     0x100c7bd4
100c7bc2:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100c7bc5:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100c7bc8:	75 0e                	jne    0x100c7bd8
100c7bca:	83 c0 02             	add    eax,0x2
100c7bcd:	83 c1 02             	add    ecx,0x2
100c7bd0:	84 d2                	test   dl,dl
100c7bd2:	75 e4                	jne    0x100c7bb8
100c7bd4:	33 c0                	xor    eax,eax
100c7bd6:	eb 05                	jmp    0x100c7bdd
100c7bd8:	1b c0                	sbb    eax,eax
100c7bda:	83 c8 01             	or     eax,0x1
100c7bdd:	85 c0                	test   eax,eax
100c7bdf:	0f 84 c4 00 00 00    	je     0x100c7ca9
100c7be5:	8d 8d fc fd ff ff    	lea    ecx,[ebp-0x204]
100c7beb:	51                   	push   ecx
100c7bec:	e9 e2 00 00 00       	jmp    0x100c7cd3
100c7bf1:	8d 8d fc fc ff ff    	lea    ecx,[ebp-0x304]
100c7bf7:	8b c7                	mov    eax,edi
100c7bf9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
100c7c00:	8a 10                	mov    dl,BYTE PTR [eax]
100c7c02:	3a 11                	cmp    dl,BYTE PTR [ecx]
100c7c04:	75 1a                	jne    0x100c7c20
100c7c06:	84 d2                	test   dl,dl
100c7c08:	74 12                	je     0x100c7c1c
100c7c0a:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100c7c0d:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100c7c10:	75 0e                	jne    0x100c7c20
100c7c12:	83 c0 02             	add    eax,0x2
100c7c15:	83 c1 02             	add    ecx,0x2
100c7c18:	84 d2                	test   dl,dl
100c7c1a:	75 e4                	jne    0x100c7c00
100c7c1c:	33 c0                	xor    eax,eax
100c7c1e:	eb 05                	jmp    0x100c7c25
100c7c20:	1b c0                	sbb    eax,eax
100c7c22:	83 c8 01             	or     eax,0x1
100c7c25:	85 c0                	test   eax,eax
100c7c27:	0f 84 7c 00 00 00    	je     0x100c7ca9
100c7c2d:	8d 8d fc fc ff ff    	lea    ecx,[ebp-0x304]
100c7c33:	51                   	push   ecx
100c7c34:	e9 9a 00 00 00       	jmp    0x100c7cd3
100c7c39:	8d 8d fc fb ff ff    	lea    ecx,[ebp-0x404]
100c7c3f:	8b c7                	mov    eax,edi
100c7c41:	8a 10                	mov    dl,BYTE PTR [eax]
100c7c43:	3a 11                	cmp    dl,BYTE PTR [ecx]
100c7c45:	75 1a                	jne    0x100c7c61
100c7c47:	84 d2                	test   dl,dl
100c7c49:	74 12                	je     0x100c7c5d
100c7c4b:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100c7c4e:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100c7c51:	75 0e                	jne    0x100c7c61
100c7c53:	83 c0 02             	add    eax,0x2
100c7c56:	83 c1 02             	add    ecx,0x2
100c7c59:	84 d2                	test   dl,dl
100c7c5b:	75 e4                	jne    0x100c7c41
100c7c5d:	33 c0                	xor    eax,eax
100c7c5f:	eb 05                	jmp    0x100c7c66
100c7c61:	1b c0                	sbb    eax,eax
100c7c63:	83 c8 01             	or     eax,0x1
100c7c66:	85 c0                	test   eax,eax
100c7c68:	74 3f                	je     0x100c7ca9
100c7c6a:	8d 8d fc fb ff ff    	lea    ecx,[ebp-0x404]
100c7c70:	51                   	push   ecx
100c7c71:	eb 60                	jmp    0x100c7cd3
100c7c73:	b9 10 66 1d 10       	mov    ecx,0x101d6610
100c7c78:	8b c7                	mov    eax,edi
100c7c7a:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
100c7c80:	8a 10                	mov    dl,BYTE PTR [eax]
100c7c82:	3a 11                	cmp    dl,BYTE PTR [ecx]
100c7c84:	75 1a                	jne    0x100c7ca0
100c7c86:	84 d2                	test   dl,dl
100c7c88:	74 12                	je     0x100c7c9c
100c7c8a:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100c7c8d:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100c7c90:	75 0e                	jne    0x100c7ca0
100c7c92:	83 c0 02             	add    eax,0x2
100c7c95:	83 c1 02             	add    ecx,0x2
100c7c98:	84 d2                	test   dl,dl
100c7c9a:	75 e4                	jne    0x100c7c80
100c7c9c:	33 c0                	xor    eax,eax
100c7c9e:	eb 05                	jmp    0x100c7ca5
100c7ca0:	1b c0                	sbb    eax,eax
100c7ca2:	83 c8 01             	or     eax,0x1
100c7ca5:	85 c0                	test   eax,eax
100c7ca7:	75 25                	jne    0x100c7cce
100c7ca9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100c7cae:	46                   	inc    esi
100c7caf:	3b b0 90 00 00 00    	cmp    esi,DWORD PTR [eax+0x90]
100c7cb5:	0f 8e 85 fe ff ff    	jle    0x100c7b40
100c7cbb:	5f                   	pop    edi
100c7cbc:	5e                   	pop    esi
100c7cbd:	5b                   	pop    ebx
100c7cbe:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100c7cc1:	33 cd                	xor    ecx,ebp
100c7cc3:	e8 eb 5e 07 00       	call   0x1013dbb3
100c7cc8:	8b e5                	mov    esp,ebp
100c7cca:	5d                   	pop    ebp
100c7ccb:	c2 08 00             	ret    0x8
100c7cce:	68 10 66 1d 10       	push   0x101d6610
100c7cd3:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100c7cd6:	68 cc 84 1a 10       	push   0x101a84cc
100c7cdb:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100c7ce1:	ff 15 f0 30 22 10    	call   DWORD PTR ds:0x102230f0
100c7ce7:	83 c4 04             	add    esp,0x4
100c7cea:	50                   	push   eax
100c7ceb:	ff b5 f8 fb ff ff    	push   DWORD PTR [ebp-0x408]
100c7cf1:	ff 15 fc 30 22 10    	call   DWORD PTR ds:0x102230fc
100c7cf7:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100c7cfa:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100c7d00:	6a 00                	push   0x0
100c7d02:	ff 35 bc 66 22 10    	push   DWORD PTR ds:0x102266bc
100c7d08:	6a 01                	push   0x1
100c7d0a:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100c7d10:	83 c4 20             	add    esp,0x20
100c7d13:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100c7d19:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100c7d1c:	5f                   	pop    edi
100c7d1d:	5e                   	pop    esi
100c7d1e:	33 cd                	xor    ecx,ebp
100c7d20:	5b                   	pop    ebx
100c7d21:	e8 8d 5e 07 00       	call   0x1013dbb3
100c7d26:	8b e5                	mov    esp,ebp
100c7d28:	5d                   	pop    ebp
100c7d29:	c2 08 00             	ret    0x8
