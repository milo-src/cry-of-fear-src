
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f0aa0 <.text+0xefaa0>:
100f0aa0:	55                   	push   ebp
100f0aa1:	8b ec                	mov    ebp,esp
100f0aa3:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
100f0aa6:	57                   	push   edi
100f0aa7:	8b f9                	mov    edi,ecx
100f0aa9:	8d 42 ff             	lea    eax,[edx-0x1]
100f0aac:	83 f8 0f             	cmp    eax,0xf
100f0aaf:	0f 87 da 00 00 00    	ja     0x100f0b8f
100f0ab5:	53                   	push   ebx
100f0ab6:	56                   	push   esi
100f0ab7:	8d 34 d2             	lea    esi,[edx+edx*8]
100f0aba:	c1 e6 05             	shl    esi,0x5
100f0abd:	03 f7                	add    esi,edi
100f0abf:	8d 9e c8 06 00 00    	lea    ebx,[esi+0x6c8]
100f0ac5:	8b c3                	mov    eax,ebx
100f0ac7:	8d 50 01             	lea    edx,[eax+0x1]
100f0aca:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
100f0ad0:	8a 08                	mov    cl,BYTE PTR [eax]
100f0ad2:	40                   	inc    eax
100f0ad3:	84 c9                	test   cl,cl
100f0ad5:	75 f9                	jne    0x100f0ad0
100f0ad7:	2b c2                	sub    eax,edx
100f0ad9:	83 f8 01             	cmp    eax,0x1
100f0adc:	0f 86 ab 00 00 00    	jbe    0x100f0b8d
100f0ae2:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100f0ae5:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100f0aeb:	6a 00                	push   0x0
100f0aed:	ff 35 88 65 22 10    	push   DWORD PTR ds:0x10226588
100f0af3:	6a 01                	push   0x1
100f0af5:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100f0afb:	8d 86 88 06 00 00    	lea    eax,[esi+0x688]
100f0b01:	50                   	push   eax
100f0b02:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100f0b08:	8d 86 98 06 00 00    	lea    eax,[esi+0x698]
100f0b0e:	50                   	push   eax
100f0b0f:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100f0b15:	8d 86 a8 06 00 00    	lea    eax,[esi+0x6a8]
100f0b1b:	50                   	push   eax
100f0b1c:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100f0b22:	8d 86 b8 06 00 00    	lea    eax,[esi+0x6b8]
100f0b28:	50                   	push   eax
100f0b29:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100f0b2f:	53                   	push   ebx
100f0b30:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100f0b36:	8d 86 d8 06 00 00    	lea    eax,[esi+0x6d8]
100f0b3c:	50                   	push   eax
100f0b3d:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100f0b43:	8d 86 e8 06 00 00    	lea    eax,[esi+0x6e8]
100f0b49:	50                   	push   eax
100f0b4a:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100f0b50:	8d 86 f8 06 00 00    	lea    eax,[esi+0x6f8]
100f0b56:	50                   	push   eax
100f0b57:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100f0b5d:	8d 86 08 07 00 00    	lea    eax,[esi+0x708]
100f0b63:	50                   	push   eax
100f0b64:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100f0b6a:	8d 86 38 07 00 00    	lea    eax,[esi+0x738]
100f0b70:	50                   	push   eax
100f0b71:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100f0b77:	8d 86 78 07 00 00    	lea    eax,[esi+0x778]
100f0b7d:	50                   	push   eax
100f0b7e:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100f0b84:	83 c4 3c             	add    esp,0x3c
100f0b87:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100f0b8d:	5e                   	pop    esi
100f0b8e:	5b                   	pop    ebx
100f0b8f:	5f                   	pop    edi
100f0b90:	5d                   	pop    ebp
100f0b91:	c2 04 00             	ret    0x4
