
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f2d40 <.text+0xf1d40>:
100f2d40:	56                   	push   esi
100f2d41:	8b f1                	mov    esi,ecx
100f2d43:	83 be 14 28 00 00 00 	cmp    DWORD PTR [esi+0x2814],0x0
100f2d4a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100f2d4d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100f2d53:	6a 00                	push   0x0
100f2d55:	ff 35 28 66 22 10    	push   DWORD PTR ds:0x10226628
100f2d5b:	6a 01                	push   0x1
100f2d5d:	75 23                	jne    0x100f2d82
100f2d5f:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100f2d65:	6a 00                	push   0x0
100f2d67:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100f2d6d:	68 ff 00 00 00       	push   0xff
100f2d72:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100f2d78:	83 c4 18             	add    esp,0x18
100f2d7b:	5e                   	pop    esi
100f2d7c:	ff 25 04 30 22 10    	jmp    DWORD PTR ds:0x10223004
100f2d82:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100f2d88:	6a 01                	push   0x1
100f2d8a:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100f2d90:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100f2d96:	83 c4 14             	add    esp,0x14
100f2d99:	85 c9                	test   ecx,ecx
100f2d9b:	74 3e                	je     0x100f2ddb
100f2d9d:	8b 01                	mov    eax,DWORD PTR [ecx]
100f2d9f:	ff 50 20             	call   DWORD PTR [eax+0x20]
100f2da2:	85 c0                	test   eax,eax
100f2da4:	74 35                	je     0x100f2ddb
100f2da6:	8d 8e 98 26 00 00    	lea    ecx,[esi+0x2698]
100f2dac:	e8 cf 49 f2 ff       	call   0x10017780
100f2db1:	85 c0                	test   eax,eax
100f2db3:	74 26                	je     0x100f2ddb
100f2db5:	8d 8e 98 26 00 00    	lea    ecx,[esi+0x2698]
100f2dbb:	e8 e0 49 f2 ff       	call   0x100177a0
100f2dc0:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100f2dc3:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100f2dc9:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100f2dcf:	50                   	push   eax
100f2dd0:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100f2dd6:	83 c4 08             	add    esp,0x8
100f2dd9:	eb 0e                	jmp    0x100f2de9
100f2ddb:	68 ff 00 00 00       	push   0xff
100f2de0:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100f2de6:	83 c4 04             	add    esp,0x4
100f2de9:	5e                   	pop    esi
100f2dea:	ff 25 04 30 22 10    	jmp    DWORD PTR ds:0x10223004
