
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

101159f0 <.text+0x1149f0>:
101159f0:	55                   	push   ebp
101159f1:	8b ec                	mov    ebp,esp
101159f3:	53                   	push   ebx
101159f4:	56                   	push   esi
101159f5:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
101159f8:	57                   	push   edi
101159f9:	8b f9                	mov    edi,ecx
101159fb:	56                   	push   esi
101159fc:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101159ff:	8b 90 cc 01 00 00    	mov    edx,DWORD PTR [eax+0x1cc]
10115a05:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10115a0a:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
10115a10:	52                   	push   edx
10115a11:	6a 00                	push   0x0
10115a13:	e8 e8 2a 00 00       	call   0x10118500
10115a18:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
10115a1e:	8b d8                	mov    ebx,eax
10115a20:	56                   	push   esi
10115a21:	8b 89 98 00 00 00    	mov    ecx,DWORD PTR [ecx+0x98]
10115a27:	03 8f ec 00 00 00    	add    ecx,DWORD PTR [edi+0xec]
10115a2d:	51                   	push   ecx
10115a2e:	6a 00                	push   0x0
10115a30:	e8 cb 2a 00 00       	call   0x10118500
10115a35:	83 c4 18             	add    esp,0x18
10115a38:	8b f0                	mov    esi,eax
10115a3a:	85 db                	test   ebx,ebx
10115a3c:	74 17                	je     0x10115a55
10115a3e:	85 f6                	test   esi,esi
10115a40:	74 13                	je     0x10115a55
10115a42:	8b 13                	mov    edx,DWORD PTR [ebx]
10115a44:	8b cb                	mov    ecx,ebx
10115a46:	ff 52 78             	call   DWORD PTR [edx+0x78]
10115a49:	85 c0                	test   eax,eax
10115a4b:	74 08                	je     0x10115a55
10115a4d:	56                   	push   esi
10115a4e:	8b c8                	mov    ecx,eax
10115a50:	e8 fb cb fa ff       	call   0x100c2650
10115a55:	5f                   	pop    edi
10115a56:	5e                   	pop    esi
10115a57:	5b                   	pop    ebx
10115a58:	5d                   	pop    ebp
10115a59:	c2 10 00             	ret    0x10
