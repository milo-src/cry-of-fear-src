
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a42c0 <.text+0xa32c0>:
100a42c0:	55                   	push   ebp
100a42c1:	8b ec                	mov    ebp,esp
100a42c3:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
100a42c7:	56                   	push   esi
100a42c8:	8b f1                	mov    esi,ecx
100a42ca:	0f 84 c6 00 00 00    	je     0x100a4396
100a42d0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a42d5:	57                   	push   edi
100a42d6:	bf 01 00 00 00       	mov    edi,0x1
100a42db:	39 b8 90 00 00 00    	cmp    DWORD PTR [eax+0x90],edi
100a42e1:	0f 8c ae 00 00 00    	jl     0x100a4395
100a42e7:	57                   	push   edi
100a42e8:	e8 93 53 07 00       	call   0x10119680
100a42ed:	8b c8                	mov    ecx,eax
100a42ef:	83 c4 04             	add    esp,0x4
100a42f2:	85 c9                	test   ecx,ecx
100a42f4:	0f 84 89 00 00 00    	je     0x100a4383
100a42fa:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a42fd:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
100a4304:	74 0a                	je     0x100a4310
100a4306:	83 89 b4 05 00 00 01 	or     DWORD PTR [ecx+0x5b4],0x1
100a430d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a4310:	f6 80 a4 01 00 00 02 	test   BYTE PTR [eax+0x1a4],0x2
100a4317:	74 0a                	je     0x100a4323
100a4319:	83 89 b4 05 00 00 02 	or     DWORD PTR [ecx+0x5b4],0x2
100a4320:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a4323:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
100a432a:	74 0a                	je     0x100a4336
100a432c:	83 89 b4 05 00 00 04 	or     DWORD PTR [ecx+0x5b4],0x4
100a4333:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a4336:	f6 80 a4 01 00 00 08 	test   BYTE PTR [eax+0x1a4],0x8
100a433d:	74 0a                	je     0x100a4349
100a433f:	83 89 b4 05 00 00 08 	or     DWORD PTR [ecx+0x5b4],0x8
100a4346:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a4349:	f6 80 a4 01 00 00 10 	test   BYTE PTR [eax+0x1a4],0x10
100a4350:	74 0a                	je     0x100a435c
100a4352:	83 89 b4 05 00 00 10 	or     DWORD PTR [ecx+0x5b4],0x10
100a4359:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a435c:	f6 80 a4 01 00 00 20 	test   BYTE PTR [eax+0x1a4],0x20
100a4363:	74 07                	je     0x100a436c
100a4365:	83 89 b4 05 00 00 20 	or     DWORD PTR [ecx+0x5b4],0x20
100a436c:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100a436f:	6a 01                	push   0x1
100a4371:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x0
100a4378:	00 00 00 
100a437b:	8b 01                	mov    eax,DWORD PTR [ecx]
100a437d:	ff 71 04             	push   DWORD PTR [ecx+0x4]
100a4380:	ff 50 6c             	call   DWORD PTR [eax+0x6c]
100a4383:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a4388:	47                   	inc    edi
100a4389:	3b b8 90 00 00 00    	cmp    edi,DWORD PTR [eax+0x90]
100a438f:	0f 8e 52 ff ff ff    	jle    0x100a42e7
100a4395:	5f                   	pop    edi
100a4396:	5e                   	pop    esi
100a4397:	5d                   	pop    ebp
100a4398:	c2 10 00             	ret    0x10
