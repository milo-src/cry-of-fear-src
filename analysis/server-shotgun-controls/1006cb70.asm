
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1006cb70 <.text+0x6bb70>:
1006cb70:	56                   	push   esi
1006cb71:	8b f1                	mov    esi,ecx
1006cb73:	81 be e4 01 00 00 66 	cmp    DWORD PTR [esi+0x1e4],0xfffffd66
1006cb7a:	fd ff ff 
1006cb7d:	75 0a                	jne    0x1006cb89
1006cb7f:	c7 86 e4 01 00 00 00 	mov    DWORD PTR [esi+0x1e4],0x0
1006cb86:	00 00 00 
1006cb89:	33 c0                	xor    eax,eax
1006cb8b:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1006cb92:	00 00 00 
1006cb95:	81 be 40 01 00 00 9a 	cmp    DWORD PTR [esi+0x140],0x29a
1006cb9c:	02 00 00 
1006cb9f:	0f 94 c0             	sete   al
1006cba2:	89 86 40 01 00 00    	mov    DWORD PTR [esi+0x140],eax
1006cba8:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1006cbae:	85 c9                	test   ecx,ecx
1006cbb0:	74 27                	je     0x1006cbd9
1006cbb2:	8b 01                	mov    eax,DWORD PTR [ecx]
1006cbb4:	ff 50 20             	call   DWORD PTR [eax+0x20]
1006cbb7:	85 c0                	test   eax,eax
1006cbb9:	74 1e                	je     0x1006cbd9
1006cbbb:	6a 00                	push   0x0
1006cbbd:	6a 01                	push   0x1
1006cbbf:	68 20 78 1b 10       	push   0x101b7820
1006cbc4:	6a 06                	push   0x6
1006cbc6:	68 00 91 1b 10       	push   0x101b9100
1006cbcb:	68 d8 90 1b 10       	push   0x101b90d8
1006cbd0:	8b ce                	mov    ecx,esi
1006cbd2:	e8 c9 f5 0a 00       	call   0x1011c1a0
1006cbd7:	5e                   	pop    esi
1006cbd8:	c3                   	ret
1006cbd9:	6a 00                	push   0x0
1006cbdb:	6a 01                	push   0x1
1006cbdd:	68 20 78 1b 10       	push   0x101b7820
1006cbe2:	6a 06                	push   0x6
1006cbe4:	68 f4 9a 1a 10       	push   0x101a9af4
1006cbe9:	68 d8 90 1b 10       	push   0x101b90d8
1006cbee:	8b ce                	mov    ecx,esi
1006cbf0:	e8 ab f5 0a 00       	call   0x1011c1a0
1006cbf5:	5e                   	pop    esi
1006cbf6:	c3                   	ret
