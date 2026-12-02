
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10025af0 <.text+0x24af0>:
10025af0:	56                   	push   esi
10025af1:	68 ac b3 1a 10       	push   0x101ab3ac
10025af6:	8b f1                	mov    esi,ecx
10025af8:	e8 93 0e 0f 00       	call   0x10116990
10025afd:	68 5c b3 1a 10       	push   0x101ab35c
10025b02:	e8 89 0e 0f 00       	call   0x10116990
10025b07:	68 f4 9a 1a 10       	push   0x101a9af4
10025b0c:	e8 7f 0e 0f 00       	call   0x10116990
10025b11:	68 d0 b3 1a 10       	push   0x101ab3d0
10025b16:	e8 15 0f 0f 00       	call   0x10116a30
10025b1b:	68 f0 b3 1a 10       	push   0x101ab3f0
10025b20:	e8 0b 0f 0f 00       	call   0x10116a30
10025b25:	8b 86 6c 01 00 00    	mov    eax,DWORD PTR [esi+0x16c]
10025b2b:	83 c4 14             	add    esp,0x14
10025b2e:	85 c0                	test   eax,eax
10025b30:	74 09                	je     0x10025b3b
10025b32:	50                   	push   eax
10025b33:	e8 08 0e 0f 00       	call   0x10116940
10025b38:	83 c4 04             	add    esp,0x4
10025b3b:	8b 86 70 01 00 00    	mov    eax,DWORD PTR [esi+0x170]
10025b41:	5e                   	pop    esi
10025b42:	85 c0                	test   eax,eax
10025b44:	74 09                	je     0x10025b4f
10025b46:	50                   	push   eax
10025b47:	e8 f4 0d 0f 00       	call   0x10116940
10025b4c:	83 c4 04             	add    esp,0x4
10025b4f:	68 10 b4 1a 10       	push   0x101ab410
10025b54:	e8 d7 0e 0f 00       	call   0x10116a30
10025b59:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
10025b5f:	83 c4 04             	add    esp,0x4
10025b62:	85 c9                	test   ecx,ecx
10025b64:	74 14                	je     0x10025b7a
10025b66:	8b 01                	mov    eax,DWORD PTR [ecx]
10025b68:	ff 50 20             	call   DWORD PTR [eax+0x20]
10025b6b:	85 c0                	test   eax,eax
10025b6d:	74 0b                	je     0x10025b7a
10025b6f:	68 34 b4 1a 10       	push   0x101ab434
10025b74:	e8 17 0e 0f 00       	call   0x10116990
10025b79:	59                   	pop    ecx
10025b7a:	c3                   	ret
