
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100fcef0 <.text+0xfbef0>:
100fcef0:	55                   	push   ebp
100fcef1:	8b ec                	mov    ebp,esp
100fcef3:	53                   	push   ebx
100fcef4:	56                   	push   esi
100fcef5:	57                   	push   edi
100fcef6:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100fcef9:	8b f1                	mov    esi,ecx
100fcefb:	b9 e8 3d 1d 10       	mov    ecx,0x101d3de8
100fcf00:	8b 5f 04             	mov    ebx,DWORD PTR [edi+0x4]
100fcf03:	8b c3                	mov    eax,ebx
100fcf05:	8a 10                	mov    dl,BYTE PTR [eax]
100fcf07:	3a 11                	cmp    dl,BYTE PTR [ecx]
100fcf09:	75 1a                	jne    0x100fcf25
100fcf0b:	84 d2                	test   dl,dl
100fcf0d:	74 12                	je     0x100fcf21
100fcf0f:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100fcf12:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100fcf15:	75 0e                	jne    0x100fcf25
100fcf17:	83 c0 02             	add    eax,0x2
100fcf1a:	83 c1 02             	add    ecx,0x2
100fcf1d:	84 d2                	test   dl,dl
100fcf1f:	75 e4                	jne    0x100fcf05
100fcf21:	33 c0                	xor    eax,eax
100fcf23:	eb 05                	jmp    0x100fcf2a
100fcf25:	1b c0                	sbb    eax,eax
100fcf27:	83 c8 01             	or     eax,0x1
100fcf2a:	85 c0                	test   eax,eax
100fcf2c:	75 1f                	jne    0x100fcf4d
100fcf2e:	ff 77 08             	push   DWORD PTR [edi+0x8]
100fcf31:	e8 28 e6 06 00       	call   0x1016b55e
100fcf36:	83 c4 04             	add    esp,0x4
100fcf39:	89 86 50 01 00 00    	mov    DWORD PTR [esi+0x150],eax
100fcf3f:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fcf46:	5f                   	pop    edi
100fcf47:	5e                   	pop    esi
100fcf48:	5b                   	pop    ebx
100fcf49:	5d                   	pop    ebp
100fcf4a:	c2 04 00             	ret    0x4
100fcf4d:	b9 ac e6 1d 10       	mov    ecx,0x101de6ac
100fcf52:	8b c3                	mov    eax,ebx
100fcf54:	8a 10                	mov    dl,BYTE PTR [eax]
100fcf56:	3a 11                	cmp    dl,BYTE PTR [ecx]
100fcf58:	75 1a                	jne    0x100fcf74
100fcf5a:	84 d2                	test   dl,dl
100fcf5c:	74 12                	je     0x100fcf70
100fcf5e:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100fcf61:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100fcf64:	75 0e                	jne    0x100fcf74
100fcf66:	83 c0 02             	add    eax,0x2
100fcf69:	83 c1 02             	add    ecx,0x2
100fcf6c:	84 d2                	test   dl,dl
100fcf6e:	75 e4                	jne    0x100fcf54
100fcf70:	33 c0                	xor    eax,eax
100fcf72:	eb 05                	jmp    0x100fcf79
100fcf74:	1b c0                	sbb    eax,eax
100fcf76:	83 c8 01             	or     eax,0x1
100fcf79:	85 c0                	test   eax,eax
100fcf7b:	75 1f                	jne    0x100fcf9c
100fcf7d:	ff 77 08             	push   DWORD PTR [edi+0x8]
100fcf80:	e8 d9 e5 06 00       	call   0x1016b55e
100fcf85:	83 c4 04             	add    esp,0x4
100fcf88:	89 86 e0 00 00 00    	mov    DWORD PTR [esi+0xe0],eax
100fcf8e:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fcf95:	5f                   	pop    edi
100fcf96:	5e                   	pop    esi
100fcf97:	5b                   	pop    ebx
100fcf98:	5d                   	pop    ebp
100fcf99:	c2 04 00             	ret    0x4
100fcf9c:	b9 0c 22 1c 10       	mov    ecx,0x101c220c
100fcfa1:	8b c3                	mov    eax,ebx
100fcfa3:	8a 10                	mov    dl,BYTE PTR [eax]
100fcfa5:	3a 11                	cmp    dl,BYTE PTR [ecx]
100fcfa7:	75 1a                	jne    0x100fcfc3
100fcfa9:	84 d2                	test   dl,dl
100fcfab:	74 12                	je     0x100fcfbf
100fcfad:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100fcfb0:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100fcfb3:	75 0e                	jne    0x100fcfc3
100fcfb5:	83 c0 02             	add    eax,0x2
100fcfb8:	83 c1 02             	add    ecx,0x2
100fcfbb:	84 d2                	test   dl,dl
100fcfbd:	75 e4                	jne    0x100fcfa3
100fcfbf:	33 c0                	xor    eax,eax
100fcfc1:	eb 05                	jmp    0x100fcfc8
100fcfc3:	1b c0                	sbb    eax,eax
100fcfc5:	83 c8 01             	or     eax,0x1
100fcfc8:	85 c0                	test   eax,eax
100fcfca:	75 4f                	jne    0x100fd01b
100fcfcc:	ff 77 08             	push   DWORD PTR [edi+0x8]
100fcfcf:	e8 8a e5 06 00       	call   0x1016b55e
100fcfd4:	89 86 e4 00 00 00    	mov    DWORD PTR [esi+0xe4],eax
100fcfda:	83 c4 04             	add    esp,0x4
100fcfdd:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fcfe4:	8b 86 e4 00 00 00    	mov    eax,DWORD PTR [esi+0xe4]
100fcfea:	3d ff 00 00 00       	cmp    eax,0xff
100fcfef:	7e 11                	jle    0x100fd002
100fcff1:	5f                   	pop    edi
100fcff2:	c7 86 e4 00 00 00 ff 	mov    DWORD PTR [esi+0xe4],0xff
100fcff9:	00 00 00 
100fcffc:	5e                   	pop    esi
100fcffd:	5b                   	pop    ebx
100fcffe:	5d                   	pop    ebp
100fcfff:	c2 04 00             	ret    0x4
100fd002:	85 c0                	test   eax,eax
100fd004:	0f 89 5c 04 00 00    	jns    0x100fd466
100fd00a:	5f                   	pop    edi
100fd00b:	c7 86 e4 00 00 00 00 	mov    DWORD PTR [esi+0xe4],0x0
100fd012:	00 00 00 
100fd015:	5e                   	pop    esi
100fd016:	5b                   	pop    ebx
100fd017:	5d                   	pop    ebp
100fd018:	c2 04 00             	ret    0x4
100fd01b:	68 b4 e6 1d 10       	push   0x101de6b4
100fd020:	53                   	push   ebx
100fd021:	e8 7a db f0 ff       	call   0x1000aba0
100fd026:	83 c4 08             	add    esp,0x8
100fd029:	85 c0                	test   eax,eax
100fd02b:	74 4f                	je     0x100fd07c
100fd02d:	ff 77 08             	push   DWORD PTR [edi+0x8]
100fd030:	e8 29 e5 06 00       	call   0x1016b55e
100fd035:	89 86 e8 00 00 00    	mov    DWORD PTR [esi+0xe8],eax
100fd03b:	83 c4 04             	add    esp,0x4
100fd03e:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fd045:	8b 86 e8 00 00 00    	mov    eax,DWORD PTR [esi+0xe8]
100fd04b:	3d ff 00 00 00       	cmp    eax,0xff
100fd050:	7e 11                	jle    0x100fd063
100fd052:	5f                   	pop    edi
100fd053:	c7 86 e8 00 00 00 ff 	mov    DWORD PTR [esi+0xe8],0xff
100fd05a:	00 00 00 
100fd05d:	5e                   	pop    esi
100fd05e:	5b                   	pop    ebx
100fd05f:	5d                   	pop    ebp
100fd060:	c2 04 00             	ret    0x4
100fd063:	85 c0                	test   eax,eax
100fd065:	0f 89 fb 03 00 00    	jns    0x100fd466
100fd06b:	5f                   	pop    edi
100fd06c:	c7 86 e8 00 00 00 00 	mov    DWORD PTR [esi+0xe8],0x0
100fd073:	00 00 00 
100fd076:	5e                   	pop    esi
100fd077:	5b                   	pop    ebx
100fd078:	5d                   	pop    ebp
100fd079:	c2 04 00             	ret    0x4
100fd07c:	68 c0 e6 1d 10       	push   0x101de6c0
100fd081:	53                   	push   ebx
100fd082:	e8 19 db f0 ff       	call   0x1000aba0
100fd087:	83 c4 08             	add    esp,0x8
100fd08a:	85 c0                	test   eax,eax
100fd08c:	74 6b                	je     0x100fd0f9
100fd08e:	ff 77 08             	push   DWORD PTR [edi+0x8]
100fd091:	e8 c8 e4 06 00       	call   0x1016b55e
100fd096:	8b c8                	mov    ecx,eax
100fd098:	83 c4 04             	add    esp,0x4
100fd09b:	89 8e ec 00 00 00    	mov    DWORD PTR [esi+0xec],ecx
100fd0a1:	83 f9 64             	cmp    ecx,0x64
100fd0a4:	7e 07                	jle    0x100fd0ad
100fd0a6:	b9 64 00 00 00       	mov    ecx,0x64
100fd0ab:	eb 26                	jmp    0x100fd0d3
100fd0ad:	85 c9                	test   ecx,ecx
100fd0af:	79 20                	jns    0x100fd0d1
100fd0b1:	33 c9                	xor    ecx,ecx
100fd0b3:	c7 86 ec 00 00 00 00 	mov    DWORD PTR [esi+0xec],0x0
100fd0ba:	00 00 00 
100fd0bd:	89 8e 20 01 00 00    	mov    DWORD PTR [esi+0x120],ecx
100fd0c3:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fd0ca:	5f                   	pop    edi
100fd0cb:	5e                   	pop    esi
100fd0cc:	5b                   	pop    ebx
100fd0cd:	5d                   	pop    ebp
100fd0ce:	c2 04 00             	ret    0x4
100fd0d1:	7e 12                	jle    0x100fd0e5
100fd0d3:	b8 65 00 00 00       	mov    eax,0x65
100fd0d8:	2b c1                	sub    eax,ecx
100fd0da:	c1 e0 06             	shl    eax,0x6
100fd0dd:	8b c8                	mov    ecx,eax
100fd0df:	89 8e ec 00 00 00    	mov    DWORD PTR [esi+0xec],ecx
100fd0e5:	89 8e 20 01 00 00    	mov    DWORD PTR [esi+0x120],ecx
100fd0eb:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fd0f2:	5f                   	pop    edi
100fd0f3:	5e                   	pop    esi
100fd0f4:	5b                   	pop    ebx
100fd0f5:	5d                   	pop    ebp
100fd0f6:	c2 04 00             	ret    0x4
100fd0f9:	68 c8 e6 1d 10       	push   0x101de6c8
100fd0fe:	53                   	push   ebx
100fd0ff:	e8 9c da f0 ff       	call   0x1000aba0
100fd104:	83 c4 08             	add    esp,0x8
100fd107:	85 c0                	test   eax,eax
100fd109:	74 6b                	je     0x100fd176
100fd10b:	ff 77 08             	push   DWORD PTR [edi+0x8]
100fd10e:	e8 4b e4 06 00       	call   0x1016b55e
100fd113:	8b c8                	mov    ecx,eax
100fd115:	83 c4 04             	add    esp,0x4
100fd118:	89 8e f0 00 00 00    	mov    DWORD PTR [esi+0xf0],ecx
100fd11e:	83 f9 64             	cmp    ecx,0x64
100fd121:	7e 07                	jle    0x100fd12a
100fd123:	b9 64 00 00 00       	mov    ecx,0x64
100fd128:	eb 26                	jmp    0x100fd150
100fd12a:	85 c9                	test   ecx,ecx
100fd12c:	79 20                	jns    0x100fd14e
100fd12e:	33 c9                	xor    ecx,ecx
100fd130:	c7 86 f0 00 00 00 00 	mov    DWORD PTR [esi+0xf0],0x0
100fd137:	00 00 00 
100fd13a:	89 8e 24 01 00 00    	mov    DWORD PTR [esi+0x124],ecx
100fd140:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fd147:	5f                   	pop    edi
100fd148:	5e                   	pop    esi
100fd149:	5b                   	pop    ebx
100fd14a:	5d                   	pop    ebp
100fd14b:	c2 04 00             	ret    0x4
100fd14e:	7e 12                	jle    0x100fd162
100fd150:	b8 65 00 00 00       	mov    eax,0x65
100fd155:	2b c1                	sub    eax,ecx
100fd157:	c1 e0 06             	shl    eax,0x6
100fd15a:	8b c8                	mov    ecx,eax
100fd15c:	89 8e f0 00 00 00    	mov    DWORD PTR [esi+0xf0],ecx
100fd162:	89 8e 24 01 00 00    	mov    DWORD PTR [esi+0x124],ecx
100fd168:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fd16f:	5f                   	pop    edi
100fd170:	5e                   	pop    esi
100fd171:	5b                   	pop    ebx
100fd172:	5d                   	pop    ebp
100fd173:	c2 04 00             	ret    0x4
100fd176:	68 d4 e6 1d 10       	push   0x101de6d4
100fd17b:	53                   	push   ebx
100fd17c:	e8 1f da f0 ff       	call   0x1000aba0
100fd181:	83 c4 08             	add    esp,0x8
100fd184:	85 c0                	test   eax,eax
100fd186:	74 37                	je     0x100fd1bf
100fd188:	ff 77 08             	push   DWORD PTR [edi+0x8]
100fd18b:	e8 ce e3 06 00       	call   0x1016b55e
100fd190:	83 c4 04             	add    esp,0x4
100fd193:	83 f8 0a             	cmp    eax,0xa
100fd196:	7e 07                	jle    0x100fd19f
100fd198:	b8 0a 00 00 00       	mov    eax,0xa
100fd19d:	eb 07                	jmp    0x100fd1a6
100fd19f:	33 c9                	xor    ecx,ecx
100fd1a1:	85 c0                	test   eax,eax
100fd1a3:	0f 48 c1             	cmovs  eax,ecx
100fd1a6:	8d 04 80             	lea    eax,[eax+eax*4]
100fd1a9:	03 c0                	add    eax,eax
100fd1ab:	89 86 f8 00 00 00    	mov    DWORD PTR [esi+0xf8],eax
100fd1b1:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fd1b8:	5f                   	pop    edi
100fd1b9:	5e                   	pop    esi
100fd1ba:	5b                   	pop    ebx
100fd1bb:	5d                   	pop    ebp
100fd1bc:	c2 04 00             	ret    0x4
100fd1bf:	68 40 2c 1c 10       	push   0x101c2c40
100fd1c4:	53                   	push   ebx
100fd1c5:	e8 d6 d9 f0 ff       	call   0x1000aba0
100fd1ca:	83 c4 08             	add    esp,0x8
100fd1cd:	85 c0                	test   eax,eax
100fd1cf:	74 6b                	je     0x100fd23c
100fd1d1:	ff 77 08             	push   DWORD PTR [edi+0x8]
100fd1d4:	e8 85 e3 06 00       	call   0x1016b55e
100fd1d9:	8b c8                	mov    ecx,eax
100fd1db:	83 c4 04             	add    esp,0x4
100fd1de:	89 8e fc 00 00 00    	mov    DWORD PTR [esi+0xfc],ecx
100fd1e4:	83 f9 64             	cmp    ecx,0x64
100fd1e7:	7e 07                	jle    0x100fd1f0
100fd1e9:	b9 64 00 00 00       	mov    ecx,0x64
100fd1ee:	eb 26                	jmp    0x100fd216
100fd1f0:	85 c9                	test   ecx,ecx
100fd1f2:	79 20                	jns    0x100fd214
100fd1f4:	33 c9                	xor    ecx,ecx
100fd1f6:	c7 86 fc 00 00 00 00 	mov    DWORD PTR [esi+0xfc],0x0
100fd1fd:	00 00 00 
100fd200:	89 8e 30 01 00 00    	mov    DWORD PTR [esi+0x130],ecx
100fd206:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fd20d:	5f                   	pop    edi
100fd20e:	5e                   	pop    esi
100fd20f:	5b                   	pop    ebx
100fd210:	5d                   	pop    ebp
100fd211:	c2 04 00             	ret    0x4
100fd214:	7e 12                	jle    0x100fd228
100fd216:	b8 65 00 00 00       	mov    eax,0x65
100fd21b:	2b c1                	sub    eax,ecx
100fd21d:	c1 e0 06             	shl    eax,0x6
100fd220:	8b c8                	mov    ecx,eax
100fd222:	89 8e fc 00 00 00    	mov    DWORD PTR [esi+0xfc],ecx
100fd228:	89 8e 30 01 00 00    	mov    DWORD PTR [esi+0x130],ecx
100fd22e:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fd235:	5f                   	pop    edi
100fd236:	5e                   	pop    esi
100fd237:	5b                   	pop    ebx
100fd238:	5d                   	pop    ebp
100fd239:	c2 04 00             	ret    0x4
100fd23c:	68 48 2c 1c 10       	push   0x101c2c48
100fd241:	53                   	push   ebx
100fd242:	e8 59 d9 f0 ff       	call   0x1000aba0
100fd247:	83 c4 08             	add    esp,0x8
100fd24a:	85 c0                	test   eax,eax
100fd24c:	74 6b                	je     0x100fd2b9
100fd24e:	ff 77 08             	push   DWORD PTR [edi+0x8]
100fd251:	e8 08 e3 06 00       	call   0x1016b55e
100fd256:	8b c8                	mov    ecx,eax
100fd258:	83 c4 04             	add    esp,0x4
100fd25b:	89 8e 00 01 00 00    	mov    DWORD PTR [esi+0x100],ecx
100fd261:	83 f9 64             	cmp    ecx,0x64
100fd264:	7e 07                	jle    0x100fd26d
100fd266:	b9 64 00 00 00       	mov    ecx,0x64
100fd26b:	eb 26                	jmp    0x100fd293
100fd26d:	85 c9                	test   ecx,ecx
100fd26f:	79 20                	jns    0x100fd291
100fd271:	33 c9                	xor    ecx,ecx
100fd273:	c7 86 00 01 00 00 00 	mov    DWORD PTR [esi+0x100],0x0
100fd27a:	00 00 00 
100fd27d:	89 8e 34 01 00 00    	mov    DWORD PTR [esi+0x134],ecx
100fd283:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fd28a:	5f                   	pop    edi
100fd28b:	5e                   	pop    esi
100fd28c:	5b                   	pop    ebx
100fd28d:	5d                   	pop    ebp
100fd28e:	c2 04 00             	ret    0x4
100fd291:	7e 12                	jle    0x100fd2a5
100fd293:	b8 65 00 00 00       	mov    eax,0x65
100fd298:	2b c1                	sub    eax,ecx
100fd29a:	c1 e0 06             	shl    eax,0x6
100fd29d:	8b c8                	mov    ecx,eax
100fd29f:	89 8e 00 01 00 00    	mov    DWORD PTR [esi+0x100],ecx
100fd2a5:	89 8e 34 01 00 00    	mov    DWORD PTR [esi+0x134],ecx
100fd2ab:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fd2b2:	5f                   	pop    edi
100fd2b3:	5e                   	pop    esi
100fd2b4:	5b                   	pop    ebx
100fd2b5:	5d                   	pop    ebp
100fd2b6:	c2 04 00             	ret    0x4
100fd2b9:	68 e0 e6 1d 10       	push   0x101de6e0
100fd2be:	53                   	push   ebx
100fd2bf:	e8 dc d8 f0 ff       	call   0x1000aba0
100fd2c4:	83 c4 08             	add    esp,0x8
100fd2c7:	85 c0                	test   eax,eax
100fd2c9:	74 32                	je     0x100fd2fd
100fd2cb:	ff 77 08             	push   DWORD PTR [edi+0x8]
100fd2ce:	e8 8b e2 06 00       	call   0x1016b55e
100fd2d3:	83 c4 04             	add    esp,0x4
100fd2d6:	89 86 04 01 00 00    	mov    DWORD PTR [esi+0x104],eax
100fd2dc:	83 f8 04             	cmp    eax,0x4
100fd2df:	0f 8e 6b 01 00 00    	jle    0x100fd450
100fd2e5:	c7 86 04 01 00 00 02 	mov    DWORD PTR [esi+0x104],0x2
100fd2ec:	00 00 00 
100fd2ef:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fd2f6:	5f                   	pop    edi
100fd2f7:	5e                   	pop    esi
100fd2f8:	5b                   	pop    ebx
100fd2f9:	5d                   	pop    ebp
100fd2fa:	c2 04 00             	ret    0x4
100fd2fd:	68 e8 e6 1d 10       	push   0x101de6e8
100fd302:	53                   	push   ebx
100fd303:	e8 98 d8 f0 ff       	call   0x1000aba0
100fd308:	83 c4 08             	add    esp,0x8
100fd30b:	85 c0                	test   eax,eax
100fd30d:	74 37                	je     0x100fd346
100fd30f:	ff 77 08             	push   DWORD PTR [edi+0x8]
100fd312:	e8 47 e2 06 00       	call   0x1016b55e
100fd317:	83 c4 04             	add    esp,0x4
100fd31a:	3d e8 03 00 00       	cmp    eax,0x3e8
100fd31f:	7e 07                	jle    0x100fd328
100fd321:	b8 e8 03 00 00       	mov    eax,0x3e8
100fd326:	eb 07                	jmp    0x100fd32f
100fd328:	33 c9                	xor    ecx,ecx
100fd32a:	85 c0                	test   eax,eax
100fd32c:	0f 48 c1             	cmovs  eax,ecx
100fd32f:	c1 e0 08             	shl    eax,0x8
100fd332:	89 86 08 01 00 00    	mov    DWORD PTR [esi+0x108],eax
100fd338:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fd33f:	5f                   	pop    edi
100fd340:	5e                   	pop    esi
100fd341:	5b                   	pop    ebx
100fd342:	5d                   	pop    ebp
100fd343:	c2 04 00             	ret    0x4
100fd346:	68 f0 e6 1d 10       	push   0x101de6f0
100fd34b:	53                   	push   ebx
100fd34c:	e8 4f d8 f0 ff       	call   0x1000aba0
100fd351:	83 c4 08             	add    esp,0x8
100fd354:	85 c0                	test   eax,eax
100fd356:	74 4e                	je     0x100fd3a6
100fd358:	ff 77 08             	push   DWORD PTR [edi+0x8]
100fd35b:	e8 fe e1 06 00       	call   0x1016b55e
100fd360:	83 c4 04             	add    esp,0x4
100fd363:	89 86 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],eax
100fd369:	83 f8 64             	cmp    eax,0x64
100fd36c:	7e 18                	jle    0x100fd386
100fd36e:	c7 86 0c 01 00 00 64 	mov    DWORD PTR [esi+0x10c],0x64
100fd375:	00 00 00 
100fd378:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fd37f:	5f                   	pop    edi
100fd380:	5e                   	pop    esi
100fd381:	5b                   	pop    ebx
100fd382:	5d                   	pop    ebp
100fd383:	c2 04 00             	ret    0x4
100fd386:	85 c0                	test   eax,eax
100fd388:	0f 89 c2 00 00 00    	jns    0x100fd450
100fd38e:	c7 86 0c 01 00 00 00 	mov    DWORD PTR [esi+0x10c],0x0
100fd395:	00 00 00 
100fd398:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fd39f:	5f                   	pop    edi
100fd3a0:	5e                   	pop    esi
100fd3a1:	5b                   	pop    ebx
100fd3a2:	5d                   	pop    ebp
100fd3a3:	c2 04 00             	ret    0x4
100fd3a6:	68 fc e6 1d 10       	push   0x101de6fc
100fd3ab:	53                   	push   ebx
100fd3ac:	e8 ef d7 f0 ff       	call   0x1000aba0
100fd3b1:	83 c4 08             	add    esp,0x8
100fd3b4:	85 c0                	test   eax,eax
100fd3b6:	74 4a                	je     0x100fd402
100fd3b8:	ff 77 08             	push   DWORD PTR [edi+0x8]
100fd3bb:	e8 9e e1 06 00       	call   0x1016b55e
100fd3c0:	83 c4 04             	add    esp,0x4
100fd3c3:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
100fd3c9:	83 f8 64             	cmp    eax,0x64
100fd3cc:	7e 18                	jle    0x100fd3e6
100fd3ce:	c7 86 10 01 00 00 64 	mov    DWORD PTR [esi+0x110],0x64
100fd3d5:	00 00 00 
100fd3d8:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fd3df:	5f                   	pop    edi
100fd3e0:	5e                   	pop    esi
100fd3e1:	5b                   	pop    ebx
100fd3e2:	5d                   	pop    ebp
100fd3e3:	c2 04 00             	ret    0x4
100fd3e6:	85 c0                	test   eax,eax
100fd3e8:	79 66                	jns    0x100fd450
100fd3ea:	c7 86 10 01 00 00 00 	mov    DWORD PTR [esi+0x110],0x0
100fd3f1:	00 00 00 
100fd3f4:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fd3fb:	5f                   	pop    edi
100fd3fc:	5e                   	pop    esi
100fd3fd:	5b                   	pop    ebx
100fd3fe:	5d                   	pop    ebp
100fd3ff:	c2 04 00             	ret    0x4
100fd402:	68 08 e7 1d 10       	push   0x101de708
100fd407:	53                   	push   ebx
100fd408:	e8 93 d7 f0 ff       	call   0x1000aba0
100fd40d:	83 c4 08             	add    esp,0x8
100fd410:	85 c0                	test   eax,eax
100fd412:	74 4a                	je     0x100fd45e
100fd414:	ff 77 08             	push   DWORD PTR [edi+0x8]
100fd417:	e8 42 e1 06 00       	call   0x1016b55e
100fd41c:	83 c4 04             	add    esp,0x4
100fd41f:	89 86 14 01 00 00    	mov    DWORD PTR [esi+0x114],eax
100fd425:	83 f8 64             	cmp    eax,0x64
100fd428:	7e 18                	jle    0x100fd442
100fd42a:	c7 86 14 01 00 00 64 	mov    DWORD PTR [esi+0x114],0x64
100fd431:	00 00 00 
100fd434:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fd43b:	5f                   	pop    edi
100fd43c:	5e                   	pop    esi
100fd43d:	5b                   	pop    ebx
100fd43e:	5d                   	pop    ebp
100fd43f:	c2 04 00             	ret    0x4
100fd442:	85 c0                	test   eax,eax
100fd444:	79 0a                	jns    0x100fd450
100fd446:	c7 86 14 01 00 00 00 	mov    DWORD PTR [esi+0x114],0x0
100fd44d:	00 00 00 
100fd450:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fd457:	5f                   	pop    edi
100fd458:	5e                   	pop    esi
100fd459:	5b                   	pop    ebx
100fd45a:	5d                   	pop    ebp
100fd45b:	c2 04 00             	ret    0x4
100fd45e:	57                   	push   edi
100fd45f:	8b ce                	mov    ecx,esi
100fd461:	e8 3a 07 f1 ff       	call   0x1000dba0
100fd466:	5f                   	pop    edi
100fd467:	5e                   	pop    esi
100fd468:	5b                   	pop    ebx
100fd469:	5d                   	pop    ebp
100fd46a:	c2 04 00             	ret    0x4
