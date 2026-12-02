
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e52a0 <.text+0xe42a0>:
100e52a0:	55                   	push   ebp
100e52a1:	8b ec                	mov    ebp,esp
100e52a3:	56                   	push   esi
100e52a4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100e52a7:	ba ac bf 1d 10       	mov    edx,0x101dbfac
100e52ac:	57                   	push   edi
100e52ad:	8b f9                	mov    edi,ecx
100e52af:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e52b2:	8a 08                	mov    cl,BYTE PTR [eax]
100e52b4:	3a 0a                	cmp    cl,BYTE PTR [edx]
100e52b6:	75 1a                	jne    0x100e52d2
100e52b8:	84 c9                	test   cl,cl
100e52ba:	74 12                	je     0x100e52ce
100e52bc:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
100e52bf:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
100e52c2:	75 0e                	jne    0x100e52d2
100e52c4:	83 c0 02             	add    eax,0x2
100e52c7:	83 c2 02             	add    edx,0x2
100e52ca:	84 c9                	test   cl,cl
100e52cc:	75 e4                	jne    0x100e52b2
100e52ce:	33 c0                	xor    eax,eax
100e52d0:	eb 05                	jmp    0x100e52d7
100e52d2:	1b c0                	sbb    eax,eax
100e52d4:	83 c8 01             	or     eax,0x1
100e52d7:	85 c0                	test   eax,eax
100e52d9:	75 1e                	jne    0x100e52f9
100e52db:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e52de:	e8 7b 62 08 00       	call   0x1016b55e
100e52e3:	83 c4 04             	add    esp,0x4
100e52e6:	89 87 68 03 00 00    	mov    DWORD PTR [edi+0x368],eax
100e52ec:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e52f3:	5f                   	pop    edi
100e52f4:	5e                   	pop    esi
100e52f5:	5d                   	pop    ebp
100e52f6:	c2 04 00             	ret    0x4
100e52f9:	56                   	push   esi
100e52fa:	8b cf                	mov    ecx,edi
100e52fc:	e8 6f a6 fd ff       	call   0x100bf970
100e5301:	5f                   	pop    edi
100e5302:	5e                   	pop    esi
100e5303:	5d                   	pop    ebp
100e5304:	c2 04 00             	ret    0x4
