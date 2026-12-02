
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a3b90 <.text+0xa2b90>:
100a3b90:	55                   	push   ebp
100a3b91:	8b ec                	mov    ebp,esp
100a3b93:	56                   	push   esi
100a3b94:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100a3b97:	57                   	push   edi
100a3b98:	8b f9                	mov    edi,ecx
100a3b9a:	85 f6                	test   esi,esi
100a3b9c:	0f 84 d5 00 00 00    	je     0x100a3c77
100a3ba2:	8b 06                	mov    eax,DWORD PTR [esi]
100a3ba4:	8b ce                	mov    ecx,esi
100a3ba6:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100a3bac:	85 c0                	test   eax,eax
100a3bae:	0f 84 c3 00 00 00    	je     0x100a3c77
100a3bb4:	ff 76 04             	push   DWORD PTR [esi+0x4]
100a3bb7:	e8 24 ea f6 ff       	call   0x100125e0
100a3bbc:	8b f0                	mov    esi,eax
100a3bbe:	83 c4 04             	add    esp,0x4
100a3bc1:	85 f6                	test   esi,esi
100a3bc3:	0f 84 ae 00 00 00    	je     0x100a3c77
100a3bc9:	57                   	push   edi
100a3bca:	8d 8e 30 06 00 00    	lea    ecx,[esi+0x630]
100a3bd0:	e8 6b 3b f7 ff       	call   0x10017740
100a3bd5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a3bd8:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a3bde:	6a 00                	push   0x0
100a3be0:	ff 35 88 65 22 10    	push   DWORD PTR ds:0x10226588
100a3be6:	6a 01                	push   0x1
100a3be8:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a3bee:	8d 87 dc 00 00 00    	lea    eax,[edi+0xdc]
100a3bf4:	50                   	push   eax
100a3bf5:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a3bfb:	8d 87 fc 00 00 00    	lea    eax,[edi+0xfc]
100a3c01:	50                   	push   eax
100a3c02:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a3c08:	8d 87 1c 01 00 00    	lea    eax,[edi+0x11c]
100a3c0e:	50                   	push   eax
100a3c0f:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a3c15:	8d 87 3c 01 00 00    	lea    eax,[edi+0x13c]
100a3c1b:	50                   	push   eax
100a3c1c:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a3c22:	8d 87 5c 01 00 00    	lea    eax,[edi+0x15c]
100a3c28:	50                   	push   eax
100a3c29:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a3c2f:	8d 87 7c 01 00 00    	lea    eax,[edi+0x17c]
100a3c35:	50                   	push   eax
100a3c36:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a3c3c:	8d 87 9c 01 00 00    	lea    eax,[edi+0x19c]
100a3c42:	50                   	push   eax
100a3c43:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a3c49:	8d 87 bc 01 00 00    	lea    eax,[edi+0x1bc]
100a3c4f:	50                   	push   eax
100a3c50:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a3c56:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a3c5b:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100a3c61:	03 87 dc 01 00 00    	add    eax,DWORD PTR [edi+0x1dc]
100a3c67:	50                   	push   eax
100a3c68:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a3c6e:	83 c4 34             	add    esp,0x34
100a3c71:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100a3c77:	5f                   	pop    edi
100a3c78:	5e                   	pop    esi
100a3c79:	5d                   	pop    ebp
100a3c7a:	c2 10 00             	ret    0x10
