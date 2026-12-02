
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a8d90 <.text+0xa7d90>:
100a8d90:	55                   	push   ebp
100a8d91:	8b ec                	mov    ebp,esp
100a8d93:	83 ec 18             	sub    esp,0x18
100a8d96:	56                   	push   esi
100a8d97:	8b f1                	mov    esi,ecx
100a8d99:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a8d9c:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
100a8da2:	85 c9                	test   ecx,ecx
100a8da4:	74 27                	je     0x100a8dcd
100a8da6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a8dab:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100a8db1:	03 c1                	add    eax,ecx
100a8db3:	50                   	push   eax
100a8db4:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100a8db7:	8d 45 e8             	lea    eax,[ebp-0x18]
100a8dba:	56                   	push   esi
100a8dbb:	50                   	push   eax
100a8dbc:	e8 4f f3 00 00       	call   0x100b8110
100a8dc1:	83 c4 10             	add    esp,0x10
100a8dc4:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
100a8dc8:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
100a8dcb:	eb 08                	jmp    0x100a8dd5
100a8dcd:	f3 0f 7e 40 08       	movq   xmm0,QWORD PTR [eax+0x8]
100a8dd2:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
100a8dd5:	6a 00                	push   0x0
100a8dd7:	6a 00                	push   0x0
100a8dd9:	6a 17                	push   0x17
100a8ddb:	6a 00                	push   0x0
100a8ddd:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100a8de0:	66 0f d6 45 f4       	movq   QWORD PTR [ebp-0xc],xmm0
100a8de5:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a8deb:	6a 64                	push   0x64
100a8ded:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a8df3:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
100a8df8:	83 c4 10             	add    esp,0x10
100a8dfb:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100a8e00:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100a8e06:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
100a8e0b:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100a8e10:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100a8e16:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100a8e1b:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100a8e20:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100a8e26:	ff b6 ec 00 00 00    	push   DWORD PTR [esi+0xec]
100a8e2c:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100a8e32:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a8e35:	83 c4 08             	add    esp,0x8
100a8e38:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
100a8e3f:	74 04                	je     0x100a8e45
100a8e41:	6a 01                	push   0x1
100a8e43:	eb 02                	jmp    0x100a8e47
100a8e45:	6a 00                	push   0x0
100a8e47:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100a8e4d:	83 c4 04             	add    esp,0x4
100a8e50:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100a8e56:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a8e59:	f6 80 a4 01 00 00 02 	test   BYTE PTR [eax+0x1a4],0x2
100a8e60:	75 16                	jne    0x100a8e78
100a8e62:	8b 06                	mov    eax,DWORD PTR [esi]
100a8e64:	51                   	push   ecx
100a8e65:	8b ce                	mov    ecx,esi
100a8e67:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
100a8e6e:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a8e75:	ff 50 08             	call   DWORD PTR [eax+0x8]
100a8e78:	5e                   	pop    esi
100a8e79:	8b e5                	mov    esp,ebp
100a8e7b:	5d                   	pop    ebp
100a8e7c:	c2 10 00             	ret    0x10
