
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10115a60 <.text+0x114a60>:
10115a60:	55                   	push   ebp
10115a61:	8b ec                	mov    ebp,esp
10115a63:	56                   	push   esi
10115a64:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10115a67:	57                   	push   edi
10115a68:	8b f9                	mov    edi,ecx
10115a6a:	85 f6                	test   esi,esi
10115a6c:	74 0e                	je     0x10115a7c
10115a6e:	8b 06                	mov    eax,DWORD PTR [esi]
10115a70:	8b ce                	mov    ecx,esi
10115a72:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
10115a78:	85 c0                	test   eax,eax
10115a7a:	75 24                	jne    0x10115aa0
10115a7c:	6a 01                	push   0x1
10115a7e:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
10115a84:	83 c4 04             	add    esp,0x4
10115a87:	85 c0                	test   eax,eax
10115a89:	75 12                	jne    0x10115a9d
10115a8b:	50                   	push   eax
10115a8c:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
10115a92:	83 c4 04             	add    esp,0x4
10115a95:	85 c0                	test   eax,eax
10115a97:	75 04                	jne    0x10115a9d
10115a99:	33 f6                	xor    esi,esi
10115a9b:	eb 03                	jmp    0x10115aa0
10115a9d:	8b 70 7c             	mov    esi,DWORD PTR [eax+0x7c]
10115aa0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10115aa3:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10115aa9:	6a 00                	push   0x0
10115aab:	ff 35 40 65 22 10    	push   DWORD PTR ds:0x10226540
10115ab1:	6a 01                	push   0x1
10115ab3:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10115ab9:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10115abc:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
10115ac2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10115ac7:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10115acd:	51                   	push   ecx
10115ace:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10115ad4:	83 c4 14             	add    esp,0x14
10115ad7:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10115add:	5f                   	pop    edi
10115ade:	5e                   	pop    esi
10115adf:	5d                   	pop    ebp
10115ae0:	c2 10 00             	ret    0x10
