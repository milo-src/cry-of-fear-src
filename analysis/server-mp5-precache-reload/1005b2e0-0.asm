
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005b2e0 <.text+0x5a2e0>:
1005b2e0:	56                   	push   esi
1005b2e1:	68 e4 44 1b 10       	push   0x101b44e4
1005b2e6:	8b f1                	mov    esi,ecx
1005b2e8:	e8 a3 b6 0b 00       	call   0x10116990
1005b2ed:	68 90 44 1b 10       	push   0x101b4490
1005b2f2:	e8 99 b6 0b 00       	call   0x10116990
1005b2f7:	68 f4 9a 1a 10       	push   0x101a9af4
1005b2fc:	e8 8f b6 0b 00       	call   0x10116990
1005b301:	8b 86 6c 01 00 00    	mov    eax,DWORD PTR [esi+0x16c]
1005b307:	83 c4 0c             	add    esp,0xc
1005b30a:	85 c0                	test   eax,eax
1005b30c:	74 09                	je     0x1005b317
1005b30e:	50                   	push   eax
1005b30f:	e8 2c b6 0b 00       	call   0x10116940
1005b314:	83 c4 04             	add    esp,0x4
1005b317:	8b 86 70 01 00 00    	mov    eax,DWORD PTR [esi+0x170]
1005b31d:	85 c0                	test   eax,eax
1005b31f:	74 09                	je     0x1005b32a
1005b321:	50                   	push   eax
1005b322:	e8 19 b6 0b 00       	call   0x10116940
1005b327:	83 c4 04             	add    esp,0x4
1005b32a:	68 28 b5 1a 10       	push   0x101ab528
1005b32f:	e8 5c b6 0b 00       	call   0x10116990
1005b334:	68 10 ec 1a 10       	push   0x101aec10
1005b339:	89 86 f8 01 00 00    	mov    DWORD PTR [esi+0x1f8],eax
1005b33f:	e8 4c b6 0b 00       	call   0x10116990
1005b344:	68 3c b5 1a 10       	push   0x101ab53c
1005b349:	e8 e2 b6 0b 00       	call   0x10116a30
1005b34e:	68 04 45 1b 10       	push   0x101b4504
1005b353:	e8 d8 b6 0b 00       	call   0x10116a30
1005b358:	68 28 45 1b 10       	push   0x101b4528
1005b35d:	e8 ce b6 0b 00       	call   0x10116a30
1005b362:	68 4c 45 1b 10       	push   0x101b454c
1005b367:	e8 c4 b6 0b 00       	call   0x10116a30
1005b36c:	68 68 45 1b 10       	push   0x101b4568
1005b371:	e8 ba b6 0b 00       	call   0x10116a30
1005b376:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1005b37c:	83 c4 1c             	add    esp,0x1c
1005b37f:	85 c9                	test   ecx,ecx
1005b381:	74 16                	je     0x1005b399
1005b383:	8b 01                	mov    eax,DWORD PTR [ecx]
1005b385:	ff 50 20             	call   DWORD PTR [eax+0x20]
1005b388:	85 c0                	test   eax,eax
1005b38a:	74 0d                	je     0x1005b399
1005b38c:	68 84 45 1b 10       	push   0x101b4584
1005b391:	e8 fa b5 0b 00       	call   0x10116990
1005b396:	83 c4 04             	add    esp,0x4
1005b399:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005b39e:	ba a8 45 1b 10       	mov    edx,0x101b45a8
1005b3a3:	b9 c8 45 1b 10       	mov    ecx,0x101b45c8
1005b3a8:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
1005b3ae:	89 96 a8 01 00 00    	mov    DWORD PTR [esi+0x1a8],edx
1005b3b4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005b3b9:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1005b3bf:	89 8e ac 01 00 00    	mov    DWORD PTR [esi+0x1ac],ecx
1005b3c5:	85 d2                	test   edx,edx
1005b3c7:	74 1c                	je     0x1005b3e5
1005b3c9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005b3ce:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1005b3d4:	03 c2                	add    eax,edx
1005b3d6:	50                   	push   eax
1005b3d7:	e8 54 b6 0b 00       	call   0x10116a30
1005b3dc:	8b 8e ac 01 00 00    	mov    ecx,DWORD PTR [esi+0x1ac]
1005b3e2:	83 c4 04             	add    esp,0x4
1005b3e5:	5e                   	pop    esi
1005b3e6:	85 c9                	test   ecx,ecx
1005b3e8:	74 14                	je     0x1005b3fe
1005b3ea:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005b3ef:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1005b3f5:	03 c1                	add    eax,ecx
1005b3f7:	50                   	push   eax
1005b3f8:	e8 33 b6 0b 00       	call   0x10116a30
1005b3fd:	59                   	pop    ecx
1005b3fe:	c3                   	ret
