
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10065c10 <.text+0x64c10>:
10065c10:	55                   	push   ebp
10065c11:	8b ec                	mov    ebp,esp
10065c13:	51                   	push   ecx
10065c14:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10065c19:	56                   	push   esi
10065c1a:	8b f1                	mov    esi,ecx
10065c1c:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10065c20:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10065c27:	00 
10065c28:	0f 2f c1             	comiss xmm0,xmm1
10065c2b:	0f 87 a2 00 00 00    	ja     0x10065cd3
10065c31:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10065c38:	00 
10065c39:	0f 2f c1             	comiss xmm0,xmm1
10065c3c:	0f 87 91 00 00 00    	ja     0x10065cd3
10065c42:	f3 0f 10 86 d4 01 00 	movss  xmm0,DWORD PTR [esi+0x1d4]
10065c49:	00 
10065c4a:	0f 2f c1             	comiss xmm0,xmm1
10065c4d:	0f 87 80 00 00 00    	ja     0x10065cd3
10065c53:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10065c5a:	75 77                	jne    0x10065cd3
10065c5c:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10065c63:	75 6e                	jne    0x10065cd3
10065c65:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10065c6b:	f6 80 b0 22 00 00 40 	test   BYTE PTR [eax+0x22b0],0x40
10065c72:	74 5f                	je     0x10065cd3
10065c74:	68 8c ec 1a 10       	push   0x101aec8c
10065c79:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
10065c7f:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10065c82:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10065c87:	83 c4 04             	add    esp,0x4
10065c8a:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
10065c91:	9f                   	lahf
10065c92:	f6 c4 44             	test   ah,0x44
10065c95:	7a 09                	jp     0x10065ca0
10065c97:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
10065c9e:	75 33                	jne    0x10065cd3
10065ca0:	80 be fc 01 00 00 00 	cmp    BYTE PTR [esi+0x1fc],0x0
10065ca7:	75 2a                	jne    0x10065cd3
10065ca9:	8a 8e 78 01 00 00    	mov    cl,BYTE PTR [esi+0x178]
10065caf:	84 c9                	test   cl,cl
10065cb1:	0f 94 c0             	sete   al
10065cb4:	84 c9                	test   cl,cl
10065cb6:	88 86 78 01 00 00    	mov    BYTE PTR [esi+0x178],al
10065cbc:	8b ce                	mov    ecx,esi
10065cbe:	8b 06                	mov    eax,DWORD PTR [esi]
10065cc0:	75 0b                	jne    0x10065ccd
10065cc2:	ff 90 2c 01 00 00    	call   DWORD PTR [eax+0x12c]
10065cc8:	5e                   	pop    esi
10065cc9:	8b e5                	mov    esp,ebp
10065ccb:	5d                   	pop    ebp
10065ccc:	c3                   	ret
10065ccd:	ff 90 30 01 00 00    	call   DWORD PTR [eax+0x130]
10065cd3:	5e                   	pop    esi
10065cd4:	8b e5                	mov    esp,ebp
10065cd6:	5d                   	pop    ebp
10065cd7:	c3                   	ret
