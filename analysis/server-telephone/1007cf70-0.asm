
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007cf70 <.text+0x7bf70>:
1007cf70:	55                   	push   ebp
1007cf71:	8b ec                	mov    ebp,esp
1007cf73:	56                   	push   esi
1007cf74:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1007cf77:	57                   	push   edi
1007cf78:	8b f9                	mov    edi,ecx
1007cf7a:	85 f6                	test   esi,esi
1007cf7c:	0f 84 98 00 00 00    	je     0x1007d01a
1007cf82:	8b 06                	mov    eax,DWORD PTR [esi]
1007cf84:	8b ce                	mov    ecx,esi
1007cf86:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1007cf8c:	85 c0                	test   eax,eax
1007cf8e:	0f 84 86 00 00 00    	je     0x1007d01a
1007cf94:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1007cf97:	f3 0f 10 80 64 01 00 	movss  xmm0,DWORD PTR [eax+0x164]
1007cf9e:	00 
1007cf9f:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
1007cfa6:	9f                   	lahf
1007cfa7:	f6 c4 44             	test   ah,0x44
1007cfaa:	7a 6e                	jp     0x1007d01a
1007cfac:	ff 76 04             	push   DWORD PTR [esi+0x4]
1007cfaf:	e8 2c 56 f9 ff       	call   0x100125e0
1007cfb4:	8b f0                	mov    esi,eax
1007cfb6:	83 c4 04             	add    esp,0x4
1007cfb9:	85 f6                	test   esi,esi
1007cfbb:	74 5d                	je     0x1007d01a
1007cfbd:	57                   	push   edi
1007cfbe:	8d 8e 68 03 00 00    	lea    ecx,[esi+0x368]
1007cfc4:	e8 77 a7 f9 ff       	call   0x10017740
1007cfc9:	56                   	push   esi
1007cfca:	8d 8f dc 00 00 00    	lea    ecx,[edi+0xdc]
1007cfd0:	e8 6b a7 f9 ff       	call   0x10017740
1007cfd5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007cfd8:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007cfde:	6a 00                	push   0x0
1007cfe0:	ff 35 2c 66 22 10    	push   DWORD PTR ds:0x1022662c
1007cfe6:	6a 01                	push   0x1
1007cfe8:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1007cfee:	6a 01                	push   0x1
1007cff0:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1007cff6:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1007cff9:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
1007cfff:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007d004:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1007d00a:	51                   	push   ecx
1007d00b:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1007d011:	83 c4 18             	add    esp,0x18
1007d014:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1007d01a:	5f                   	pop    edi
1007d01b:	5e                   	pop    esi
1007d01c:	5d                   	pop    ebp
1007d01d:	c2 10 00             	ret    0x10
