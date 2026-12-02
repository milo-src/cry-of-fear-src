
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010c380 <.text+0x10b380>:
1010c380:	55                   	push   ebp
1010c381:	8b ec                	mov    ebp,esp
1010c383:	56                   	push   esi
1010c384:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1010c387:	ba 54 03 1e 10       	mov    edx,0x101e0354
1010c38c:	57                   	push   edi
1010c38d:	8b f9                	mov    edi,ecx
1010c38f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010c392:	8a 08                	mov    cl,BYTE PTR [eax]
1010c394:	3a 0a                	cmp    cl,BYTE PTR [edx]
1010c396:	75 1a                	jne    0x1010c3b2
1010c398:	84 c9                	test   cl,cl
1010c39a:	74 12                	je     0x1010c3ae
1010c39c:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1010c39f:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
1010c3a2:	75 0e                	jne    0x1010c3b2
1010c3a4:	83 c0 02             	add    eax,0x2
1010c3a7:	83 c2 02             	add    edx,0x2
1010c3aa:	84 c9                	test   cl,cl
1010c3ac:	75 e4                	jne    0x1010c392
1010c3ae:	33 c0                	xor    eax,eax
1010c3b0:	eb 05                	jmp    0x1010c3b7
1010c3b2:	1b c0                	sbb    eax,eax
1010c3b4:	83 c8 01             	or     eax,0x1
1010c3b7:	85 c0                	test   eax,eax
1010c3b9:	75 24                	jne    0x1010c3df
1010c3bb:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010c3be:	e8 29 32 06 00       	call   0x1016f5ec
1010c3c3:	dc 35 10 47 1a 10    	fdiv   QWORD PTR ds:0x101a4710
1010c3c9:	83 c4 04             	add    esp,0x4
1010c3cc:	d9 9f dc 00 00 00    	fstp   DWORD PTR [edi+0xdc]
1010c3d2:	5f                   	pop    edi
1010c3d3:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010c3da:	5e                   	pop    esi
1010c3db:	5d                   	pop    ebp
1010c3dc:	c2 04 00             	ret    0x4
1010c3df:	56                   	push   esi
1010c3e0:	8b cf                	mov    ecx,edi
1010c3e2:	e8 b9 17 f0 ff       	call   0x1000dba0
1010c3e7:	5f                   	pop    edi
1010c3e8:	5e                   	pop    esi
1010c3e9:	5d                   	pop    ebp
1010c3ea:	c2 04 00             	ret    0x4
