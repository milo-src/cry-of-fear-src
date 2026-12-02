
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10025cc0 <.text+0x24cc0>:
10025cc0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10025cc5:	56                   	push   esi
10025cc6:	8b f1                	mov    esi,ecx
10025cc8:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10025ccc:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10025cd3:	00 
10025cd4:	0f 2f c1             	comiss xmm0,xmm1
10025cd7:	0f 87 8a 00 00 00    	ja     0x10025d67
10025cdd:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10025ce4:	00 
10025ce5:	0f 2f c1             	comiss xmm0,xmm1
10025ce8:	77 7d                	ja     0x10025d67
10025cea:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10025cf1:	75 74                	jne    0x10025d67
10025cf3:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10025cfa:	75 6b                	jne    0x10025d67
10025cfc:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10025d02:	51                   	push   ecx
10025d03:	c7 04 24 9a 99 99 3e 	mov    DWORD PTR [esp],0x3e99999a
10025d0a:	8b 01                	mov    eax,DWORD PTR [ecx]
10025d0c:	ff 50 08             	call   DWORD PTR [eax+0x8]
10025d0f:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10025d15:	6a 00                	push   0x0
10025d17:	68 90 b4 1a 10       	push   0x101ab490
10025d1c:	c7 40 78 90 97 0f 10 	mov    DWORD PTR [eax+0x78],0x100f9790
10025d23:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10025d29:	e8 12 45 0c 00       	call   0x100ea240
10025d2e:	8b 06                	mov    eax,DWORD PTR [esi]
10025d30:	8b ce                	mov    ecx,esi
10025d32:	6a 00                	push   0x0
10025d34:	6a 01                	push   0x1
10025d36:	6a 08                	push   0x8
10025d38:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10025d3e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10025d43:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10025d47:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10025d4e:	10 
10025d4f:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10025d56:	00 
10025d57:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10025d5e:	00 
10025d5f:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10025d66:	00 
10025d67:	5e                   	pop    esi
10025d68:	c3                   	ret
