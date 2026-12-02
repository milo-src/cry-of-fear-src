
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002ec50 <.text+0x2dc50>:
1002ec50:	55                   	push   ebp
1002ec51:	8b ec                	mov    ebp,esp
1002ec53:	56                   	push   esi
1002ec54:	57                   	push   edi
1002ec55:	8b f9                	mov    edi,ecx
1002ec57:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002ec5a:	8b b0 9c 01 00 00    	mov    esi,DWORD PTR [eax+0x19c]
1002ec60:	85 f6                	test   esi,esi
1002ec62:	0f 84 b4 00 00 00    	je     0x1002ed1c
1002ec68:	8b 76 7c             	mov    esi,DWORD PTR [esi+0x7c]
1002ec6b:	85 f6                	test   esi,esi
1002ec6d:	0f 84 a9 00 00 00    	je     0x1002ed1c
1002ec73:	83 be a0 03 00 00 01 	cmp    DWORD PTR [esi+0x3a0],0x1
1002ec7a:	75 66                	jne    0x1002ece2
1002ec7c:	8b 86 70 03 00 00    	mov    eax,DWORD PTR [esi+0x370]
1002ec82:	48                   	dec    eax
1002ec83:	83 f8 03             	cmp    eax,0x3
1002ec86:	77 5a                	ja     0x1002ece2
1002ec88:	ff 24 85 24 ed 02 10 	jmp    DWORD PTR [eax*4+0x1002ed24]
1002ec8f:	68 cc ce 1a 10       	push   0x101acecc
1002ec94:	eb 13                	jmp    0x1002eca9
1002ec96:	68 0c cf 1a 10       	push   0x101acf0c
1002ec9b:	eb 0c                	jmp    0x1002eca9
1002ec9d:	68 5c cf 1a 10       	push   0x101acf5c
1002eca2:	eb 05                	jmp    0x1002eca9
1002eca4:	68 ac cf 1a 10       	push   0x101acfac
1002eca9:	8b ce                	mov    ecx,esi
1002ecab:	e8 10 fc ff ff       	call   0x1002e8c0
1002ecb0:	83 ec 08             	sub    esp,0x8
1002ecb3:	c7 86 a0 03 00 00 00 	mov    DWORD PTR [esi+0x3a0],0x0
1002ecba:	00 00 00 
1002ecbd:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x40200000
1002ecc4:	40 
1002ecc5:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002eccc:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002ecd2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002ecd7:	83 c4 08             	add    esp,0x8
1002ecda:	d8 00                	fadd   DWORD PTR [eax]
1002ecdc:	d9 9e 7c 03 00 00    	fstp   DWORD PTR [esi+0x37c]
1002ece2:	ff 75 14             	push   DWORD PTR [ebp+0x14]
1002ece5:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
1002ecea:	51                   	push   ecx
1002eceb:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002ecf0:	8b cf                	mov    ecx,edi
1002ecf2:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1002ecf5:	c6 86 a4 03 00 00 01 	mov    BYTE PTR [esi+0x3a4],0x1
1002ecfc:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1002ecff:	e8 4c cf 05 00       	call   0x1008bc50
1002ed04:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1002ed07:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1002ed0a:	5f                   	pop    edi
1002ed0b:	5e                   	pop    esi
1002ed0c:	8b 89 64 01 00 00    	mov    ecx,DWORD PTR [ecx+0x164]
1002ed12:	89 8a 64 01 00 00    	mov    DWORD PTR [edx+0x164],ecx
1002ed18:	5d                   	pop    ebp
1002ed19:	c2 10 00             	ret    0x10
1002ed1c:	5f                   	pop    edi
1002ed1d:	33 c0                	xor    eax,eax
1002ed1f:	5e                   	pop    esi
1002ed20:	5d                   	pop    ebp
1002ed21:	c2 10 00             	ret    0x10
