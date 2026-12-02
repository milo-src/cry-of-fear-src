
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002ee70 <.text+0x2de70>:
1002ee70:	55                   	push   ebp
1002ee71:	8b ec                	mov    ebp,esp
1002ee73:	53                   	push   ebx
1002ee74:	56                   	push   esi
1002ee75:	57                   	push   edi
1002ee76:	8b f9                	mov    edi,ecx
1002ee78:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002ee7b:	f3 0f 10 80 b8 01 00 	movss  xmm0,DWORD PTR [eax+0x1b8]
1002ee82:	00 
1002ee83:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002ee88:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
1002ee8b:	0f 87 5e 01 00 00    	ja     0x1002efef
1002ee91:	68 f8 21 1a 10       	push   0x101a21f8
1002ee96:	6a 00                	push   0x0
1002ee98:	e8 c3 95 0e 00       	call   0x10118460
1002ee9d:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
1002eea3:	83 c4 08             	add    esp,0x8
1002eea6:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
1002eea9:	8b f0                	mov    esi,eax
1002eeab:	ba f8 21 1a 10       	mov    edx,0x101a21f8
1002eeb0:	8b 89 98 00 00 00    	mov    ecx,DWORD PTR [ecx+0x98]
1002eeb6:	03 0b                	add    ecx,DWORD PTR [ebx]
1002eeb8:	8a 01                	mov    al,BYTE PTR [ecx]
1002eeba:	3a 02                	cmp    al,BYTE PTR [edx]
1002eebc:	75 1a                	jne    0x1002eed8
1002eebe:	84 c0                	test   al,al
1002eec0:	74 12                	je     0x1002eed4
1002eec2:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
1002eec5:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
1002eec8:	75 0e                	jne    0x1002eed8
1002eeca:	83 c1 02             	add    ecx,0x2
1002eecd:	83 c2 02             	add    edx,0x2
1002eed0:	84 c0                	test   al,al
1002eed2:	75 e4                	jne    0x1002eeb8
1002eed4:	33 c0                	xor    eax,eax
1002eed6:	eb 05                	jmp    0x1002eedd
1002eed8:	1b c0                	sbb    eax,eax
1002eeda:	83 c8 01             	or     eax,0x1
1002eedd:	85 c0                	test   eax,eax
1002eedf:	0f 84 0a 01 00 00    	je     0x1002efef
1002eee5:	85 f6                	test   esi,esi
1002eee7:	0f 84 02 01 00 00    	je     0x1002efef
1002eeed:	ff 76 04             	push   DWORD PTR [esi+0x4]
1002eef0:	e8 5b da ff ff       	call   0x1002c950
1002eef5:	8b f0                	mov    esi,eax
1002eef7:	83 c4 04             	add    esp,0x4
1002eefa:	85 f6                	test   esi,esi
1002eefc:	0f 84 ed 00 00 00    	je     0x1002efef
1002ef02:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1002ef05:	8b 89 48 02 00 00    	mov    ecx,DWORD PTR [ecx+0x248]
1002ef0b:	49                   	dec    ecx
1002ef0c:	83 f9 03             	cmp    ecx,0x3
1002ef0f:	0f 87 da 00 00 00    	ja     0x1002efef
1002ef15:	ff 24 8d f8 ef 02 10 	jmp    DWORD PTR [ecx*4+0x1002eff8]
1002ef1c:	8b ce                	mov    ecx,esi
1002ef1e:	e8 6d e7 ff ff       	call   0x1002d690
1002ef23:	83 f8 01             	cmp    eax,0x1
1002ef26:	74 54                	je     0x1002ef7c
1002ef28:	8b ce                	mov    ecx,esi
1002ef2a:	e8 61 e7 ff ff       	call   0x1002d690
1002ef2f:	83 f8 05             	cmp    eax,0x5
1002ef32:	eb 46                	jmp    0x1002ef7a
1002ef34:	8b ce                	mov    ecx,esi
1002ef36:	e8 55 e7 ff ff       	call   0x1002d690
1002ef3b:	83 f8 02             	cmp    eax,0x2
1002ef3e:	74 3c                	je     0x1002ef7c
1002ef40:	8b ce                	mov    ecx,esi
1002ef42:	e8 49 e7 ff ff       	call   0x1002d690
1002ef47:	83 f8 06             	cmp    eax,0x6
1002ef4a:	eb 2e                	jmp    0x1002ef7a
1002ef4c:	8b ce                	mov    ecx,esi
1002ef4e:	e8 3d e7 ff ff       	call   0x1002d690
1002ef53:	83 f8 03             	cmp    eax,0x3
1002ef56:	74 24                	je     0x1002ef7c
1002ef58:	8b ce                	mov    ecx,esi
1002ef5a:	e8 31 e7 ff ff       	call   0x1002d690
1002ef5f:	83 f8 07             	cmp    eax,0x7
1002ef62:	eb 16                	jmp    0x1002ef7a
1002ef64:	8b ce                	mov    ecx,esi
1002ef66:	e8 25 e7 ff ff       	call   0x1002d690
1002ef6b:	83 f8 04             	cmp    eax,0x4
1002ef6e:	74 0c                	je     0x1002ef7c
1002ef70:	8b ce                	mov    ecx,esi
1002ef72:	e8 19 e7 ff ff       	call   0x1002d690
1002ef77:	83 f8 08             	cmp    eax,0x8
1002ef7a:	75 73                	jne    0x1002efef
1002ef7c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002ef81:	ff 75 20             	push   DWORD PTR [ebp+0x20]
1002ef84:	51                   	push   ecx
1002ef85:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1002ef89:	8b ce                	mov    ecx,esi
1002ef8b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002ef8e:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1002ef95:	10 
1002ef96:	f3 0f 11 80 b8 01 00 	movss  DWORD PTR [eax+0x1b8],xmm0
1002ef9d:	00 
1002ef9e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002efa1:	f3 0f 10 45 0c       	movss  xmm0,DWORD PTR [ebp+0xc]
1002efa6:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002efab:	53                   	push   ebx
1002efac:	c7 80 4c 02 00 00 01 	mov    DWORD PTR [eax+0x24c],0x1
1002efb3:	00 00 00 
1002efb6:	8b 06                	mov    eax,DWORD PTR [esi]
1002efb8:	53                   	push   ebx
1002efb9:	ff 50 64             	call   DWORD PTR [eax+0x64]
1002efbc:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1002efbf:	83 ec 0c             	sub    esp,0xc
1002efc2:	8b cc                	mov    ecx,esp
1002efc4:	8b 42 20             	mov    eax,DWORD PTR [edx+0x20]
1002efc7:	89 01                	mov    DWORD PTR [ecx],eax
1002efc9:	8b 42 24             	mov    eax,DWORD PTR [edx+0x24]
1002efcc:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
1002efcf:	8b 42 28             	mov    eax,DWORD PTR [edx+0x28]
1002efd2:	6a 32                	push   0x32
1002efd4:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1002efd7:	8d 45 10             	lea    eax,[ebp+0x10]
1002efda:	68 f7 00 00 00       	push   0xf7
1002efdf:	50                   	push   eax
1002efe0:	8b 45 1c             	mov    eax,DWORD PTR [ebp+0x1c]
1002efe3:	83 c0 14             	add    eax,0x14
1002efe6:	50                   	push   eax
1002efe7:	e8 84 87 0e 00       	call   0x10117770
1002efec:	83 c4 1c             	add    esp,0x1c
1002efef:	5f                   	pop    edi
1002eff0:	5e                   	pop    esi
1002eff1:	5b                   	pop    ebx
1002eff2:	5d                   	pop    ebp
1002eff3:	c2 1c 00             	ret    0x1c
