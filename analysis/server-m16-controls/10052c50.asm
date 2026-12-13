
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10052c50 <.text+0x51c50>:
10052c50:	55                   	push   ebp
10052c51:	8b ec                	mov    ebp,esp
10052c53:	51                   	push   ecx
10052c54:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10052c59:	56                   	push   esi
10052c5a:	8b f1                	mov    esi,ecx
10052c5c:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10052c60:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10052c67:	00 
10052c68:	0f 2f c1             	comiss xmm0,xmm1
10052c6b:	0f 87 95 00 00 00    	ja     0x10052d06
10052c71:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10052c78:	00 
10052c79:	0f 2f c1             	comiss xmm0,xmm1
10052c7c:	0f 87 84 00 00 00    	ja     0x10052d06
10052c82:	f3 0f 10 86 d4 01 00 	movss  xmm0,DWORD PTR [esi+0x1d4]
10052c89:	00 
10052c8a:	0f 2f c1             	comiss xmm0,xmm1
10052c8d:	77 77                	ja     0x10052d06
10052c8f:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10052c96:	75 6e                	jne    0x10052d06
10052c98:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10052c9f:	75 65                	jne    0x10052d06
10052ca1:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10052ca7:	f6 80 b0 22 00 00 40 	test   BYTE PTR [eax+0x22b0],0x40
10052cae:	74 56                	je     0x10052d06
10052cb0:	68 8c ec 1a 10       	push   0x101aec8c
10052cb5:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
10052cbb:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10052cbe:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10052cc3:	83 c4 04             	add    esp,0x4
10052cc6:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
10052ccd:	9f                   	lahf
10052cce:	f6 c4 44             	test   ah,0x44
10052cd1:	7a 09                	jp     0x10052cdc
10052cd3:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
10052cda:	75 2a                	jne    0x10052d06
10052cdc:	8a 8e 78 01 00 00    	mov    cl,BYTE PTR [esi+0x178]
10052ce2:	84 c9                	test   cl,cl
10052ce4:	0f 94 c0             	sete   al
10052ce7:	84 c9                	test   cl,cl
10052ce9:	88 86 78 01 00 00    	mov    BYTE PTR [esi+0x178],al
10052cef:	8b ce                	mov    ecx,esi
10052cf1:	8b 06                	mov    eax,DWORD PTR [esi]
10052cf3:	75 0b                	jne    0x10052d00
10052cf5:	ff 90 2c 01 00 00    	call   DWORD PTR [eax+0x12c]
10052cfb:	5e                   	pop    esi
10052cfc:	8b e5                	mov    esp,ebp
10052cfe:	5d                   	pop    ebp
10052cff:	c3                   	ret
10052d00:	ff 90 30 01 00 00    	call   DWORD PTR [eax+0x130]
10052d06:	5e                   	pop    esi
10052d07:	8b e5                	mov    esp,ebp
10052d09:	5d                   	pop    ebp
10052d0a:	c3                   	ret
