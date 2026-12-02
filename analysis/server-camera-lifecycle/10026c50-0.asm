
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10026c50 <.text+0x25c50>:
10026c50:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10026c55:	56                   	push   esi
10026c56:	8b f1                	mov    esi,ecx
10026c58:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10026c5c:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10026c63:	00 
10026c64:	0f 2f c1             	comiss xmm0,xmm1
10026c67:	0f 87 94 00 00 00    	ja     0x10026d01
10026c6d:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10026c74:	00 
10026c75:	0f 2f c1             	comiss xmm0,xmm1
10026c78:	0f 87 83 00 00 00    	ja     0x10026d01
10026c7e:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
10026c85:	00 
10026c86:	0f 2f c1             	comiss xmm0,xmm1
10026c89:	77 76                	ja     0x10026d01
10026c8b:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10026c92:	75 6d                	jne    0x10026d01
10026c94:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10026c9b:	75 64                	jne    0x10026d01
10026c9d:	68 57 02 00 00       	push   0x257
10026ca2:	6a 00                	push   0x0
10026ca4:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10026caa:	83 c4 08             	add    esp,0x8
10026cad:	83 f8 32             	cmp    eax,0x32
10026cb0:	75 4f                	jne    0x10026d01
10026cb2:	6a 02                	push   0x2
10026cb4:	6a 00                	push   0x0
10026cb6:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10026cbc:	83 c4 08             	add    esp,0x8
10026cbf:	83 e8 00             	sub    eax,0x0
10026cc2:	74 2d                	je     0x10026cf1
10026cc4:	83 e8 01             	sub    eax,0x1
10026cc7:	74 16                	je     0x10026cdf
10026cc9:	83 e8 01             	sub    eax,0x1
10026ccc:	75 33                	jne    0x10026d01
10026cce:	50                   	push   eax
10026ccf:	8b 06                	mov    eax,DWORD PTR [esi]
10026cd1:	8b ce                	mov    ecx,esi
10026cd3:	6a 01                	push   0x1
10026cd5:	6a 09                	push   0x9
10026cd7:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10026cdd:	5e                   	pop    esi
10026cde:	c3                   	ret
10026cdf:	8b 06                	mov    eax,DWORD PTR [esi]
10026ce1:	8b ce                	mov    ecx,esi
10026ce3:	6a 00                	push   0x0
10026ce5:	6a 01                	push   0x1
10026ce7:	6a 08                	push   0x8
10026ce9:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10026cef:	5e                   	pop    esi
10026cf0:	c3                   	ret
10026cf1:	8b 06                	mov    eax,DWORD PTR [esi]
10026cf3:	8b ce                	mov    ecx,esi
10026cf5:	6a 00                	push   0x0
10026cf7:	6a 01                	push   0x1
10026cf9:	6a 04                	push   0x4
10026cfb:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10026d01:	5e                   	pop    esi
10026d02:	c3                   	ret
