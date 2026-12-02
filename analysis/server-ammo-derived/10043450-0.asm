
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10043450 <.text+0x42450>:
10043450:	55                   	push   ebp
10043451:	8b ec                	mov    ebp,esp
10043453:	56                   	push   esi
10043454:	8b f1                	mov    esi,ecx
10043456:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1004345c:	85 c9                	test   ecx,ecx
1004345e:	74 5c                	je     0x100434bc
10043460:	8b 01                	mov    eax,DWORD PTR [ecx]
10043462:	ff 50 20             	call   DWORD PTR [eax+0x20]
10043465:	85 c0                	test   eax,eax
10043467:	74 53                	je     0x100434bc
10043469:	6a 00                	push   0x0
1004346b:	6a 1e                	push   0x1e
1004346d:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
10043470:	68 94 03 1b 10       	push   0x101b0394
10043475:	6a 0a                	push   0xa
10043477:	8b 01                	mov    eax,DWORD PTR [ecx]
10043479:	ff 90 94 00 00 00    	call   DWORD PTR [eax+0x94]
1004347f:	83 f8 ff             	cmp    eax,0xffffffff
10043482:	74 3e                	je     0x100434c2
10043484:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10043487:	6a 64                	push   0x64
10043489:	6a 00                	push   0x0
1004348b:	83 ec 08             	sub    esp,0x8
1004348e:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10043495:	3f 
10043496:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1004349d:	68 3c b5 1a 10       	push   0x101ab53c
100434a2:	6a 03                	push   0x3
100434a4:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100434aa:	e8 41 95 0b 00       	call   0x100fc9f0
100434af:	83 c4 1c             	add    esp,0x1c
100434b2:	b8 01 00 00 00       	mov    eax,0x1
100434b7:	5e                   	pop    esi
100434b8:	5d                   	pop    ebp
100434b9:	c2 04 00             	ret    0x4
100434bc:	6a 00                	push   0x0
100434be:	6a 28                	push   0x28
100434c0:	eb ab                	jmp    0x1004346d
100434c2:	33 c0                	xor    eax,eax
100434c4:	5e                   	pop    esi
100434c5:	5d                   	pop    ebp
100434c6:	c2 04 00             	ret    0x4
