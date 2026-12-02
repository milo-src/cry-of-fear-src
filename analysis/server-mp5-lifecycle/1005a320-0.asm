
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005a320 <.text+0x59320>:
1005a320:	55                   	push   ebp
1005a321:	8b ec                	mov    ebp,esp
1005a323:	56                   	push   esi
1005a324:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1005a327:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1005a32a:	85 f6                	test   esi,esi
1005a32c:	75 13                	jne    0x1005a341
1005a32e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1005a334:	85 c0                	test   eax,eax
1005a336:	74 06                	je     0x1005a33e
1005a338:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1005a33e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1005a341:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1005a347:	85 c9                	test   ecx,ecx
1005a349:	74 07                	je     0x1005a352
1005a34b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1005a34e:	85 c0                	test   eax,eax
1005a350:	75 27                	jne    0x1005a379
1005a352:	68 fc 01 00 00       	push   0x1fc
1005a357:	51                   	push   ecx
1005a358:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1005a35e:	83 c4 08             	add    esp,0x8
1005a361:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1005a364:	85 c0                	test   eax,eax
1005a366:	74 0c                	je     0x1005a374
1005a368:	c7 00 88 42 1b 10    	mov    DWORD PTR [eax],0x101b4288
1005a36e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1005a371:	5e                   	pop    esi
1005a372:	5d                   	pop    ebp
1005a373:	c3                   	ret
1005a374:	33 c0                	xor    eax,eax
1005a376:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1005a379:	5e                   	pop    esi
1005a37a:	5d                   	pop    ebp
1005a37b:	c3                   	ret
