
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011e330 <.text+0x11d330>:
1011e330:	55                   	push   ebp
1011e331:	8b ec                	mov    ebp,esp
1011e333:	56                   	push   esi
1011e334:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1011e337:	57                   	push   edi
1011e338:	8b f9                	mov    edi,ecx
1011e33a:	85 f6                	test   esi,esi
1011e33c:	75 18                	jne    0x1011e356
1011e33e:	68 0c 67 1e 10       	push   0x101e670c
1011e343:	6a 01                	push   0x1
1011e345:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1011e34b:	83 c4 08             	add    esp,0x8
1011e34e:	5f                   	pop    edi
1011e34f:	33 c0                	xor    eax,eax
1011e351:	5e                   	pop    esi
1011e352:	5d                   	pop    ebp
1011e353:	c2 08 00             	ret    0x8
1011e356:	56                   	push   esi
1011e357:	e8 f4 fe ff ff       	call   0x1011e250
1011e35c:	83 c4 04             	add    esp,0x4
1011e35f:	83 f8 ff             	cmp    eax,0xffffffff
1011e362:	74 ea                	je     0x1011e34e
1011e364:	8b 4d 0c             	mov    ecx,DWORD PTR [ebp+0xc]
1011e367:	85 c9                	test   ecx,ecx
1011e369:	7e e3                	jle    0x1011e34e
1011e36b:	6a 00                	push   0x0
1011e36d:	50                   	push   eax
1011e36e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011e373:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011e379:	03 c6                	add    eax,esi
1011e37b:	50                   	push   eax
1011e37c:	51                   	push   ecx
1011e37d:	8b cf                	mov    ecx,edi
1011e37f:	e8 dc ee ff ff       	call   0x1011d260
1011e384:	5f                   	pop    edi
1011e385:	b8 01 00 00 00       	mov    eax,0x1
1011e38a:	5e                   	pop    esi
1011e38b:	5d                   	pop    ebp
1011e38c:	c2 08 00             	ret    0x8
