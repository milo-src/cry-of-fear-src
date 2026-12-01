
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f2e10 <.text+0xf1e10>:
100f2e10:	55                   	push   ebp
100f2e11:	8b ec                	mov    ebp,esp
100f2e13:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100f2e16:	56                   	push   esi
100f2e17:	8b f1                	mov    esi,ecx
100f2e19:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100f2e1c:	89 86 24 06 00 00    	mov    DWORD PTR [esi+0x624],eax
100f2e22:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100f2e28:	6a 00                	push   0x0
100f2e2a:	ff 35 0c 66 22 10    	push   DWORD PTR ds:0x1022660c
100f2e30:	6a 01                	push   0x1
100f2e32:	85 c0                	test   eax,eax
100f2e34:	75 3f                	jne    0x100f2e75
100f2e36:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100f2e3c:	68 f4 9a 1a 10       	push   0x101a9af4
100f2e41:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100f2e47:	6a 00                	push   0x0
100f2e49:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100f2e4f:	6a ff                	push   0xffffffff
100f2e51:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100f2e57:	6a ff                	push   0xffffffff
100f2e59:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100f2e5f:	6a ff                	push   0xffffffff
100f2e61:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100f2e67:	83 c4 24             	add    esp,0x24
100f2e6a:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100f2e70:	5e                   	pop    esi
100f2e71:	5d                   	pop    ebp
100f2e72:	c2 04 00             	ret    0x4
100f2e75:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100f2e7b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100f2e80:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100f2e86:	03 86 24 06 00 00    	add    eax,DWORD PTR [esi+0x624]
100f2e8c:	50                   	push   eax
100f2e8d:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100f2e93:	ff 35 a0 19 21 10    	push   DWORD PTR ds:0x102119a0
100f2e99:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100f2e9f:	ff b6 70 1e 00 00    	push   DWORD PTR [esi+0x1e70]
100f2ea5:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100f2eab:	ff b6 74 1e 00 00    	push   DWORD PTR [esi+0x1e74]
100f2eb1:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100f2eb7:	83 c4 20             	add    esp,0x20
100f2eba:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100f2ec0:	5e                   	pop    esi
100f2ec1:	5d                   	pop    ebp
100f2ec2:	c2 04 00             	ret    0x4
