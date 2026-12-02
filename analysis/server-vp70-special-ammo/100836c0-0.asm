
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100836c0 <.text+0x826c0>:
100836c0:	55                   	push   ebp
100836c1:	8b ec                	mov    ebp,esp
100836c3:	56                   	push   esi
100836c4:	8b f1                	mov    esi,ecx
100836c6:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100836cc:	85 c9                	test   ecx,ecx
100836ce:	74 5c                	je     0x1008372c
100836d0:	8b 01                	mov    eax,DWORD PTR [ecx]
100836d2:	ff 50 20             	call   DWORD PTR [eax+0x20]
100836d5:	85 c0                	test   eax,eax
100836d7:	74 53                	je     0x1008372c
100836d9:	6a 00                	push   0x0
100836db:	6a 36                	push   0x36
100836dd:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
100836e0:	68 64 df 1a 10       	push   0x101adf64
100836e5:	6a 12                	push   0x12
100836e7:	8b 01                	mov    eax,DWORD PTR [ecx]
100836e9:	ff 90 94 00 00 00    	call   DWORD PTR [eax+0x94]
100836ef:	83 f8 ff             	cmp    eax,0xffffffff
100836f2:	74 41                	je     0x10083735
100836f4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100836f7:	6a 64                	push   0x64
100836f9:	6a 00                	push   0x0
100836fb:	83 ec 08             	sub    esp,0x8
100836fe:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10083705:	3f 
10083706:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1008370d:	68 3c b5 1a 10       	push   0x101ab53c
10083712:	6a 03                	push   0x3
10083714:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1008371a:	e8 d1 92 07 00       	call   0x100fc9f0
1008371f:	83 c4 1c             	add    esp,0x1c
10083722:	b8 01 00 00 00       	mov    eax,0x1
10083727:	5e                   	pop    esi
10083728:	5d                   	pop    ebp
10083729:	c2 04 00             	ret    0x4
1008372c:	6a 00                	push   0x0
1008372e:	68 b4 00 00 00       	push   0xb4
10083733:	eb a8                	jmp    0x100836dd
10083735:	33 c0                	xor    eax,eax
10083737:	5e                   	pop    esi
10083738:	5d                   	pop    ebp
10083739:	c2 04 00             	ret    0x4
