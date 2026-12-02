
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b5ea0 <.text+0xb4ea0>:
100b5ea0:	56                   	push   esi
100b5ea1:	68 30 21 1a 10       	push   0x101a2130
100b5ea6:	6a 00                	push   0x0
100b5ea8:	e8 b3 25 06 00       	call   0x10118460
100b5ead:	8b f0                	mov    esi,eax
100b5eaf:	83 c4 08             	add    esp,0x8
100b5eb2:	85 f6                	test   esi,esi
100b5eb4:	0f 84 8e 00 00 00    	je     0x100b5f48
100b5eba:	6a 00                	push   0x0
100b5ebc:	ff 76 04             	push   DWORD PTR [esi+0x4]
100b5ebf:	e8 1c c7 f5 ff       	call   0x100125e0
100b5ec4:	83 c4 04             	add    esp,0x4
100b5ec7:	8d 88 50 23 00 00    	lea    ecx,[eax+0x2350]
100b5ecd:	e8 6e 18 f6 ff       	call   0x10017740
100b5ed2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b5ed5:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100b5edb:	50                   	push   eax
100b5edc:	50                   	push   eax
100b5edd:	e8 9e 12 06 00       	call   0x10117180
100b5ee2:	83 c4 08             	add    esp,0x8
100b5ee5:	6a 01                	push   0x1
100b5ee7:	ff 76 04             	push   DWORD PTR [esi+0x4]
100b5eea:	e8 f1 c6 f5 ff       	call   0x100125e0
100b5eef:	83 c4 04             	add    esp,0x4
100b5ef2:	8b c8                	mov    ecx,eax
100b5ef4:	e8 f7 90 02 00       	call   0x100deff0
100b5ef9:	ff 76 04             	push   DWORD PTR [esi+0x4]
100b5efc:	e8 df c6 f5 ff       	call   0x100125e0
100b5f01:	83 a0 00 25 00 00 f7 	and    DWORD PTR [eax+0x2500],0xfffffff7
100b5f08:	ff 76 04             	push   DWORD PTR [esi+0x4]
100b5f0b:	e8 d0 c6 f5 ff       	call   0x100125e0
100b5f10:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100b5f13:	81 a0 a8 01 00 00 7f 	and    DWORD PTR [eax+0x1a8],0xffffff7f
100b5f1a:	ff ff ff 
100b5f1d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b5f20:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100b5f26:	6a 00                	push   0x0
100b5f28:	ff 35 d0 65 22 10    	push   DWORD PTR ds:0x102265d0
100b5f2e:	6a 01                	push   0x1
100b5f30:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100b5f36:	6a 00                	push   0x0
100b5f38:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100b5f3e:	83 c4 1c             	add    esp,0x1c
100b5f41:	5e                   	pop    esi
100b5f42:	ff 25 04 30 22 10    	jmp    DWORD PTR ds:0x10223004
100b5f48:	5e                   	pop    esi
100b5f49:	c3                   	ret
