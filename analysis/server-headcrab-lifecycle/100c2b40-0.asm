
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c2b40 <.text+0xc1b40>:
100c2b40:	56                   	push   esi
100c2b41:	8b f1                	mov    esi,ecx
100c2b43:	57                   	push   edi
100c2b44:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100c2b47:	8b b8 0c 02 00 00    	mov    edi,DWORD PTR [eax+0x20c]
100c2b4d:	8b 06                	mov    eax,DWORD PTR [esi]
100c2b4f:	ff 90 48 02 00 00    	call   DWORD PTR [eax+0x248]
100c2b55:	50                   	push   eax
100c2b56:	8b 06                	mov    eax,DWORD PTR [esi]
100c2b58:	6a 00                	push   0x0
100c2b5a:	51                   	push   ecx
100c2b5b:	8b ce                	mov    ecx,esi
100c2b5d:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
100c2b64:	8b 80 4c 02 00 00    	mov    eax,DWORD PTR [eax+0x24c]
100c2b6a:	ff d0                	call   eax
100c2b6c:	51                   	push   ecx
100c2b6d:	d9 1c 24             	fstp   DWORD PTR [esp]
100c2b70:	6a 00                	push   0x0
100c2b72:	6a 00                	push   0x0
100c2b74:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100c2b7a:	83 c4 08             	add    esp,0x8
100c2b7d:	8b 04 85 68 77 21 10 	mov    eax,DWORD PTR [eax*4+0x10217768]
100c2b84:	50                   	push   eax
100c2b85:	6a 02                	push   0x2
100c2b87:	57                   	push   edi
100c2b88:	e8 63 9e 03 00       	call   0x100fc9f0
100c2b8d:	83 c4 1c             	add    esp,0x1c
100c2b90:	5f                   	pop    edi
100c2b91:	5e                   	pop    esi
100c2b92:	c3                   	ret
