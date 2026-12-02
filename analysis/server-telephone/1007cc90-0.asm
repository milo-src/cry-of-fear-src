
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007cc90 <.text+0x7bc90>:
1007cc90:	56                   	push   esi
1007cc91:	8b f1                	mov    esi,ecx
1007cc93:	57                   	push   edi
1007cc94:	8d 8e dc 00 00 00    	lea    ecx,[esi+0xdc]
1007cc9a:	e8 e1 aa f9 ff       	call   0x10017780
1007cc9f:	85 c0                	test   eax,eax
1007cca1:	74 74                	je     0x1007cd17
1007cca3:	8d 8e dc 00 00 00    	lea    ecx,[esi+0xdc]
1007cca9:	e8 f2 aa f9 ff       	call   0x100177a0
1007ccae:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007ccb1:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007ccb7:	6a 00                	push   0x0
1007ccb9:	ff 35 2c 66 22 10    	push   DWORD PTR ds:0x1022662c
1007ccbf:	6a 01                	push   0x1
1007ccc1:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1007ccc7:	6a 00                	push   0x0
1007ccc9:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1007cccf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007ccd2:	8b 90 d8 01 00 00    	mov    edx,DWORD PTR [eax+0x1d8]
1007ccd8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007ccdd:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
1007cce3:	52                   	push   edx
1007cce4:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1007ccea:	83 c4 18             	add    esp,0x18
1007cced:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1007ccf3:	6a 00                	push   0x0
1007ccf5:	8d 8e dc 00 00 00    	lea    ecx,[esi+0xdc]
1007ccfb:	e8 a0 aa f9 ff       	call   0x100177a0
1007cd00:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007cd03:	50                   	push   eax
1007cd04:	e8 d7 58 f9 ff       	call   0x100125e0
1007cd09:	83 c4 04             	add    esp,0x4
1007cd0c:	8d 88 68 03 00 00    	lea    ecx,[eax+0x368]
1007cd12:	e8 29 aa f9 ff       	call   0x10017740
1007cd17:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007cd1a:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
1007cd20:	85 c9                	test   ecx,ecx
1007cd22:	74 22                	je     0x1007cd46
1007cd24:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007cd29:	51                   	push   ecx
1007cd2a:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1007cd31:	6a 03                	push   0x3
1007cd33:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1007cd39:	56                   	push   esi
1007cd3a:	03 c1                	add    eax,ecx
1007cd3c:	56                   	push   esi
1007cd3d:	50                   	push   eax
1007cd3e:	e8 ad 52 08 00       	call   0x10101ff0
1007cd43:	83 c4 14             	add    esp,0x14
1007cd46:	5f                   	pop    edi
1007cd47:	5e                   	pop    esi
1007cd48:	c3                   	ret
