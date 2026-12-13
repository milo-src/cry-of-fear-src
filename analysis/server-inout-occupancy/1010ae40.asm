
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010ae40 <.text+0x109e40>:
1010ae40:	55                   	push   ebp
1010ae41:	8b ec                	mov    ebp,esp
1010ae43:	56                   	push   esi
1010ae44:	57                   	push   edi
1010ae45:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1010ae48:	8b f1                	mov    esi,ecx
1010ae4a:	57                   	push   edi
1010ae4b:	ff b6 7c 01 00 00    	push   DWORD PTR [esi+0x17c]
1010ae51:	e8 0a e2 00 00       	call   0x10119060
1010ae56:	83 c4 08             	add    esp,0x8
1010ae59:	85 c0                	test   eax,eax
1010ae5b:	74 4e                	je     0x1010aeab
1010ae5d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010ae62:	51                   	push   ecx
1010ae63:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1010ae6a:	6a 01                	push   0x1
1010ae6c:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010ae72:	03 86 84 01 00 00    	add    eax,DWORD PTR [esi+0x184]
1010ae78:	56                   	push   esi
1010ae79:	57                   	push   edi
1010ae7a:	50                   	push   eax
1010ae7b:	e8 70 71 ff ff       	call   0x10101ff0
1010ae80:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010ae83:	83 c4 10             	add    esp,0x10
1010ae86:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
1010ae8c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010ae91:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1010ae98:	6a 03                	push   0x3
1010ae9a:	56                   	push   esi
1010ae9b:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1010aea1:	57                   	push   edi
1010aea2:	51                   	push   ecx
1010aea3:	e8 48 71 ff ff       	call   0x10101ff0
1010aea8:	83 c4 14             	add    esp,0x14
1010aeab:	5f                   	pop    edi
1010aeac:	5e                   	pop    esi
1010aead:	5d                   	pop    ebp
1010aeae:	c2 04 00             	ret    0x4
