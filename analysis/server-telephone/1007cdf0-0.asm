
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007cdf0 <.text+0x7bdf0>:
1007cdf0:	56                   	push   esi
1007cdf1:	8b f1                	mov    esi,ecx
1007cdf3:	57                   	push   edi
1007cdf4:	51                   	push   ecx
1007cdf5:	c7 04 24 00 00 e0 40 	mov    DWORD PTR [esp],0x40e00000
1007cdfc:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007cdff:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x3f800000
1007ce06:	00 80 3f 
1007ce09:	8b 06                	mov    eax,DWORD PTR [esi]
1007ce0b:	c7 46 78 90 cc 07 10 	mov    DWORD PTR [esi+0x78],0x1007cc90
1007ce12:	ff 50 08             	call   DWORD PTR [eax+0x8]
1007ce15:	8d 8e dc 00 00 00    	lea    ecx,[esi+0xdc]
1007ce1b:	e8 80 a9 f9 ff       	call   0x100177a0
1007ce20:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007ce23:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007ce29:	6a 00                	push   0x0
1007ce2b:	ff 35 2c 66 22 10    	push   DWORD PTR ds:0x1022662c
1007ce31:	6a 01                	push   0x1
1007ce33:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1007ce39:	6a 03                	push   0x3
1007ce3b:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1007ce41:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007ce46:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007ce49:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1007ce4f:	03 81 d8 01 00 00    	add    eax,DWORD PTR [ecx+0x1d8]
1007ce55:	50                   	push   eax
1007ce56:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1007ce5c:	83 c4 18             	add    esp,0x18
1007ce5f:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1007ce65:	8d 8e dc 00 00 00    	lea    ecx,[esi+0xdc]
1007ce6b:	e8 10 a9 f9 ff       	call   0x10017780
1007ce70:	85 c0                	test   eax,eax
1007ce72:	74 39                	je     0x1007cead
1007ce74:	8d 8e dc 00 00 00    	lea    ecx,[esi+0xdc]
1007ce7a:	e8 21 a9 f9 ff       	call   0x100177a0
1007ce7f:	6a 64                	push   0x64
1007ce81:	6a 00                	push   0x0
1007ce83:	83 ec 08             	sub    esp,0x8
1007ce86:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007ce89:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1007ce90:	3f 
1007ce91:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007ce98:	68 bc c5 1b 10       	push   0x101bc5bc
1007ce9d:	6a 00                	push   0x0
1007ce9f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007cea5:	e8 46 fb 07 00       	call   0x100fc9f0
1007ceaa:	83 c4 1c             	add    esp,0x1c
1007cead:	5f                   	pop    edi
1007ceae:	5e                   	pop    esi
1007ceaf:	c3                   	ret
