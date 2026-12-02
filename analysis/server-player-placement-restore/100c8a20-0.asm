
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c8a20 <.text+0xc7a20>:
100c8a20:	55                   	push   ebp
100c8a21:	8b ec                	mov    ebp,esp
100c8a23:	53                   	push   ebx
100c8a24:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
100c8a27:	56                   	push   esi
100c8a28:	57                   	push   edi
100c8a29:	53                   	push   ebx
100c8a2a:	8b f1                	mov    esi,ecx
100c8a2c:	e8 df 6b fe ff       	call   0x100af610
100c8a31:	8b 16                	mov    edx,DWORD PTR [esi]
100c8a33:	8b ce                	mov    ecx,esi
100c8a35:	8b f8                	mov    edi,eax
100c8a37:	ff 52 20             	call   DWORD PTR [edx+0x20]
100c8a3a:	85 c0                	test   eax,eax
100c8a3c:	74 2c                	je     0x100c8a6a
100c8a3e:	8b 8f 4c 02 00 00    	mov    ecx,DWORD PTR [edi+0x24c]
100c8a44:	85 c9                	test   ecx,ecx
100c8a46:	74 22                	je     0x100c8a6a
100c8a48:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100c8a4d:	51                   	push   ecx
100c8a4e:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100c8a55:	6a 03                	push   0x3
100c8a57:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100c8a5d:	53                   	push   ebx
100c8a5e:	03 c1                	add    eax,ecx
100c8a60:	53                   	push   ebx
100c8a61:	50                   	push   eax
100c8a62:	e8 89 95 03 00       	call   0x10101ff0
100c8a67:	83 c4 14             	add    esp,0x14
100c8a6a:	8b c7                	mov    eax,edi
100c8a6c:	5f                   	pop    edi
100c8a6d:	5e                   	pop    esi
100c8a6e:	5b                   	pop    ebx
100c8a6f:	5d                   	pop    ebp
100c8a70:	c2 04 00             	ret    0x4
