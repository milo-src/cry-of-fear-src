
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008d958 <.text+0x8c958>:
1008d958:	a1 c0 2b 54 10       	mov    eax,ds:0x10542bc0
1008d95d:	85 c0                	test   eax,eax
1008d95f:	0f 84 3d 01 00 00    	je     0x1008daa2
1008d965:	8b 4f 30             	mov    ecx,DWORD PTR [edi+0x30]
1008d968:	3b c8                	cmp    ecx,eax
1008d96a:	0f 85 32 01 00 00    	jne    0x1008daa2
1008d970:	f3 0f 10 81 60 0b 00 	movss  xmm0,DWORD PTR [ecx+0xb60]
1008d977:	00 
1008d978:	f3 0f 11 05 24 03 55 	movss  DWORD PTR ds:0x10550324,xmm0
1008d97f:	10 
1008d980:	8b 47 30             	mov    eax,DWORD PTR [edi+0x30]
1008d983:	f3 0f 10 80 64 0b 00 	movss  xmm0,DWORD PTR [eax+0xb64]
1008d98a:	00 
1008d98b:	f3 0f 11 05 28 03 55 	movss  DWORD PTR ds:0x10550328,xmm0
1008d992:	10 
1008d993:	8b 47 30             	mov    eax,DWORD PTR [edi+0x30]
1008d996:	f3 0f 10 80 68 0b 00 	movss  xmm0,DWORD PTR [eax+0xb68]
1008d99d:	00 
1008d99e:	f3 0f 11 05 2c 03 55 	movss  DWORD PTR ds:0x1055032c,xmm0
1008d9a5:	10 
1008d9a6:	8b 47 30             	mov    eax,DWORD PTR [edi+0x30]
1008d9a9:	f3 0f 10 80 6c 0b 00 	movss  xmm0,DWORD PTR [eax+0xb6c]
1008d9b0:	00 
1008d9b1:	f3 0f 5c 80 60 0b 00 	subss  xmm0,DWORD PTR [eax+0xb60]
1008d9b8:	00 
1008d9b9:	f3 0f 11 85 08 f4 ff 	movss  DWORD PTR [ebp-0xbf8],xmm0
1008d9c0:	ff 
1008d9c1:	f3 0f 10 80 70 0b 00 	movss  xmm0,DWORD PTR [eax+0xb70]
1008d9c8:	00 
1008d9c9:	f3 0f 5c 80 64 0b 00 	subss  xmm0,DWORD PTR [eax+0xb64]
1008d9d0:	00 
1008d9d1:	f3 0f 11 85 0c f4 ff 	movss  DWORD PTR [ebp-0xbf4],xmm0
1008d9d8:	ff 
1008d9d9:	f3 0f 10 80 74 0b 00 	movss  xmm0,DWORD PTR [eax+0xb74]
1008d9e0:	00 
1008d9e1:	f3 0f 5c 80 68 0b 00 	subss  xmm0,DWORD PTR [eax+0xb68]
1008d9e8:	00 
1008d9e9:	8d 85 08 f4 ff ff    	lea    eax,[ebp-0xbf8]
1008d9ef:	50                   	push   eax
1008d9f0:	50                   	push   eax
1008d9f1:	f3 0f 11 85 10 f4 ff 	movss  DWORD PTR [ebp-0xbf0],xmm0
1008d9f8:	ff 
1008d9f9:	e8 e2 6b 00 00       	call   0x100945e0
1008d9fe:	f3 0f 10 85 08 f4 ff 	movss  xmm0,DWORD PTR [ebp-0xbf8]
1008da05:	ff 
1008da06:	0f 57 05 30 e4 13 10 	xorps  xmm0,XMMWORD PTR ds:0x1013e430
1008da0d:	8b 85 10 f4 ff ff    	mov    eax,DWORD PTR [ebp-0xbf0]
1008da13:	f3 0f 11 85 08 f4 ff 	movss  DWORD PTR [ebp-0xbf8],xmm0
1008da1a:	ff 
1008da1b:	f3 0f 7e 85 08 f4 ff 	movq   xmm0,QWORD PTR [ebp-0xbf8]
1008da22:	ff 
1008da23:	a3 44 03 55 10       	mov    ds:0x10550344,eax
1008da28:	66 0f d6 05 3c 03 55 	movq   QWORD PTR ds:0x1055033c,xmm0
1008da2f:	10 
1008da30:	8b 47 30             	mov    eax,DWORD PTR [edi+0x30]
1008da33:	f3 0f 10 80 84 0b 00 	movss  xmm0,DWORD PTR [eax+0xb84]
1008da3a:	00 
1008da3b:	f3 0f 5c 80 60 0b 00 	subss  xmm0,DWORD PTR [eax+0xb60]
1008da42:	00 
1008da43:	f3 0f 11 85 f8 f3 ff 	movss  DWORD PTR [ebp-0xc08],xmm0
1008da4a:	ff 
1008da4b:	f3 0f 10 80 88 0b 00 	movss  xmm0,DWORD PTR [eax+0xb88]
1008da52:	00 
1008da53:	f3 0f 5c 80 64 0b 00 	subss  xmm0,DWORD PTR [eax+0xb64]
1008da5a:	00 
1008da5b:	f3 0f 11 85 fc f3 ff 	movss  DWORD PTR [ebp-0xc04],xmm0
1008da62:	ff 
1008da63:	f3 0f 10 80 8c 0b 00 	movss  xmm0,DWORD PTR [eax+0xb8c]
1008da6a:	00 
1008da6b:	f3 0f 5c 80 68 0b 00 	subss  xmm0,DWORD PTR [eax+0xb68]
1008da72:	00 
1008da73:	8d 85 f8 f3 ff ff    	lea    eax,[ebp-0xc08]
1008da79:	50                   	push   eax
1008da7a:	50                   	push   eax
1008da7b:	f3 0f 11 85 00 f4 ff 	movss  DWORD PTR [ebp-0xc00],xmm0
1008da82:	ff 
1008da83:	e8 58 6b 00 00       	call   0x100945e0
1008da88:	f3 0f 10 85 f8 f3 ff 	movss  xmm0,DWORD PTR [ebp-0xc08]
1008da8f:	ff 
1008da90:	83 c4 10             	add    esp,0x10
1008da93:	f3 0f 11 05 44 03 55 	movss  DWORD PTR ds:0x10550344,xmm0
1008da9a:	10 
1008da9b:	c6 05 b3 2b 54 10 01 	mov    BYTE PTR ds:0x10542bb3,0x1
