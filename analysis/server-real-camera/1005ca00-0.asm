
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005ca00 <.text+0x5ba00>:
1005ca00:	56                   	push   esi
1005ca01:	8b f1                	mov    esi,ecx
1005ca03:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005ca06:	83 b8 d0 01 00 00 00 	cmp    DWORD PTR [eax+0x1d0],0x0
1005ca0d:	75 19                	jne    0x1005ca28
1005ca0f:	6a 00                	push   0x0
1005ca11:	6a 00                	push   0x0
1005ca13:	6a 00                	push   0x0
1005ca15:	6a 00                	push   0x0
1005ca17:	68 0c 4b 1b 10       	push   0x101b4b0c
1005ca1c:	6a 04                	push   0x4
1005ca1e:	e8 3d b5 0b 00       	call   0x10117f60
1005ca23:	83 c4 18             	add    esp,0x18
1005ca26:	5e                   	pop    esi
1005ca27:	c3                   	ret
1005ca28:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
1005ca2e:	85 c9                	test   ecx,ecx
1005ca30:	75 15                	jne    0x1005ca47
1005ca32:	51                   	push   ecx
1005ca33:	51                   	push   ecx
1005ca34:	51                   	push   ecx
1005ca35:	51                   	push   ecx
1005ca36:	68 3c 4b 1b 10       	push   0x101b4b3c
1005ca3b:	6a 04                	push   0x4
1005ca3d:	e8 1e b5 0b 00       	call   0x10117f60
1005ca42:	83 c4 18             	add    esp,0x18
1005ca45:	5e                   	pop    esi
1005ca46:	c3                   	ret
1005ca47:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005ca4c:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1005ca52:	03 c1                	add    eax,ecx
1005ca54:	8b ce                	mov    ecx,esi
1005ca56:	50                   	push   eax
1005ca57:	e8 34 fe ff ff       	call   0x1005c890
1005ca5c:	68 30 21 1a 10       	push   0x101a2130
1005ca61:	6a 00                	push   0x0
1005ca63:	e8 f8 b9 0b 00       	call   0x10118460
1005ca68:	83 c4 08             	add    esp,0x8
1005ca6b:	85 c0                	test   eax,eax
1005ca6d:	74 06                	je     0x1005ca75
1005ca6f:	89 b0 10 25 00 00    	mov    DWORD PTR [eax+0x2510],esi
1005ca75:	5e                   	pop    esi
1005ca76:	c3                   	ret
