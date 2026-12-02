
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010ec60 <.text+0x10dc60>:
1010ec60:	55                   	push   ebp
1010ec61:	8b ec                	mov    ebp,esp
1010ec63:	56                   	push   esi
1010ec64:	8b f1                	mov    esi,ecx
1010ec66:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1010ec69:	85 c9                	test   ecx,ecx
1010ec6b:	0f 84 bb 00 00 00    	je     0x1010ed2c
1010ec71:	8b 01                	mov    eax,DWORD PTR [ecx]
1010ec73:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1010ec79:	85 c0                	test   eax,eax
1010ec7b:	0f 84 ab 00 00 00    	je     0x1010ed2c
1010ec81:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010ec84:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
1010ec8b:	0f 85 9b 00 00 00    	jne    0x1010ed2c
1010ec91:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
1010ec97:	85 c9                	test   ecx,ecx
1010ec99:	0f 84 8d 00 00 00    	je     0x1010ed2c
1010ec9f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010eca4:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010ecaa:	03 c1                	add    eax,ecx
1010ecac:	50                   	push   eax
1010ecad:	6a 00                	push   0x0
1010ecaf:	e8 dc 98 00 00       	call   0x10118590
1010ecb4:	83 c4 08             	add    esp,0x8
1010ecb7:	85 c0                	test   eax,eax
1010ecb9:	74 1c                	je     0x1010ecd7
1010ecbb:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
1010ecbe:	6a 00                	push   0x0
1010ecc0:	8d 41 50             	lea    eax,[ecx+0x50]
1010ecc3:	50                   	push   eax
1010ecc4:	8d 41 08             	lea    eax,[ecx+0x8]
1010ecc7:	50                   	push   eax
1010ecc8:	68 e4 21 1a 10       	push   0x101a21e4
1010eccd:	e8 7e 8c f0 ff       	call   0x10017950
1010ecd2:	83 c4 10             	add    esp,0x10
1010ecd5:	eb 10                	jmp    0x1010ece7
1010ecd7:	68 64 4e 1e 10       	push   0x101e4e64
1010ecdc:	6a 04                	push   0x4
1010ecde:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010ece4:	83 c4 08             	add    esp,0x8
1010ece7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010ecea:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
1010ecf0:	85 c9                	test   ecx,ecx
1010ecf2:	74 22                	je     0x1010ed16
1010ecf4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010ecf9:	51                   	push   ecx
1010ecfa:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1010ed01:	6a 03                	push   0x3
1010ed03:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010ed09:	56                   	push   esi
1010ed0a:	03 c1                	add    eax,ecx
1010ed0c:	56                   	push   esi
1010ed0d:	50                   	push   eax
1010ed0e:	e8 dd 32 ff ff       	call   0x10101ff0
1010ed13:	83 c4 14             	add    esp,0x14
1010ed16:	56                   	push   esi
1010ed17:	e8 e4 ab 00 00       	call   0x10119900
1010ed1c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010ed1f:	83 c4 04             	add    esp,0x4
1010ed22:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
1010ed29:	00 00 00 
1010ed2c:	5e                   	pop    esi
1010ed2d:	5d                   	pop    ebp
1010ed2e:	c2 04 00             	ret    0x4
