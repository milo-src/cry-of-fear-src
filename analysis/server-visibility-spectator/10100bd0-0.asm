
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10100ae0 <.text+0xffae0>:
10100ae0:	57                   	push   edi
10100ae1:	8b f9                	mov    edi,ecx
10100ae3:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10100ae6:	8b 80 88 01 00 00    	mov    eax,DWORD PTR [eax+0x188]
10100aec:	83 e8 01             	sub    eax,0x1
10100aef:	74 1f                	je     0x10100b10
10100af1:	68 d4 ef 1d 10       	push   0x101defd4
10100af6:	6a 01                	push   0x1
10100af8:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10100afe:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10100b01:	83 c4 08             	add    esp,0x8
10100b04:	c7 80 88 01 00 00 00 	mov    DWORD PTR [eax+0x188],0x0
10100b0b:	00 00 00 
10100b0e:	5f                   	pop    edi
10100b0f:	c3                   	ret
10100b10:	56                   	push   esi
10100b11:	8b 35 74 0d 23 10    	mov    esi,DWORD PTR ds:0x10230d74
10100b17:	85 f6                	test   esi,esi
10100b19:	74 05                	je     0x10100b20
10100b1b:	8b 76 7c             	mov    esi,DWORD PTR [esi+0x7c]
10100b1e:	eb 02                	jmp    0x10100b22
10100b20:	33 f6                	xor    esi,esi
10100b22:	68 38 b5 1d 10       	push   0x101db538
10100b27:	56                   	push   esi
10100b28:	e8 33 79 01 00       	call   0x10118460
10100b2d:	83 c4 08             	add    esp,0x8
10100b30:	3b c6                	cmp    eax,esi
10100b32:	74 16                	je     0x10100b4a
10100b34:	85 c0                	test   eax,eax
10100b36:	75 32                	jne    0x10100b6a
10100b38:	68 38 b5 1d 10       	push   0x101db538
10100b3d:	50                   	push   eax
10100b3e:	e8 1d 79 01 00       	call   0x10118460
10100b43:	83 c4 08             	add    esp,0x8
10100b46:	3b c6                	cmp    eax,esi
10100b48:	75 ea                	jne    0x10100b34
10100b4a:	68 b4 ef 1d 10       	push   0x101defb4
10100b4f:	6a 01                	push   0x1
10100b51:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10100b57:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10100b5a:	83 c4 08             	add    esp,0x8
10100b5d:	5e                   	pop    esi
10100b5e:	c7 80 88 01 00 00 00 	mov    DWORD PTR [eax+0x188],0x0
10100b65:	00 00 00 
10100b68:	5f                   	pop    edi
10100b69:	c3                   	ret
10100b6a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10100b6d:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
10100b73:	a3 74 0d 23 10       	mov    ds:0x10230d74,eax
10100b78:	05 88 00 00 00       	add    eax,0x88
10100b7d:	50                   	push   eax
10100b7e:	57                   	push   edi
10100b7f:	e8 5c 94 01 00       	call   0x10119fe0
10100b84:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10100b87:	83 c4 08             	add    esp,0x8
10100b8a:	a1 74 0d 23 10       	mov    eax,ds:0x10230d74
10100b8f:	5e                   	pop    esi
10100b90:	f3 0f 7e 80 d0 00 00 	movq   xmm0,QWORD PTR [eax+0xd0]
10100b97:	00 
10100b98:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
10100b9d:	8b 80 d8 00 00 00    	mov    eax,DWORD PTR [eax+0xd8]
10100ba3:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
10100ba6:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10100ba9:	c7 80 a0 00 00 00 00 	mov    DWORD PTR [eax+0xa0],0x0
10100bb0:	00 00 00 
10100bb3:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10100bb6:	5f                   	pop    edi
10100bb7:	c7 80 88 01 00 00 00 	mov    DWORD PTR [eax+0x188],0x0
10100bbe:	00 00 00 
10100bc1:	c3                   	ret
