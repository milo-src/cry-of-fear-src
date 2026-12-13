
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007b040 <.text+0x7a040>:
1007b040:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007b045:	56                   	push   esi
1007b046:	8b f1                	mov    esi,ecx
1007b048:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1007b04f:	00 
1007b050:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
1007b053:	77 6a                	ja     0x1007b0bf
1007b055:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1007b05c:	75 61                	jne    0x1007b0bf
1007b05e:	8b 06                	mov    eax,DWORD PTR [esi]
1007b060:	6a 00                	push   0x0
1007b062:	6a 01                	push   0x1
1007b064:	6a 03                	push   0x3
1007b066:	c7 86 f8 01 00 00 00 	mov    DWORD PTR [esi+0x1f8],0x0
1007b06d:	00 00 00 
1007b070:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1007b076:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1007b07c:	6a 00                	push   0x0
1007b07e:	68 bc be 1b 10       	push   0x101bbebc
1007b083:	e8 b8 f1 06 00       	call   0x100ea240
1007b088:	8b 06                	mov    eax,DWORD PTR [esi]
1007b08a:	51                   	push   ecx
1007b08b:	8b ce                	mov    ecx,esi
1007b08d:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1007b094:	ff 50 08             	call   DWORD PTR [eax+0x8]
1007b097:	c7 46 78 b0 aa 07 10 	mov    DWORD PTR [esi+0x78],0x1007aab0
1007b09e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007b0a3:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007b0a7:	f3 0f 58 05 24 97 1a 	addss  xmm0,DWORD PTR ds:0x101a9724
1007b0ae:	10 
1007b0af:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1007b0b6:	00 
1007b0b7:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1007b0be:	00 
1007b0bf:	5e                   	pop    esi
1007b0c0:	c3                   	ret
