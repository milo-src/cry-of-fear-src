
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10050d10 <.text+0x4fd10>:
10050d10:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10050d15:	56                   	push   esi
10050d16:	8b f1                	mov    esi,ecx
10050d18:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10050d1c:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10050d23:	00 
10050d24:	0f 2f c1             	comiss xmm0,xmm1
10050d27:	0f 87 0b 01 00 00    	ja     0x10050e38
10050d2d:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10050d34:	00 
10050d35:	0f 2f c1             	comiss xmm0,xmm1
10050d38:	0f 87 fa 00 00 00    	ja     0x10050e38
10050d3e:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
10050d45:	00 
10050d46:	0f 2f c1             	comiss xmm0,xmm1
10050d49:	0f 87 e9 00 00 00    	ja     0x10050e38
10050d4f:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10050d56:	0f 85 dc 00 00 00    	jne    0x10050e38
10050d5c:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10050d63:	0f 85 cf 00 00 00    	jne    0x10050e38
10050d69:	68 57 02 00 00       	push   0x257
10050d6e:	6a 00                	push   0x0
10050d70:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10050d76:	83 c4 08             	add    esp,0x8
10050d79:	83 f8 32             	cmp    eax,0x32
10050d7c:	0f 85 b6 00 00 00    	jne    0x10050e38
10050d82:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
10050d89:	0f 85 a9 00 00 00    	jne    0x10050e38
10050d8f:	80 be 00 02 00 00 00 	cmp    BYTE PTR [esi+0x200],0x0
10050d96:	6a 02                	push   0x2
10050d98:	6a 00                	push   0x0
10050d9a:	74 51                	je     0x10050ded
10050d9c:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10050da2:	83 c4 08             	add    esp,0x8
10050da5:	83 e8 00             	sub    eax,0x0
10050da8:	74 31                	je     0x10050ddb
10050daa:	83 e8 01             	sub    eax,0x1
10050dad:	74 1a                	je     0x10050dc9
10050daf:	83 e8 01             	sub    eax,0x1
10050db2:	0f 85 80 00 00 00    	jne    0x10050e38
10050db8:	50                   	push   eax
10050db9:	8b 06                	mov    eax,DWORD PTR [esi]
10050dbb:	8b ce                	mov    ecx,esi
10050dbd:	6a 01                	push   0x1
10050dbf:	6a 1f                	push   0x1f
10050dc1:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10050dc7:	5e                   	pop    esi
10050dc8:	c3                   	ret
10050dc9:	8b 06                	mov    eax,DWORD PTR [esi]
10050dcb:	8b ce                	mov    ecx,esi
10050dcd:	6a 00                	push   0x0
10050dcf:	6a 01                	push   0x1
10050dd1:	6a 1e                	push   0x1e
10050dd3:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10050dd9:	5e                   	pop    esi
10050dda:	c3                   	ret
10050ddb:	8b 06                	mov    eax,DWORD PTR [esi]
10050ddd:	8b ce                	mov    ecx,esi
10050ddf:	6a 00                	push   0x0
10050de1:	6a 01                	push   0x1
10050de3:	6a 1d                	push   0x1d
10050de5:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10050deb:	5e                   	pop    esi
10050dec:	c3                   	ret
10050ded:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10050df3:	83 c4 08             	add    esp,0x8
10050df6:	83 e8 00             	sub    eax,0x0
10050df9:	74 2d                	je     0x10050e28
10050dfb:	83 e8 01             	sub    eax,0x1
10050dfe:	74 16                	je     0x10050e16
10050e00:	83 e8 01             	sub    eax,0x1
10050e03:	75 33                	jne    0x10050e38
10050e05:	50                   	push   eax
10050e06:	8b 06                	mov    eax,DWORD PTR [esi]
10050e08:	8b ce                	mov    ecx,esi
10050e0a:	6a 01                	push   0x1
10050e0c:	6a 1c                	push   0x1c
10050e0e:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10050e14:	5e                   	pop    esi
10050e15:	c3                   	ret
10050e16:	8b 06                	mov    eax,DWORD PTR [esi]
10050e18:	8b ce                	mov    ecx,esi
10050e1a:	6a 00                	push   0x0
10050e1c:	6a 01                	push   0x1
10050e1e:	6a 1b                	push   0x1b
10050e20:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10050e26:	5e                   	pop    esi
10050e27:	c3                   	ret
10050e28:	8b 06                	mov    eax,DWORD PTR [esi]
10050e2a:	8b ce                	mov    ecx,esi
10050e2c:	6a 00                	push   0x0
10050e2e:	6a 01                	push   0x1
10050e30:	6a 1a                	push   0x1a
10050e32:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10050e38:	5e                   	pop    esi
10050e39:	c3                   	ret
