
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007ceb0 <.text+0x7beb0>:
1007ceb0:	56                   	push   esi
1007ceb1:	8b f1                	mov    esi,ecx
1007ceb3:	57                   	push   edi
1007ceb4:	51                   	push   ecx
1007ceb5:	c7 04 24 00 00 e0 40 	mov    DWORD PTR [esp],0x40e00000
1007cebc:	8b 06                	mov    eax,DWORD PTR [esi]
1007cebe:	c7 46 78 20 d0 07 10 	mov    DWORD PTR [esi+0x78],0x1007d020
1007cec5:	ff 50 08             	call   DWORD PTR [eax+0x8]
1007cec8:	8d 8e dc 00 00 00    	lea    ecx,[esi+0xdc]
1007cece:	e8 cd a8 f9 ff       	call   0x100177a0
1007ced3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007ced6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007cedc:	6a 00                	push   0x0
1007cede:	ff 35 2c 66 22 10    	push   DWORD PTR ds:0x1022662c
1007cee4:	6a 01                	push   0x1
1007cee6:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1007ceec:	6a 03                	push   0x3
1007ceee:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1007cef4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007cef7:	8b 90 d8 01 00 00    	mov    edx,DWORD PTR [eax+0x1d8]
1007cefd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007cf02:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
1007cf08:	52                   	push   edx
1007cf09:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1007cf0f:	83 c4 18             	add    esp,0x18
1007cf12:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1007cf18:	8d 8e dc 00 00 00    	lea    ecx,[esi+0xdc]
1007cf1e:	e8 5d a8 f9 ff       	call   0x10017780
1007cf23:	85 c0                	test   eax,eax
1007cf25:	74 39                	je     0x1007cf60
1007cf27:	8d 8e dc 00 00 00    	lea    ecx,[esi+0xdc]
1007cf2d:	e8 6e a8 f9 ff       	call   0x100177a0
1007cf32:	6a 64                	push   0x64
1007cf34:	6a 00                	push   0x0
1007cf36:	83 ec 08             	sub    esp,0x8
1007cf39:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007cf3c:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1007cf43:	3f 
1007cf44:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007cf4b:	68 bc c5 1b 10       	push   0x101bc5bc
1007cf50:	6a 00                	push   0x0
1007cf52:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007cf58:	e8 93 fa 07 00       	call   0x100fc9f0
1007cf5d:	83 c4 1c             	add    esp,0x1c
1007cf60:	5f                   	pop    edi
1007cf61:	5e                   	pop    esi
1007cf62:	c3                   	ret
