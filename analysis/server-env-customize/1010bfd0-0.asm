
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010bfd0 <.text+0x10afd0>:
1010bfd0:	55                   	push   ebp
1010bfd1:	8b ec                	mov    ebp,esp
1010bfd3:	53                   	push   ebx
1010bfd4:	56                   	push   esi
1010bfd5:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1010bfd8:	8b d9                	mov    ebx,ecx
1010bfda:	57                   	push   edi
1010bfdb:	ba 08 fd 1d 10       	mov    edx,0x101dfd08
1010bfe0:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
1010bfe3:	8b c7                	mov    eax,edi
1010bfe5:	8a 08                	mov    cl,BYTE PTR [eax]
1010bfe7:	3a 0a                	cmp    cl,BYTE PTR [edx]
1010bfe9:	75 1a                	jne    0x1010c005
1010bfeb:	84 c9                	test   cl,cl
1010bfed:	74 12                	je     0x1010c001
1010bfef:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1010bff2:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
1010bff5:	75 0e                	jne    0x1010c005
1010bff7:	83 c0 02             	add    eax,0x2
1010bffa:	83 c2 02             	add    edx,0x2
1010bffd:	84 c9                	test   cl,cl
1010bfff:	75 e4                	jne    0x1010bfe5
1010c001:	33 c0                	xor    eax,eax
1010c003:	eb 05                	jmp    0x1010c00a
1010c005:	1b c0                	sbb    eax,eax
1010c007:	83 c8 01             	or     eax,0x1
1010c00a:	85 c0                	test   eax,eax
1010c00c:	75 1f                	jne    0x1010c02d
1010c00e:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010c011:	e8 48 f5 05 00       	call   0x1016b55e
1010c016:	83 c4 04             	add    esp,0x4
1010c019:	89 83 f4 00 00 00    	mov    DWORD PTR [ebx+0xf4],eax
1010c01f:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010c026:	5f                   	pop    edi
1010c027:	5e                   	pop    esi
1010c028:	5b                   	pop    ebx
1010c029:	5d                   	pop    ebp
1010c02a:	c2 04 00             	ret    0x4
1010c02d:	b9 14 fd 1d 10       	mov    ecx,0x101dfd14
1010c032:	8b c7                	mov    eax,edi
1010c034:	8a 10                	mov    dl,BYTE PTR [eax]
1010c036:	3a 11                	cmp    dl,BYTE PTR [ecx]
1010c038:	75 1a                	jne    0x1010c054
1010c03a:	84 d2                	test   dl,dl
1010c03c:	74 12                	je     0x1010c050
1010c03e:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1010c041:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1010c044:	75 0e                	jne    0x1010c054
1010c046:	83 c0 02             	add    eax,0x2
1010c049:	83 c1 02             	add    ecx,0x2
1010c04c:	84 d2                	test   dl,dl
1010c04e:	75 e4                	jne    0x1010c034
1010c050:	33 c0                	xor    eax,eax
1010c052:	eb 05                	jmp    0x1010c059
1010c054:	1b c0                	sbb    eax,eax
1010c056:	83 c8 01             	or     eax,0x1
1010c059:	85 c0                	test   eax,eax
1010c05b:	75 1f                	jne    0x1010c07c
1010c05d:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010c060:	e8 f9 f4 05 00       	call   0x1016b55e
1010c065:	83 c4 04             	add    esp,0x4
1010c068:	89 83 f8 00 00 00    	mov    DWORD PTR [ebx+0xf8],eax
1010c06e:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010c075:	5f                   	pop    edi
1010c076:	5e                   	pop    esi
1010c077:	5b                   	pop    ebx
1010c078:	5d                   	pop    ebp
1010c079:	c2 04 00             	ret    0x4
1010c07c:	b9 e0 fc 1d 10       	mov    ecx,0x101dfce0
1010c081:	8b c7                	mov    eax,edi
1010c083:	8a 10                	mov    dl,BYTE PTR [eax]
1010c085:	3a 11                	cmp    dl,BYTE PTR [ecx]
1010c087:	75 1a                	jne    0x1010c0a3
1010c089:	84 d2                	test   dl,dl
1010c08b:	74 12                	je     0x1010c09f
1010c08d:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1010c090:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1010c093:	75 0e                	jne    0x1010c0a3
1010c095:	83 c0 02             	add    eax,0x2
1010c098:	83 c1 02             	add    ecx,0x2
1010c09b:	84 d2                	test   dl,dl
1010c09d:	75 e4                	jne    0x1010c083
1010c09f:	33 c0                	xor    eax,eax
1010c0a1:	eb 05                	jmp    0x1010c0a8
1010c0a3:	1b c0                	sbb    eax,eax
1010c0a5:	83 c8 01             	or     eax,0x1
1010c0a8:	85 c0                	test   eax,eax
1010c0aa:	75 20                	jne    0x1010c0cc
1010c0ac:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010c0af:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010c0b5:	83 c4 04             	add    esp,0x4
1010c0b8:	89 83 e0 00 00 00    	mov    DWORD PTR [ebx+0xe0],eax
1010c0be:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010c0c5:	5f                   	pop    edi
1010c0c6:	5e                   	pop    esi
1010c0c7:	5b                   	pop    ebx
1010c0c8:	5d                   	pop    ebp
1010c0c9:	c2 04 00             	ret    0x4
1010c0cc:	68 2c fd 1d 10       	push   0x101dfd2c
1010c0d1:	57                   	push   edi
1010c0d2:	e8 c9 ea ef ff       	call   0x1000aba0
1010c0d7:	83 c4 08             	add    esp,0x8
1010c0da:	85 c0                	test   eax,eax
1010c0dc:	74 1f                	je     0x1010c0fd
1010c0de:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010c0e1:	e8 78 f4 05 00       	call   0x1016b55e
1010c0e6:	83 c4 04             	add    esp,0x4
1010c0e9:	89 83 00 01 00 00    	mov    DWORD PTR [ebx+0x100],eax
1010c0ef:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010c0f6:	5f                   	pop    edi
1010c0f7:	5e                   	pop    esi
1010c0f8:	5b                   	pop    ebx
1010c0f9:	5d                   	pop    ebp
1010c0fa:	c2 04 00             	ret    0x4
1010c0fd:	68 ec fc 1d 10       	push   0x101dfcec
1010c102:	57                   	push   edi
1010c103:	e8 98 ea ef ff       	call   0x1000aba0
1010c108:	83 c4 08             	add    esp,0x8
1010c10b:	85 c0                	test   eax,eax
1010c10d:	74 1f                	je     0x1010c12e
1010c10f:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010c112:	e8 47 f4 05 00       	call   0x1016b55e
1010c117:	83 c4 04             	add    esp,0x4
1010c11a:	89 83 ec 00 00 00    	mov    DWORD PTR [ebx+0xec],eax
1010c120:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010c127:	5f                   	pop    edi
1010c128:	5e                   	pop    esi
1010c129:	5b                   	pop    ebx
1010c12a:	5d                   	pop    ebp
1010c12b:	c2 04 00             	ret    0x4
1010c12e:	68 f8 fc 1d 10       	push   0x101dfcf8
1010c133:	57                   	push   edi
1010c134:	e8 67 ea ef ff       	call   0x1000aba0
1010c139:	83 c4 08             	add    esp,0x8
1010c13c:	85 c0                	test   eax,eax
1010c13e:	74 1f                	je     0x1010c15f
1010c140:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010c143:	e8 16 f4 05 00       	call   0x1016b55e
1010c148:	83 c4 04             	add    esp,0x4
1010c14b:	89 83 f0 00 00 00    	mov    DWORD PTR [ebx+0xf0],eax
1010c151:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010c158:	5f                   	pop    edi
1010c159:	5e                   	pop    esi
1010c15a:	5b                   	pop    ebx
1010c15b:	5d                   	pop    ebp
1010c15c:	c2 04 00             	ret    0x4
1010c15f:	68 fc b1 1c 10       	push   0x101cb1fc
1010c164:	57                   	push   edi
1010c165:	e8 36 ea ef ff       	call   0x1000aba0
1010c16a:	83 c4 08             	add    esp,0x8
1010c16d:	85 c0                	test   eax,eax
1010c16f:	74 1f                	je     0x1010c190
1010c171:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010c174:	e8 e5 f3 05 00       	call   0x1016b55e
1010c179:	83 c4 04             	add    esp,0x4
1010c17c:	89 83 e4 00 00 00    	mov    DWORD PTR [ebx+0xe4],eax
1010c182:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010c189:	5f                   	pop    edi
1010c18a:	5e                   	pop    esi
1010c18b:	5b                   	pop    ebx
1010c18c:	5d                   	pop    ebp
1010c18d:	c2 04 00             	ret    0x4
1010c190:	68 0c 4b 1d 10       	push   0x101d4b0c
1010c195:	57                   	push   edi
1010c196:	e8 05 ea ef ff       	call   0x1000aba0
1010c19b:	83 c4 08             	add    esp,0x8
1010c19e:	85 c0                	test   eax,eax
1010c1a0:	74 1f                	je     0x1010c1c1
1010c1a2:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010c1a5:	e8 b4 f3 05 00       	call   0x1016b55e
1010c1aa:	83 c4 04             	add    esp,0x4
1010c1ad:	89 83 e8 00 00 00    	mov    DWORD PTR [ebx+0xe8],eax
1010c1b3:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010c1ba:	5f                   	pop    edi
1010c1bb:	5e                   	pop    esi
1010c1bc:	5b                   	pop    ebx
1010c1bd:	5d                   	pop    ebp
1010c1be:	c2 04 00             	ret    0x4
1010c1c1:	68 10 db 1d 10       	push   0x101ddb10
1010c1c6:	57                   	push   edi
1010c1c7:	e8 d4 e9 ef ff       	call   0x1000aba0
1010c1cc:	83 c4 08             	add    esp,0x8
1010c1cf:	85 c0                	test   eax,eax
1010c1d1:	74 1f                	je     0x1010c1f2
1010c1d3:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010c1d6:	e8 11 34 06 00       	call   0x1016f5ec
1010c1db:	83 c4 04             	add    esp,0x4
1010c1de:	d9 9b dc 00 00 00    	fstp   DWORD PTR [ebx+0xdc]
1010c1e4:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010c1eb:	5f                   	pop    edi
1010c1ec:	5e                   	pop    esi
1010c1ed:	5b                   	pop    ebx
1010c1ee:	5d                   	pop    ebp
1010c1ef:	c2 04 00             	ret    0x4
1010c1f2:	68 20 fd 1d 10       	push   0x101dfd20
1010c1f7:	57                   	push   edi
1010c1f8:	e8 a3 e9 ef ff       	call   0x1000aba0
1010c1fd:	83 c4 08             	add    esp,0x8
1010c200:	85 c0                	test   eax,eax
1010c202:	74 1f                	je     0x1010c223
1010c204:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010c207:	e8 52 f3 05 00       	call   0x1016b55e
1010c20c:	83 c4 04             	add    esp,0x4
1010c20f:	89 83 fc 00 00 00    	mov    DWORD PTR [ebx+0xfc],eax
1010c215:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010c21c:	5f                   	pop    edi
1010c21d:	5e                   	pop    esi
1010c21e:	5b                   	pop    ebx
1010c21f:	5d                   	pop    ebp
1010c220:	c2 04 00             	ret    0x4
1010c223:	68 c0 e5 1c 10       	push   0x101ce5c0
1010c228:	57                   	push   edi
1010c229:	e8 72 e9 ef ff       	call   0x1000aba0
1010c22e:	83 c4 08             	add    esp,0x8
1010c231:	85 c0                	test   eax,eax
1010c233:	0f 85 1a 01 00 00    	jne    0x1010c353
1010c239:	68 bc fa 1b 10       	push   0x101bfabc
1010c23e:	57                   	push   edi
1010c23f:	e8 5c e9 ef ff       	call   0x1000aba0
1010c244:	83 c4 08             	add    esp,0x8
1010c247:	85 c0                	test   eax,eax
1010c249:	0f 85 04 01 00 00    	jne    0x1010c353
1010c24f:	68 3c fd 1d 10       	push   0x101dfd3c
1010c254:	57                   	push   edi
1010c255:	e8 46 e9 ef ff       	call   0x1000aba0
1010c25a:	83 c4 08             	add    esp,0x8
1010c25d:	85 c0                	test   eax,eax
1010c25f:	74 1f                	je     0x1010c280
1010c261:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010c264:	e8 83 33 06 00       	call   0x1016f5ec
1010c269:	83 c4 04             	add    esp,0x4
1010c26c:	d9 9b 08 01 00 00    	fstp   DWORD PTR [ebx+0x108]
1010c272:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010c279:	5f                   	pop    edi
1010c27a:	5e                   	pop    esi
1010c27b:	5b                   	pop    ebx
1010c27c:	5d                   	pop    ebp
1010c27d:	c2 04 00             	ret    0x4
1010c280:	68 4c fd 1d 10       	push   0x101dfd4c
1010c285:	57                   	push   edi
1010c286:	e8 15 e9 ef ff       	call   0x1000aba0
1010c28b:	83 c4 08             	add    esp,0x8
1010c28e:	85 c0                	test   eax,eax
1010c290:	74 1f                	je     0x1010c2b1
1010c292:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010c295:	e8 52 33 06 00       	call   0x1016f5ec
1010c29a:	83 c4 04             	add    esp,0x4
1010c29d:	d9 9b 0c 01 00 00    	fstp   DWORD PTR [ebx+0x10c]
1010c2a3:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010c2aa:	5f                   	pop    edi
1010c2ab:	5e                   	pop    esi
1010c2ac:	5b                   	pop    ebx
1010c2ad:	5d                   	pop    ebp
1010c2ae:	c2 04 00             	ret    0x4
1010c2b1:	68 5c fd 1d 10       	push   0x101dfd5c
1010c2b6:	57                   	push   edi
1010c2b7:	e8 e4 e8 ef ff       	call   0x1000aba0
1010c2bc:	83 c4 08             	add    esp,0x8
1010c2bf:	85 c0                	test   eax,eax
1010c2c1:	74 1f                	je     0x1010c2e2
1010c2c3:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010c2c6:	e8 21 33 06 00       	call   0x1016f5ec
1010c2cb:	83 c4 04             	add    esp,0x4
1010c2ce:	d9 9b 10 01 00 00    	fstp   DWORD PTR [ebx+0x110]
1010c2d4:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010c2db:	5f                   	pop    edi
1010c2dc:	5e                   	pop    esi
1010c2dd:	5b                   	pop    ebx
1010c2de:	5d                   	pop    ebp
1010c2df:	c2 04 00             	ret    0x4
1010c2e2:	68 6c fd 1d 10       	push   0x101dfd6c
1010c2e7:	57                   	push   edi
1010c2e8:	e8 b3 e8 ef ff       	call   0x1000aba0
1010c2ed:	83 c4 08             	add    esp,0x8
1010c2f0:	85 c0                	test   eax,eax
1010c2f2:	74 1f                	je     0x1010c313
1010c2f4:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010c2f7:	e8 f0 32 06 00       	call   0x1016f5ec
1010c2fc:	83 c4 04             	add    esp,0x4
1010c2ff:	d9 9b 14 01 00 00    	fstp   DWORD PTR [ebx+0x114]
1010c305:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010c30c:	5f                   	pop    edi
1010c30d:	5e                   	pop    esi
1010c30e:	5b                   	pop    ebx
1010c30f:	5d                   	pop    ebp
1010c310:	c2 04 00             	ret    0x4
1010c313:	68 7c fd 1d 10       	push   0x101dfd7c
1010c318:	57                   	push   edi
1010c319:	e8 82 e8 ef ff       	call   0x1000aba0
1010c31e:	83 c4 08             	add    esp,0x8
1010c321:	85 c0                	test   eax,eax
1010c323:	74 1f                	je     0x1010c344
1010c325:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010c328:	e8 bf 32 06 00       	call   0x1016f5ec
1010c32d:	83 c4 04             	add    esp,0x4
1010c330:	d9 9b 18 01 00 00    	fstp   DWORD PTR [ebx+0x118]
1010c336:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010c33d:	5f                   	pop    edi
1010c33e:	5e                   	pop    esi
1010c33f:	5b                   	pop    ebx
1010c340:	5d                   	pop    ebp
1010c341:	c2 04 00             	ret    0x4
1010c344:	56                   	push   esi
1010c345:	8b cb                	mov    ecx,ebx
1010c347:	e8 54 18 f0 ff       	call   0x1000dba0
1010c34c:	5f                   	pop    edi
1010c34d:	5e                   	pop    esi
1010c34e:	5b                   	pop    ebx
1010c34f:	5d                   	pop    ebp
1010c350:	c2 04 00             	ret    0x4
1010c353:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010c356:	e8 03 f2 05 00       	call   0x1016b55e
1010c35b:	83 c4 04             	add    esp,0x4
1010c35e:	89 83 04 01 00 00    	mov    DWORD PTR [ebx+0x104],eax
1010c364:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010c36b:	5f                   	pop    edi
1010c36c:	5e                   	pop    esi
1010c36d:	5b                   	pop    ebx
1010c36e:	5d                   	pop    ebp
1010c36f:	c2 04 00             	ret    0x4
