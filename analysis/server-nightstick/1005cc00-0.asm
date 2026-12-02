
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005cc00 <.text+0x5bc00>:
1005cc00:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005cc05:	56                   	push   esi
1005cc06:	8b f1                	mov    esi,ecx
1005cc08:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1005cc0c:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1005cc13:	00 
1005cc14:	0f 2f c1             	comiss xmm0,xmm1
1005cc17:	0f 87 94 00 00 00    	ja     0x1005ccb1
1005cc1d:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1005cc24:	00 
1005cc25:	0f 2f c1             	comiss xmm0,xmm1
1005cc28:	0f 87 83 00 00 00    	ja     0x1005ccb1
1005cc2e:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
1005cc35:	00 
1005cc36:	0f 2f c1             	comiss xmm0,xmm1
1005cc39:	77 76                	ja     0x1005ccb1
1005cc3b:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1005cc42:	75 6d                	jne    0x1005ccb1
1005cc44:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1005cc4b:	75 64                	jne    0x1005ccb1
1005cc4d:	68 57 02 00 00       	push   0x257
1005cc52:	6a 00                	push   0x0
1005cc54:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1005cc5a:	83 c4 08             	add    esp,0x8
1005cc5d:	83 f8 32             	cmp    eax,0x32
1005cc60:	75 4f                	jne    0x1005ccb1
1005cc62:	6a 02                	push   0x2
1005cc64:	6a 00                	push   0x0
1005cc66:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1005cc6c:	83 c4 08             	add    esp,0x8
1005cc6f:	83 e8 00             	sub    eax,0x0
1005cc72:	74 2d                	je     0x1005cca1
1005cc74:	83 e8 01             	sub    eax,0x1
1005cc77:	74 16                	je     0x1005cc8f
1005cc79:	83 e8 01             	sub    eax,0x1
1005cc7c:	75 33                	jne    0x1005ccb1
1005cc7e:	50                   	push   eax
1005cc7f:	8b 06                	mov    eax,DWORD PTR [esi]
1005cc81:	8b ce                	mov    ecx,esi
1005cc83:	6a 01                	push   0x1
1005cc85:	6a 09                	push   0x9
1005cc87:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005cc8d:	5e                   	pop    esi
1005cc8e:	c3                   	ret
1005cc8f:	8b 06                	mov    eax,DWORD PTR [esi]
1005cc91:	8b ce                	mov    ecx,esi
1005cc93:	6a 00                	push   0x0
1005cc95:	6a 01                	push   0x1
1005cc97:	6a 07                	push   0x7
1005cc99:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005cc9f:	5e                   	pop    esi
1005cca0:	c3                   	ret
1005cca1:	8b 06                	mov    eax,DWORD PTR [esi]
1005cca3:	8b ce                	mov    ecx,esi
1005cca5:	6a 00                	push   0x0
1005cca7:	6a 01                	push   0x1
1005cca9:	6a 06                	push   0x6
1005ccab:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005ccb1:	5e                   	pop    esi
1005ccb2:	c3                   	ret
