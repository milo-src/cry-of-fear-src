
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f9140 <.text+0xf8140>:
100f9140:	55                   	push   ebp
100f9141:	8b ec                	mov    ebp,esp
100f9143:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100f9146:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100f914c:	6a 00                	push   0x0
100f914e:	ff 35 ac 65 22 10    	push   DWORD PTR ds:0x102265ac
100f9154:	6a 01                	push   0x1
100f9156:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100f915c:	80 7d 08 00          	cmp    BYTE PTR [ebp+0x8],0x0
100f9160:	74 28                	je     0x100f918a
100f9162:	6a 01                	push   0x1
100f9164:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100f916a:	f3 0f 10 45 0c       	movss  xmm0,DWORD PTR [ebp+0xc]
100f916f:	83 c4 10             	add    esp,0x10
100f9172:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100f9177:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100f917d:	83 c4 04             	add    esp,0x4
100f9180:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100f9186:	5d                   	pop    ebp
100f9187:	c2 08 00             	ret    0x8
100f918a:	6a 00                	push   0x0
100f918c:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100f9192:	83 c4 10             	add    esp,0x10
100f9195:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100f919c:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100f91a2:	83 c4 04             	add    esp,0x4
100f91a5:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100f91ab:	5d                   	pop    ebp
100f91ac:	c2 08 00             	ret    0x8
