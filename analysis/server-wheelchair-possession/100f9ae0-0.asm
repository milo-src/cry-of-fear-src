
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f9ae0 <.text+0xf8ae0>:
100f9ae0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100f9ae5:	56                   	push   esi
100f9ae6:	8b f1                	mov    esi,ecx
100f9ae8:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100f9aec:	0f 2f 86 24 1f 00 00 	comiss xmm0,DWORD PTR [esi+0x1f24]
100f9af3:	76 65                	jbe    0x100f9b5a
100f9af5:	80 be 28 1f 00 00 00 	cmp    BYTE PTR [esi+0x1f28],0x0
100f9afc:	75 5c                	jne    0x100f9b5a
100f9afe:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100f9b04:	85 c9                	test   ecx,ecx
100f9b06:	74 52                	je     0x100f9b5a
100f9b08:	8b 01                	mov    eax,DWORD PTR [ecx]
100f9b0a:	ff 50 20             	call   DWORD PTR [eax+0x20]
100f9b0d:	85 c0                	test   eax,eax
100f9b0f:	75 49                	jne    0x100f9b5a
100f9b11:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100f9b14:	c6 86 28 1f 00 00 01 	mov    BYTE PTR [esi+0x1f28],0x1
100f9b1b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100f9b21:	6a 00                	push   0x0
100f9b23:	ff 35 80 65 22 10    	push   DWORD PTR ds:0x10226580
100f9b29:	6a 01                	push   0x1
100f9b2b:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100f9b31:	6a 23                	push   0x23
100f9b33:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100f9b39:	83 c4 14             	add    esp,0x14
100f9b3c:	f6 86 b4 05 00 00 10 	test   BYTE PTR [esi+0x5b4],0x10
100f9b43:	75 04                	jne    0x100f9b49
100f9b45:	6a 00                	push   0x0
100f9b47:	eb 02                	jmp    0x100f9b4b
100f9b49:	6a 01                	push   0x1
100f9b4b:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100f9b51:	83 c4 04             	add    esp,0x4
100f9b54:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100f9b5a:	8b 06                	mov    eax,DWORD PTR [esi]
100f9b5c:	51                   	push   ecx
100f9b5d:	8b ce                	mov    ecx,esi
100f9b5f:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100f9b66:	ff 50 08             	call   DWORD PTR [eax+0x8]
100f9b69:	5e                   	pop    esi
100f9b6a:	c3                   	ret
