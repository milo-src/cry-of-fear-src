
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008bd20 <.text+0x8ad20>:
1008bd20:	55                   	push   ebp
1008bd21:	8b ec                	mov    ebp,esp
1008bd23:	51                   	push   ecx
1008bd24:	53                   	push   ebx
1008bd25:	56                   	push   esi
1008bd26:	8b f1                	mov    esi,ecx
1008bd28:	57                   	push   edi
1008bd29:	8b 46 44             	mov    eax,DWORD PTR [esi+0x44]
1008bd2c:	8b 88 d4 00 00 00    	mov    ecx,DWORD PTR [eax+0xd4]
1008bd32:	83 f9 04             	cmp    ecx,0x4
1008bd35:	7f 6c                	jg     0x1008bda3
1008bd37:	8b b8 d8 00 00 00    	mov    edi,DWORD PTR [eax+0xd8]
1008bd3d:	33 db                	xor    ebx,ebx
1008bd3f:	83 c7 28             	add    edi,0x28
1008bd42:	85 c9                	test   ecx,ecx
1008bd44:	7e 46                	jle    0x1008bd8c
1008bd46:	33 c9                	xor    ecx,ecx
1008bd48:	03 f8                	add    edi,eax
1008bd4a:	89 4d fc             	mov    DWORD PTR [ebp-0x4],ecx
1008bd4d:	0f 1f 00             	nop    DWORD PTR [eax]
1008bd50:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1008bd53:	05 60 0b 00 00       	add    eax,0xb60
1008bd58:	03 c1                	add    eax,ecx
1008bd5a:	50                   	push   eax
1008bd5b:	8b 47 fc             	mov    eax,DWORD PTR [edi-0x4]
1008bd5e:	8d 04 40             	lea    eax,[eax+eax*2]
1008bd61:	c1 e0 04             	shl    eax,0x4
1008bd64:	03 86 ac 40 00 00    	add    eax,DWORD PTR [esi+0x40ac]
1008bd6a:	50                   	push   eax
1008bd6b:	57                   	push   edi
1008bd6c:	e8 1f 5a 00 00       	call   0x10091790
1008bd71:	8b 46 44             	mov    eax,DWORD PTR [esi+0x44]
1008bd74:	43                   	inc    ebx
1008bd75:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1008bd78:	83 c4 0c             	add    esp,0xc
1008bd7b:	83 c1 0c             	add    ecx,0xc
1008bd7e:	83 c7 58             	add    edi,0x58
1008bd81:	89 4d fc             	mov    DWORD PTR [ebp-0x4],ecx
1008bd84:	3b 98 d4 00 00 00    	cmp    ebx,DWORD PTR [eax+0xd4]
1008bd8a:	7c c4                	jl     0x1008bd50
1008bd8c:	ff 15 98 26 1b 10    	call   DWORD PTR ds:0x101b2698
1008bd92:	5f                   	pop    edi
1008bd93:	5e                   	pop    esi
1008bd94:	5b                   	pop    ebx
1008bd95:	83 f8 01             	cmp    eax,0x1
1008bd98:	7e 05                	jle    0x1008bd9f
1008bd9a:	e8 c1 94 fd ff       	call   0x10065260
1008bd9f:	8b e5                	mov    esp,ebp
1008bda1:	5d                   	pop    ebp
1008bda2:	c3                   	ret
1008bda3:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1008bda6:	ff b0 94 0b 00 00    	push   DWORD PTR [eax+0xb94]
1008bdac:	68 b8 16 15 10       	push   0x101516b8
1008bdb1:	ff 15 ac 26 1b 10    	call   DWORD PTR ds:0x101b26ac
1008bdb7:	83 c4 08             	add    esp,0x8
1008bdba:	6a ff                	push   0xffffffff
1008bdbc:	e8 13 43 06 00       	call   0x100f00d4
