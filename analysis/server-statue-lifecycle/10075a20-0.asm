
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10075a20 <.text+0x74a20>:
10075a20:	55                   	push   ebp
10075a21:	8b ec                	mov    ebp,esp
10075a23:	56                   	push   esi
10075a24:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10075a27:	57                   	push   edi
10075a28:	8b f9                	mov    edi,ecx
10075a2a:	8b ce                	mov    ecx,esi
10075a2c:	8b 06                	mov    eax,DWORD PTR [esi]
10075a2e:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
10075a34:	85 c0                	test   eax,eax
10075a36:	74 5d                	je     0x10075a95
10075a38:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10075a3b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10075a41:	6a 00                	push   0x0
10075a43:	ff 35 c8 65 22 10    	push   DWORD PTR ds:0x102265c8
10075a49:	6a 01                	push   0x1
10075a4b:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10075a51:	6a 00                	push   0x0
10075a53:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10075a59:	68 60 a8 1b 10       	push   0x101ba860
10075a5e:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10075a64:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10075a6a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10075a6d:	83 c4 14             	add    esp,0x14
10075a70:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
10075a76:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10075a7b:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10075a82:	6a 03                	push   0x3
10075a84:	57                   	push   edi
10075a85:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10075a8b:	57                   	push   edi
10075a8c:	51                   	push   ecx
10075a8d:	e8 5e c5 08 00       	call   0x10101ff0
10075a92:	83 c4 14             	add    esp,0x14
10075a95:	5f                   	pop    edi
10075a96:	5e                   	pop    esi
10075a97:	5d                   	pop    ebp
10075a98:	c2 10 00             	ret    0x10
