
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011a180 <.text+0x119180>:
1011a180:	55                   	push   ebp
1011a181:	8b ec                	mov    ebp,esp
1011a183:	56                   	push   esi
1011a184:	8b 75 0c             	mov    esi,DWORD PTR [ebp+0xc]
1011a187:	85 f6                	test   esi,esi
1011a189:	74 3b                	je     0x1011a1c6
1011a18b:	8b 06                	mov    eax,DWORD PTR [esi]
1011a18d:	8b ce                	mov    ecx,esi
1011a18f:	ff 90 d4 00 00 00    	call   DWORD PTR [eax+0xd4]
1011a195:	85 c0                	test   eax,eax
1011a197:	74 2d                	je     0x1011a1c6
1011a199:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1011a19c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1011a1a2:	6a 00                	push   0x0
1011a1a4:	ff 35 8c 64 22 10    	push   DWORD PTR ds:0x1022648c
1011a1aa:	6a 01                	push   0x1
1011a1ac:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1011a1b2:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1011a1b5:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1011a1bb:	83 c4 14             	add    esp,0x14
1011a1be:	5e                   	pop    esi
1011a1bf:	5d                   	pop    ebp
1011a1c0:	ff 25 04 30 22 10    	jmp    DWORD PTR ds:0x10223004
1011a1c6:	5e                   	pop    esi
1011a1c7:	5d                   	pop    ebp
1011a1c8:	c3                   	ret
