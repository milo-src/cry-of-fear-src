
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005a380 <.text+0x59380>:
1005a380:	55                   	push   ebp
1005a381:	8b ec                	mov    ebp,esp
1005a383:	56                   	push   esi
1005a384:	8b f1                	mov    esi,ecx
1005a386:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1005a38c:	85 c9                	test   ecx,ecx
1005a38e:	74 5c                	je     0x1005a3ec
1005a390:	8b 01                	mov    eax,DWORD PTR [ecx]
1005a392:	ff 50 20             	call   DWORD PTR [eax+0x20]
1005a395:	85 c0                	test   eax,eax
1005a397:	74 53                	je     0x1005a3ec
1005a399:	6a 00                	push   0x0
1005a39b:	6a 5a                	push   0x5a
1005a39d:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1005a3a0:	68 30 f5 1a 10       	push   0x101af530
1005a3a5:	6a 1e                	push   0x1e
1005a3a7:	8b 01                	mov    eax,DWORD PTR [ecx]
1005a3a9:	ff 90 94 00 00 00    	call   DWORD PTR [eax+0x94]
1005a3af:	83 f8 ff             	cmp    eax,0xffffffff
1005a3b2:	74 41                	je     0x1005a3f5
1005a3b4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005a3b7:	6a 64                	push   0x64
1005a3b9:	6a 00                	push   0x0
1005a3bb:	83 ec 08             	sub    esp,0x8
1005a3be:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1005a3c5:	3f 
1005a3c6:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1005a3cd:	68 3c b5 1a 10       	push   0x101ab53c
1005a3d2:	6a 03                	push   0x3
1005a3d4:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005a3da:	e8 11 26 0a 00       	call   0x100fc9f0
1005a3df:	83 c4 1c             	add    esp,0x1c
1005a3e2:	b8 01 00 00 00       	mov    eax,0x1
1005a3e7:	5e                   	pop    esi
1005a3e8:	5d                   	pop    ebp
1005a3e9:	c2 04 00             	ret    0x4
1005a3ec:	6a 00                	push   0x0
1005a3ee:	68 2c 01 00 00       	push   0x12c
1005a3f3:	eb a8                	jmp    0x1005a39d
1005a3f5:	33 c0                	xor    eax,eax
1005a3f7:	5e                   	pop    esi
1005a3f8:	5d                   	pop    ebp
1005a3f9:	c2 04 00             	ret    0x4
