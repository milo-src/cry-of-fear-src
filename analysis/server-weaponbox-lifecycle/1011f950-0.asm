
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011f950 <.text+0x11e950>:
1011f950:	55                   	push   ebp
1011f951:	8b ec                	mov    ebp,esp
1011f953:	51                   	push   ecx
1011f954:	56                   	push   esi
1011f955:	8b f1                	mov    esi,ecx
1011f957:	89 75 fc             	mov    DWORD PTR [ebp-0x4],esi
1011f95a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1011f95d:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x200
1011f964:	02 00 00 
1011f967:	0f 84 e6 01 00 00    	je     0x1011fb53
1011f96d:	57                   	push   edi
1011f96e:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011f971:	8b cf                	mov    ecx,edi
1011f973:	8b 07                	mov    eax,DWORD PTR [edi]
1011f975:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1011f97b:	85 c0                	test   eax,eax
1011f97d:	0f 84 cf 01 00 00    	je     0x1011fb52
1011f983:	8b 07                	mov    eax,DWORD PTR [edi]
1011f985:	8b cf                	mov    ecx,edi
1011f987:	ff 90 bc 00 00 00    	call   DWORD PTR [eax+0xbc]
1011f98d:	85 c0                	test   eax,eax
1011f98f:	0f 84 bd 01 00 00    	je     0x1011fb52
1011f995:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011f998:	83 b9 54 02 00 00 01 	cmp    DWORD PTR [ecx+0x254],0x1
1011f99f:	74 1d                	je     0x1011f9be
1011f9a1:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1011f9a4:	8b 80 84 01 00 00    	mov    eax,DWORD PTR [eax+0x184]
1011f9aa:	0b 87 b4 22 00 00    	or     eax,DWORD PTR [edi+0x22b4]
1011f9b0:	0b 87 b0 22 00 00    	or     eax,DWORD PTR [edi+0x22b0]
1011f9b6:	a8 20                	test   al,0x20
1011f9b8:	0f 84 94 01 00 00    	je     0x1011fb52
1011f9be:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011f9c3:	ba 0c 22 1b 10       	mov    edx,0x101b220c
1011f9c8:	8b 89 b8 00 00 00    	mov    ecx,DWORD PTR [ecx+0xb8]
1011f9ce:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1011f9d4:	8a 01                	mov    al,BYTE PTR [ecx]
1011f9d6:	3a 02                	cmp    al,BYTE PTR [edx]
1011f9d8:	75 1a                	jne    0x1011f9f4
1011f9da:	84 c0                	test   al,al
1011f9dc:	74 12                	je     0x1011f9f0
1011f9de:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
1011f9e1:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
1011f9e4:	75 0e                	jne    0x1011f9f4
1011f9e6:	83 c1 02             	add    ecx,0x2
1011f9e9:	83 c2 02             	add    edx,0x2
1011f9ec:	84 c0                	test   al,al
1011f9ee:	75 e4                	jne    0x1011f9d4
1011f9f0:	33 c0                	xor    eax,eax
1011f9f2:	eb 05                	jmp    0x1011f9f9
1011f9f4:	1b c0                	sbb    eax,eax
1011f9f6:	83 c8 01             	or     eax,0x1
1011f9f9:	85 c0                	test   eax,eax
1011f9fb:	75 14                	jne    0x1011fa11
1011f9fd:	68 fc 21 1b 10       	push   0x101b21fc
1011fa02:	8b cf                	mov    ecx,edi
1011fa04:	e8 77 29 fc ff       	call   0x100e2380
1011fa09:	85 c0                	test   eax,eax
1011fa0b:	0f 85 41 01 00 00    	jne    0x1011fb52
1011fa11:	b9 20 00 00 00       	mov    ecx,0x20
1011fa16:	53                   	push   ebx
1011fa17:	8d 9e f8 00 00 00    	lea    ebx,[esi+0xf8]
1011fa1d:	89 4d 08             	mov    DWORD PTR [ebp+0x8],ecx
1011fa20:	8b 03                	mov    eax,DWORD PTR [ebx]
1011fa22:	85 c0                	test   eax,eax
1011fa24:	74 3d                	je     0x1011fa63
1011fa26:	8b 37                	mov    esi,DWORD PTR [edi]
1011fa28:	6a 00                	push   0x0
1011fa2a:	50                   	push   eax
1011fa2b:	e8 20 e8 ff ff       	call   0x1011e250
1011fa30:	83 c4 04             	add    esp,0x4
1011fa33:	8b cf                	mov    ecx,edi
1011fa35:	50                   	push   eax
1011fa36:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011fa3b:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011fa41:	03 03                	add    eax,DWORD PTR [ebx]
1011fa43:	50                   	push   eax
1011fa44:	ff b3 80 00 00 00    	push   DWORD PTR [ebx+0x80]
1011fa4a:	ff 96 94 00 00 00    	call   DWORD PTR [esi+0x94]
1011fa50:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1011fa53:	c7 03 00 00 00 00    	mov    DWORD PTR [ebx],0x0
1011fa59:	c7 83 80 00 00 00 00 	mov    DWORD PTR [ebx+0x80],0x0
1011fa60:	00 00 00 
1011fa63:	83 c3 04             	add    ebx,0x4
1011fa66:	83 e9 01             	sub    ecx,0x1
1011fa69:	89 4d 08             	mov    DWORD PTR [ebp+0x8],ecx
1011fa6c:	75 b2                	jne    0x1011fa20
1011fa6e:	8b 55 fc             	mov    edx,DWORD PTR [ebp-0x4]
1011fa71:	33 c0                	xor    eax,eax
1011fa73:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1011fa76:	8d 9a e0 00 00 00    	lea    ebx,[edx+0xe0]
1011fa7c:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
1011fa80:	8b 33                	mov    esi,DWORD PTR [ebx]
1011fa82:	85 f6                	test   esi,esi
1011fa84:	0f 84 79 00 00 00    	je     0x1011fb03
1011fa8a:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
1011fa90:	8b 86 64 01 00 00    	mov    eax,DWORD PTR [esi+0x164]
1011fa96:	89 03                	mov    DWORD PTR [ebx],eax
1011fa98:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1011fa9b:	8b 8a dc 00 00 00    	mov    ecx,DWORD PTR [edx+0xdc]
1011faa1:	89 8e 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],ecx
1011faa7:	56                   	push   esi
1011faa8:	89 88 b8 00 00 00    	mov    DWORD PTR [eax+0xb8],ecx
1011faae:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
1011fab1:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011fab4:	8b 80 d8 01 00 00    	mov    eax,DWORD PTR [eax+0x1d8]
1011faba:	89 81 d8 01 00 00    	mov    DWORD PTR [ecx+0x1d8],eax
1011fac0:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
1011fac3:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011fac6:	8b 80 a8 01 00 00    	mov    eax,DWORD PTR [eax+0x1a8]
1011facc:	09 81 a8 01 00 00    	or     DWORD PTR [ecx+0x1a8],eax
1011fad2:	8b cf                	mov    ecx,edi
1011fad4:	e8 a7 34 fc ff       	call   0x100e2f80
1011fad9:	85 c0                	test   eax,eax
1011fadb:	74 74                	je     0x1011fb51
1011fadd:	8b 07                	mov    eax,DWORD PTR [edi]
1011fadf:	8b cf                	mov    ecx,edi
1011fae1:	56                   	push   esi
1011fae2:	ff 90 8c 00 00 00    	call   DWORD PTR [eax+0x8c]
1011fae8:	85 c0                	test   eax,eax
1011faea:	74 0b                	je     0x1011faf7
1011faec:	8b 06                	mov    eax,DWORD PTR [esi]
1011faee:	8b ce                	mov    ecx,esi
1011faf0:	57                   	push   edi
1011faf1:	ff 90 64 01 00 00    	call   DWORD PTR [eax+0x164]
1011faf7:	8b 33                	mov    esi,DWORD PTR [ebx]
1011faf9:	8b 55 fc             	mov    edx,DWORD PTR [ebp-0x4]
1011fafc:	85 f6                	test   esi,esi
1011fafe:	75 90                	jne    0x1011fa90
1011fb00:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1011fb03:	40                   	inc    eax
1011fb04:	83 c3 04             	add    ebx,0x4
1011fb07:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1011fb0a:	83 f8 06             	cmp    eax,0x6
1011fb0d:	0f 8c 6d ff ff ff    	jl     0x1011fa80
1011fb13:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1011fb16:	6a 64                	push   0x64
1011fb18:	6a 00                	push   0x0
1011fb1a:	83 ec 08             	sub    esp,0x8
1011fb1d:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1011fb24:	3f 
1011fb25:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1011fb2c:	68 54 65 1e 10       	push   0x101e6554
1011fb31:	6a 03                	push   0x3
1011fb33:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1011fb39:	e8 b2 ce fd ff       	call   0x100fc9f0
1011fb3e:	8b 75 fc             	mov    esi,DWORD PTR [ebp-0x4]
1011fb41:	56                   	push   esi
1011fb42:	c7 46 7c 00 00 00 00 	mov    DWORD PTR [esi+0x7c],0x0
1011fb49:	e8 b2 9d ff ff       	call   0x10119900
1011fb4e:	83 c4 20             	add    esp,0x20
1011fb51:	5b                   	pop    ebx
1011fb52:	5f                   	pop    edi
1011fb53:	5e                   	pop    esi
1011fb54:	8b e5                	mov    esp,ebp
1011fb56:	5d                   	pop    ebp
1011fb57:	c2 04 00             	ret    0x4
