
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10084c20 <.text+0x83c20>:
10084c20:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10084c25:	56                   	push   esi
10084c26:	8b f1                	mov    esi,ecx
10084c28:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10084c2c:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10084c33:	00 
10084c34:	0f 2f c1             	comiss xmm0,xmm1
10084c37:	0f 87 97 00 00 00    	ja     0x10084cd4
10084c3d:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10084c44:	00 
10084c45:	0f 2f c1             	comiss xmm0,xmm1
10084c48:	0f 87 86 00 00 00    	ja     0x10084cd4
10084c4e:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10084c55:	75 7d                	jne    0x10084cd4
10084c57:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10084c5e:	75 74                	jne    0x10084cd4
10084c60:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
10084c67:	75 6b                	jne    0x10084cd4
10084c69:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10084c6f:	51                   	push   ecx
10084c70:	c7 04 24 9a 99 99 3e 	mov    DWORD PTR [esp],0x3e99999a
10084c77:	8b 01                	mov    eax,DWORD PTR [ecx]
10084c79:	ff 50 08             	call   DWORD PTR [eax+0x8]
10084c7c:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10084c82:	6a 00                	push   0x0
10084c84:	68 58 e4 1b 10       	push   0x101be458
10084c89:	c7 40 78 90 97 0f 10 	mov    DWORD PTR [eax+0x78],0x100f9790
10084c90:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10084c96:	e8 a5 55 06 00       	call   0x100ea240
10084c9b:	8b 06                	mov    eax,DWORD PTR [esi]
10084c9d:	8b ce                	mov    ecx,esi
10084c9f:	6a 00                	push   0x0
10084ca1:	6a 01                	push   0x1
10084ca3:	6a 15                	push   0x15
10084ca5:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10084cab:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10084cb0:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10084cb4:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10084cbb:	10 
10084cbc:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10084cc3:	00 
10084cc4:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10084ccb:	00 
10084ccc:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10084cd3:	00 
10084cd4:	5e                   	pop    esi
10084cd5:	c3                   	ret
