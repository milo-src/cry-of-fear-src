
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ae060 <.text+0xad060>:
100ae060:	55                   	push   ebp
100ae061:	8b ec                	mov    ebp,esp
100ae063:	56                   	push   esi
100ae064:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100ae067:	57                   	push   edi
100ae068:	8b f9                	mov    edi,ecx
100ae06a:	85 f6                	test   esi,esi
100ae06c:	74 66                	je     0x100ae0d4
100ae06e:	8b 06                	mov    eax,DWORD PTR [esi]
100ae070:	8b ce                	mov    ecx,esi
100ae072:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100ae078:	85 c0                	test   eax,eax
100ae07a:	74 58                	je     0x100ae0d4
100ae07c:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ae07f:	f7 80 a4 01 00 00 00 	test   DWORD PTR [eax+0x1a4],0x200
100ae086:	02 00 00 
100ae089:	75 75                	jne    0x100ae100
100ae08b:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100ae08e:	f3 0f 10 41 20       	movss  xmm0,DWORD PTR [ecx+0x20]
100ae093:	0f 2e 05 34 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f34
100ae09a:	9f                   	lahf
100ae09b:	f6 c4 44             	test   ah,0x44
100ae09e:	7a 24                	jp     0x100ae0c4
100ae0a0:	f3 0f 10 41 24       	movss  xmm0,DWORD PTR [ecx+0x24]
100ae0a5:	0f 2e 05 38 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f38
100ae0ac:	9f                   	lahf
100ae0ad:	f6 c4 44             	test   ah,0x44
100ae0b0:	7a 12                	jp     0x100ae0c4
100ae0b2:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
100ae0b7:	0f 2e 05 3c 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f3c
100ae0be:	9f                   	lahf
100ae0bf:	f6 c4 44             	test   ah,0x44
100ae0c2:	7b 3c                	jnp    0x100ae100
100ae0c4:	6a 00                	push   0x0
100ae0c6:	56                   	push   esi
100ae0c7:	8b cf                	mov    ecx,edi
100ae0c9:	e8 82 f0 ff ff       	call   0x100ad150
100ae0ce:	5f                   	pop    edi
100ae0cf:	5e                   	pop    esi
100ae0d0:	5d                   	pop    ebp
100ae0d1:	c2 10 00             	ret    0x10
100ae0d4:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ae0d7:	f6 80 a4 01 00 00 80 	test   BYTE PTR [eax+0x1a4],0x80
100ae0de:	74 20                	je     0x100ae100
100ae0e0:	8b 87 80 00 00 00    	mov    eax,DWORD PTR [edi+0x80]
100ae0e6:	85 c0                	test   eax,eax
100ae0e8:	74 16                	je     0x100ae100
100ae0ea:	f3 0f 10 45 14       	movss  xmm0,DWORD PTR [ebp+0x14]
100ae0ef:	51                   	push   ecx
100ae0f0:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ae0f5:	8b cf                	mov    ecx,edi
100ae0f7:	ff 75 10             	push   DWORD PTR [ebp+0x10]
100ae0fa:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
100ae0fd:	56                   	push   esi
100ae0fe:	ff d0                	call   eax
100ae100:	5f                   	pop    edi
100ae101:	5e                   	pop    esi
100ae102:	5d                   	pop    ebp
100ae103:	c2 10 00             	ret    0x10
