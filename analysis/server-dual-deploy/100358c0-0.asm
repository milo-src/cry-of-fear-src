
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100358c0 <.text+0x348c0>:
100358c0:	53                   	push   ebx
100358c1:	56                   	push   esi
100358c2:	8b f1                	mov    esi,ecx
100358c4:	57                   	push   edi
100358c5:	8b 86 04 02 00 00    	mov    eax,DWORD PTR [esi+0x204]
100358cb:	48                   	dec    eax
100358cc:	83 f8 14             	cmp    eax,0x14
100358cf:	0f 87 f0 01 00 00    	ja     0x10035ac5
100358d5:	ff 24 85 c4 5c 03 10 	jmp    DWORD PTR [eax*4+0x10035cc4]
100358dc:	bb 14 25 00 00       	mov    ebx,0x2514
100358e1:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100358e7:	8b 3c 03             	mov    edi,DWORD PTR [ebx+eax*1]
100358ea:	85 ff                	test   edi,edi
100358ec:	74 3a                	je     0x10035928
100358ee:	66 90                	xchg   ax,ax
100358f0:	8b 07                	mov    eax,DWORD PTR [edi]
100358f2:	8b cf                	mov    ecx,edi
100358f4:	ff 90 74 01 00 00    	call   DWORD PTR [eax+0x174]
100358fa:	85 c0                	test   eax,eax
100358fc:	74 20                	je     0x1003591e
100358fe:	8b 88 68 01 00 00    	mov    ecx,DWORD PTR [eax+0x168]
10035904:	3b 8e 04 02 00 00    	cmp    ecx,DWORD PTR [esi+0x204]
1003590a:	75 12                	jne    0x1003591e
1003590c:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10035912:	8b 80 e4 01 00 00    	mov    eax,DWORD PTR [eax+0x1e4]
10035918:	89 81 dc 05 00 00    	mov    DWORD PTR [ecx+0x5dc],eax
1003591e:	8b bf 64 01 00 00    	mov    edi,DWORD PTR [edi+0x164]
10035924:	85 ff                	test   edi,edi
10035926:	75 c8                	jne    0x100358f0
10035928:	83 c3 04             	add    ebx,0x4
1003592b:	81 fb 2c 25 00 00    	cmp    ebx,0x252c
10035931:	7c ae                	jl     0x100358e1
10035933:	e9 8d 01 00 00       	jmp    0x10035ac5
10035938:	bb 14 25 00 00       	mov    ebx,0x2514
1003593d:	0f 1f 00             	nop    DWORD PTR [eax]
10035940:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10035946:	8b 3c 03             	mov    edi,DWORD PTR [ebx+eax*1]
10035949:	85 ff                	test   edi,edi
1003594b:	74 3b                	je     0x10035988
1003594d:	0f 1f 00             	nop    DWORD PTR [eax]
10035950:	8b 07                	mov    eax,DWORD PTR [edi]
10035952:	8b cf                	mov    ecx,edi
10035954:	ff 90 74 01 00 00    	call   DWORD PTR [eax+0x174]
1003595a:	85 c0                	test   eax,eax
1003595c:	74 20                	je     0x1003597e
1003595e:	8b 88 68 01 00 00    	mov    ecx,DWORD PTR [eax+0x168]
10035964:	3b 8e 04 02 00 00    	cmp    ecx,DWORD PTR [esi+0x204]
1003596a:	75 12                	jne    0x1003597e
1003596c:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10035972:	8b 80 e4 01 00 00    	mov    eax,DWORD PTR [eax+0x1e4]
10035978:	89 81 dc 05 00 00    	mov    DWORD PTR [ecx+0x5dc],eax
1003597e:	8b bf 64 01 00 00    	mov    edi,DWORD PTR [edi+0x164]
10035984:	85 ff                	test   edi,edi
10035986:	75 c8                	jne    0x10035950
10035988:	83 c3 04             	add    ebx,0x4
1003598b:	81 fb 2c 25 00 00    	cmp    ebx,0x252c
10035991:	7c ad                	jl     0x10035940
10035993:	e9 2d 01 00 00       	jmp    0x10035ac5
10035998:	bb 14 25 00 00       	mov    ebx,0x2514
1003599d:	0f 1f 00             	nop    DWORD PTR [eax]
100359a0:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100359a6:	8b 3c 03             	mov    edi,DWORD PTR [ebx+eax*1]
100359a9:	85 ff                	test   edi,edi
100359ab:	74 3b                	je     0x100359e8
100359ad:	0f 1f 00             	nop    DWORD PTR [eax]
100359b0:	8b 07                	mov    eax,DWORD PTR [edi]
100359b2:	8b cf                	mov    ecx,edi
100359b4:	ff 90 74 01 00 00    	call   DWORD PTR [eax+0x174]
100359ba:	85 c0                	test   eax,eax
100359bc:	74 20                	je     0x100359de
100359be:	8b 88 68 01 00 00    	mov    ecx,DWORD PTR [eax+0x168]
100359c4:	3b 8e 04 02 00 00    	cmp    ecx,DWORD PTR [esi+0x204]
100359ca:	75 12                	jne    0x100359de
100359cc:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100359d2:	8b 80 e4 01 00 00    	mov    eax,DWORD PTR [eax+0x1e4]
100359d8:	89 81 dc 05 00 00    	mov    DWORD PTR [ecx+0x5dc],eax
100359de:	8b bf 64 01 00 00    	mov    edi,DWORD PTR [edi+0x164]
100359e4:	85 ff                	test   edi,edi
100359e6:	75 c8                	jne    0x100359b0
100359e8:	83 c3 04             	add    ebx,0x4
100359eb:	81 fb 2c 25 00 00    	cmp    ebx,0x252c
100359f1:	7c ad                	jl     0x100359a0
100359f3:	e9 cd 00 00 00       	jmp    0x10035ac5
100359f8:	bb 14 25 00 00       	mov    ebx,0x2514
100359fd:	0f 1f 00             	nop    DWORD PTR [eax]
10035a00:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10035a06:	8b 3c 03             	mov    edi,DWORD PTR [ebx+eax*1]
10035a09:	85 ff                	test   edi,edi
10035a0b:	74 3b                	je     0x10035a48
10035a0d:	0f 1f 00             	nop    DWORD PTR [eax]
10035a10:	8b 07                	mov    eax,DWORD PTR [edi]
10035a12:	8b cf                	mov    ecx,edi
10035a14:	ff 90 74 01 00 00    	call   DWORD PTR [eax+0x174]
10035a1a:	85 c0                	test   eax,eax
10035a1c:	74 20                	je     0x10035a3e
10035a1e:	8b 88 68 01 00 00    	mov    ecx,DWORD PTR [eax+0x168]
10035a24:	3b 8e 04 02 00 00    	cmp    ecx,DWORD PTR [esi+0x204]
10035a2a:	75 12                	jne    0x10035a3e
10035a2c:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10035a32:	8b 80 e4 01 00 00    	mov    eax,DWORD PTR [eax+0x1e4]
10035a38:	89 81 dc 05 00 00    	mov    DWORD PTR [ecx+0x5dc],eax
10035a3e:	8b bf 64 01 00 00    	mov    edi,DWORD PTR [edi+0x164]
10035a44:	85 ff                	test   edi,edi
10035a46:	75 c8                	jne    0x10035a10
10035a48:	83 c3 04             	add    ebx,0x4
10035a4b:	81 fb 2c 25 00 00    	cmp    ebx,0x252c
10035a51:	7c ad                	jl     0x10035a00
10035a53:	eb 70                	jmp    0x10035ac5
10035a55:	bb 14 25 00 00       	mov    ebx,0x2514
10035a5a:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
10035a60:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10035a66:	8b 3c 03             	mov    edi,DWORD PTR [ebx+eax*1]
10035a69:	85 ff                	test   edi,edi
10035a6b:	74 3b                	je     0x10035aa8
10035a6d:	0f 1f 00             	nop    DWORD PTR [eax]
10035a70:	8b 07                	mov    eax,DWORD PTR [edi]
10035a72:	8b cf                	mov    ecx,edi
10035a74:	ff 90 74 01 00 00    	call   DWORD PTR [eax+0x174]
10035a7a:	85 c0                	test   eax,eax
10035a7c:	74 20                	je     0x10035a9e
10035a7e:	8b 88 68 01 00 00    	mov    ecx,DWORD PTR [eax+0x168]
10035a84:	3b 8e 04 02 00 00    	cmp    ecx,DWORD PTR [esi+0x204]
10035a8a:	75 12                	jne    0x10035a9e
10035a8c:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10035a92:	8b 80 e4 01 00 00    	mov    eax,DWORD PTR [eax+0x1e4]
10035a98:	89 81 dc 05 00 00    	mov    DWORD PTR [ecx+0x5dc],eax
10035a9e:	8b bf 64 01 00 00    	mov    edi,DWORD PTR [edi+0x164]
10035aa4:	85 ff                	test   edi,edi
10035aa6:	75 c8                	jne    0x10035a70
10035aa8:	83 c3 04             	add    ebx,0x4
10035aab:	81 fb 2c 25 00 00    	cmp    ebx,0x252c
10035ab1:	7c ad                	jl     0x10035a60
10035ab3:	eb 10                	jmp    0x10035ac5
10035ab5:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10035abb:	c7 80 dc 05 00 00 ff 	mov    DWORD PTR [eax+0x5dc],0xffffffff
10035ac2:	ff ff ff 
10035ac5:	8b 86 00 02 00 00    	mov    eax,DWORD PTR [esi+0x200]
10035acb:	48                   	dec    eax
10035acc:	83 f8 14             	cmp    eax,0x14
10035acf:	0f 87 a0 01 00 00    	ja     0x10035c75
10035ad5:	0f b6 80 30 5d 03 10 	movzx  eax,BYTE PTR [eax+0x10035d30]
10035adc:	ff 24 85 18 5d 03 10 	jmp    DWORD PTR [eax*4+0x10035d18]
10035ae3:	bb 14 25 00 00       	mov    ebx,0x2514
10035ae8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
10035aef:	00 
10035af0:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10035af6:	8b 3c 03             	mov    edi,DWORD PTR [ebx+eax*1]
10035af9:	85 ff                	test   edi,edi
10035afb:	74 3b                	je     0x10035b38
10035afd:	0f 1f 00             	nop    DWORD PTR [eax]
10035b00:	8b 07                	mov    eax,DWORD PTR [edi]
10035b02:	8b cf                	mov    ecx,edi
10035b04:	ff 90 74 01 00 00    	call   DWORD PTR [eax+0x174]
10035b0a:	85 c0                	test   eax,eax
10035b0c:	74 20                	je     0x10035b2e
10035b0e:	8b 88 68 01 00 00    	mov    ecx,DWORD PTR [eax+0x168]
10035b14:	3b 8e 00 02 00 00    	cmp    ecx,DWORD PTR [esi+0x200]
10035b1a:	75 12                	jne    0x10035b2e
10035b1c:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10035b22:	8b 80 e4 01 00 00    	mov    eax,DWORD PTR [eax+0x1e4]
10035b28:	89 81 e0 05 00 00    	mov    DWORD PTR [ecx+0x5e0],eax
10035b2e:	8b bf 64 01 00 00    	mov    edi,DWORD PTR [edi+0x164]
10035b34:	85 ff                	test   edi,edi
10035b36:	75 c8                	jne    0x10035b00
10035b38:	83 c3 04             	add    ebx,0x4
10035b3b:	81 fb 2c 25 00 00    	cmp    ebx,0x252c
10035b41:	7c ad                	jl     0x10035af0
10035b43:	e9 2d 01 00 00       	jmp    0x10035c75
10035b48:	bb 14 25 00 00       	mov    ebx,0x2514
10035b4d:	0f 1f 00             	nop    DWORD PTR [eax]
10035b50:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10035b56:	8b 3c 03             	mov    edi,DWORD PTR [ebx+eax*1]
10035b59:	85 ff                	test   edi,edi
10035b5b:	74 3b                	je     0x10035b98
10035b5d:	0f 1f 00             	nop    DWORD PTR [eax]
10035b60:	8b 07                	mov    eax,DWORD PTR [edi]
10035b62:	8b cf                	mov    ecx,edi
10035b64:	ff 90 74 01 00 00    	call   DWORD PTR [eax+0x174]
10035b6a:	85 c0                	test   eax,eax
10035b6c:	74 20                	je     0x10035b8e
10035b6e:	8b 88 68 01 00 00    	mov    ecx,DWORD PTR [eax+0x168]
10035b74:	3b 8e 00 02 00 00    	cmp    ecx,DWORD PTR [esi+0x200]
10035b7a:	75 12                	jne    0x10035b8e
10035b7c:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10035b82:	8b 80 e4 01 00 00    	mov    eax,DWORD PTR [eax+0x1e4]
10035b88:	89 81 e0 05 00 00    	mov    DWORD PTR [ecx+0x5e0],eax
10035b8e:	8b bf 64 01 00 00    	mov    edi,DWORD PTR [edi+0x164]
10035b94:	85 ff                	test   edi,edi
10035b96:	75 c8                	jne    0x10035b60
10035b98:	83 c3 04             	add    ebx,0x4
10035b9b:	81 fb 2c 25 00 00    	cmp    ebx,0x252c
10035ba1:	7c ad                	jl     0x10035b50
10035ba3:	e9 cd 00 00 00       	jmp    0x10035c75
10035ba8:	bb 14 25 00 00       	mov    ebx,0x2514
10035bad:	0f 1f 00             	nop    DWORD PTR [eax]
10035bb0:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10035bb6:	8b 3c 03             	mov    edi,DWORD PTR [ebx+eax*1]
10035bb9:	85 ff                	test   edi,edi
10035bbb:	74 3b                	je     0x10035bf8
10035bbd:	0f 1f 00             	nop    DWORD PTR [eax]
10035bc0:	8b 07                	mov    eax,DWORD PTR [edi]
10035bc2:	8b cf                	mov    ecx,edi
10035bc4:	ff 90 74 01 00 00    	call   DWORD PTR [eax+0x174]
10035bca:	85 c0                	test   eax,eax
10035bcc:	74 20                	je     0x10035bee
10035bce:	8b 88 68 01 00 00    	mov    ecx,DWORD PTR [eax+0x168]
10035bd4:	3b 8e 00 02 00 00    	cmp    ecx,DWORD PTR [esi+0x200]
10035bda:	75 12                	jne    0x10035bee
10035bdc:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10035be2:	8b 80 e4 01 00 00    	mov    eax,DWORD PTR [eax+0x1e4]
10035be8:	89 81 e0 05 00 00    	mov    DWORD PTR [ecx+0x5e0],eax
10035bee:	8b bf 64 01 00 00    	mov    edi,DWORD PTR [edi+0x164]
10035bf4:	85 ff                	test   edi,edi
10035bf6:	75 c8                	jne    0x10035bc0
10035bf8:	83 c3 04             	add    ebx,0x4
10035bfb:	81 fb 2c 25 00 00    	cmp    ebx,0x252c
10035c01:	7c ad                	jl     0x10035bb0
10035c03:	eb 70                	jmp    0x10035c75
10035c05:	bb 14 25 00 00       	mov    ebx,0x2514
10035c0a:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
10035c10:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10035c16:	8b 3c 03             	mov    edi,DWORD PTR [ebx+eax*1]
10035c19:	85 ff                	test   edi,edi
10035c1b:	74 3b                	je     0x10035c58
10035c1d:	0f 1f 00             	nop    DWORD PTR [eax]
10035c20:	8b 07                	mov    eax,DWORD PTR [edi]
10035c22:	8b cf                	mov    ecx,edi
10035c24:	ff 90 74 01 00 00    	call   DWORD PTR [eax+0x174]
10035c2a:	85 c0                	test   eax,eax
10035c2c:	74 20                	je     0x10035c4e
10035c2e:	8b 88 68 01 00 00    	mov    ecx,DWORD PTR [eax+0x168]
10035c34:	3b 8e 00 02 00 00    	cmp    ecx,DWORD PTR [esi+0x200]
10035c3a:	75 12                	jne    0x10035c4e
10035c3c:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10035c42:	8b 80 e4 01 00 00    	mov    eax,DWORD PTR [eax+0x1e4]
10035c48:	89 81 e0 05 00 00    	mov    DWORD PTR [ecx+0x5e0],eax
10035c4e:	8b bf 64 01 00 00    	mov    edi,DWORD PTR [edi+0x164]
10035c54:	85 ff                	test   edi,edi
10035c56:	75 c8                	jne    0x10035c20
10035c58:	83 c3 04             	add    ebx,0x4
10035c5b:	81 fb 2c 25 00 00    	cmp    ebx,0x252c
10035c61:	7c ad                	jl     0x10035c10
10035c63:	eb 10                	jmp    0x10035c75
10035c65:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10035c6b:	c7 80 e0 05 00 00 ff 	mov    DWORD PTR [eax+0x5e0],0xffffffff
10035c72:	ff ff ff 
10035c75:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10035c7b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10035c7e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10035c84:	6a 00                	push   0x0
10035c86:	ff 35 24 66 22 10    	push   DWORD PTR ds:0x10226624
10035c8c:	6a 01                	push   0x1
10035c8e:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10035c94:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10035c9a:	ff b0 dc 05 00 00    	push   DWORD PTR [eax+0x5dc]
10035ca0:	ff 15 14 30 22 10    	call   DWORD PTR ds:0x10223014
10035ca6:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10035cac:	ff b0 e0 05 00 00    	push   DWORD PTR [eax+0x5e0]
10035cb2:	ff 15 14 30 22 10    	call   DWORD PTR ds:0x10223014
10035cb8:	83 c4 18             	add    esp,0x18
10035cbb:	5f                   	pop    edi
10035cbc:	5e                   	pop    esi
10035cbd:	5b                   	pop    ebx
10035cbe:	ff 25 04 30 22 10    	jmp    DWORD PTR ds:0x10223004
