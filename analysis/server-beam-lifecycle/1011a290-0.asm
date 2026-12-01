
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011a290 <.text+0x119290>:
1011a290:	55                   	push   ebp
1011a291:	8b ec                	mov    ebp,esp
1011a293:	56                   	push   esi
1011a294:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1011a297:	6a 00                	push   0x0
1011a299:	56                   	push   esi
1011a29a:	6a 17                	push   0x17
1011a29c:	6a 04                	push   0x4
1011a29e:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1011a2a4:	6a 09                	push   0x9
1011a2a6:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1011a2ac:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
1011a2b0:	83 c4 10             	add    esp,0x10
1011a2b3:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1011a2b8:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1011a2be:	f3 0f 10 46 04       	movss  xmm0,DWORD PTR [esi+0x4]
1011a2c3:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1011a2c8:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1011a2ce:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
1011a2d3:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1011a2d8:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1011a2de:	83 c4 04             	add    esp,0x4
1011a2e1:	5e                   	pop    esi
1011a2e2:	5d                   	pop    ebp
1011a2e3:	ff 25 04 30 22 10    	jmp    DWORD PTR ds:0x10223004
