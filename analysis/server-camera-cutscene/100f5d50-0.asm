
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f5d50 <.text+0xf4d50>:
100f5d50:	56                   	push   esi
100f5d51:	8b f1                	mov    esi,ecx
100f5d53:	57                   	push   edi
100f5d54:	8d 8e 90 03 00 00    	lea    ecx,[esi+0x390]
100f5d5a:	e8 21 1a f2 ff       	call   0x10017780
100f5d5f:	85 c0                	test   eax,eax
100f5d61:	74 3a                	je     0x100f5d9d
100f5d63:	8d 8e 90 03 00 00    	lea    ecx,[esi+0x390]
100f5d69:	e8 32 1a f2 ff       	call   0x100177a0
100f5d6e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100f5d71:	50                   	push   eax
100f5d72:	e8 89 2a f2 ff       	call   0x10018800
100f5d77:	83 c4 04             	add    esp,0x4
100f5d7a:	8b c8                	mov    ecx,eax
100f5d7c:	e8 7f 04 f9 ff       	call   0x10086200
100f5d81:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100f5d84:	68 f4 e9 1b 10       	push   0x101be9f4
100f5d89:	68 94 1d 1a 10       	push   0x101a1d94
100f5d8e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100f5d94:	ff 15 28 31 22 10    	call   DWORD PTR ds:0x10223128
100f5d9a:	83 c4 0c             	add    esp,0xc
100f5d9d:	5f                   	pop    edi
100f5d9e:	5e                   	pop    esi
100f5d9f:	c3                   	ret
