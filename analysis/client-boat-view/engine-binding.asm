
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1001d5a0 <.text+0x1c5a0>:
1001d5a0:	55                   	push   ebp
1001d5a1:	8b ec                	mov    ebp,esp
1001d5a3:	83 7d 0c 07          	cmp    DWORD PTR [ebp+0xc],0x7
1001d5a7:	b9 65 00 00 00       	mov    ecx,0x65
1001d5ac:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1001d5af:	56                   	push   esi
1001d5b0:	57                   	push   edi
1001d5b1:	8b f0                	mov    esi,eax
1001d5b3:	bf 08 26 1b 10       	mov    edi,0x101b2608
1001d5b8:	f3 a5                	rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
1001d5ba:	74 06                	je     0x1001d5c2
1001d5bc:	5f                   	pop    edi
1001d5bd:	33 c0                	xor    eax,eax
1001d5bf:	5e                   	pop    esi
1001d5c0:	5d                   	pop    ebp
1001d5c1:	c3                   	ret
1001d5c2:	8b f0                	mov    esi,eax
1001d5c4:	b9 65 00 00 00       	mov    ecx,0x65
1001d5c9:	bf 08 26 1b 10       	mov    edi,0x101b2608
1001d5ce:	f3 a5                	rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
1001d5d0:	e8 fb 09 03 00       	call   0x1004dfd0
1001d5d5:	5f                   	pop    edi
1001d5d6:	b8 01 00 00 00       	mov    eax,0x1
1001d5db:	5e                   	pop    esi
1001d5dc:	5d                   	pop    ebp
1001d5dd:	c3                   	ret
