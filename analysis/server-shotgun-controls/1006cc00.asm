
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1006cc00 <.text+0x6bc00>:
1006cc00:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006cc05:	56                   	push   esi
1006cc06:	8b f1                	mov    esi,ecx
1006cc08:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1006cc0c:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1006cc13:	00 
1006cc14:	0f 2f c1             	comiss xmm0,xmm1
1006cc17:	0f 87 9d 00 00 00    	ja     0x1006ccba
1006cc1d:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1006cc24:	00 
1006cc25:	0f 2f c1             	comiss xmm0,xmm1
1006cc28:	0f 87 8c 00 00 00    	ja     0x1006ccba
1006cc2e:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
1006cc35:	00 
1006cc36:	0f 2f c1             	comiss xmm0,xmm1
1006cc39:	77 7f                	ja     0x1006ccba
1006cc3b:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1006cc42:	75 76                	jne    0x1006ccba
1006cc44:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1006cc4b:	75 6d                	jne    0x1006ccba
1006cc4d:	68 57 02 00 00       	push   0x257
1006cc52:	6a 00                	push   0x0
1006cc54:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1006cc5a:	83 c4 08             	add    esp,0x8
1006cc5d:	83 f8 32             	cmp    eax,0x32
1006cc60:	75 58                	jne    0x1006ccba
1006cc62:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1006cc69:	75 4f                	jne    0x1006ccba
1006cc6b:	6a 02                	push   0x2
1006cc6d:	6a 00                	push   0x0
1006cc6f:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1006cc75:	83 c4 08             	add    esp,0x8
1006cc78:	83 e8 00             	sub    eax,0x0
1006cc7b:	74 2d                	je     0x1006ccaa
1006cc7d:	83 e8 01             	sub    eax,0x1
1006cc80:	74 16                	je     0x1006cc98
1006cc82:	83 e8 01             	sub    eax,0x1
1006cc85:	75 33                	jne    0x1006ccba
1006cc87:	50                   	push   eax
1006cc88:	8b 06                	mov    eax,DWORD PTR [esi]
1006cc8a:	8b ce                	mov    ecx,esi
1006cc8c:	6a 01                	push   0x1
1006cc8e:	6a 0d                	push   0xd
1006cc90:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006cc96:	5e                   	pop    esi
1006cc97:	c3                   	ret
1006cc98:	8b 06                	mov    eax,DWORD PTR [esi]
1006cc9a:	8b ce                	mov    ecx,esi
1006cc9c:	6a 00                	push   0x0
1006cc9e:	6a 01                	push   0x1
1006cca0:	6a 0c                	push   0xc
1006cca2:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006cca8:	5e                   	pop    esi
1006cca9:	c3                   	ret
1006ccaa:	8b 06                	mov    eax,DWORD PTR [esi]
1006ccac:	8b ce                	mov    ecx,esi
1006ccae:	6a 00                	push   0x0
1006ccb0:	6a 01                	push   0x1
1006ccb2:	6a 0b                	push   0xb
1006ccb4:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006ccba:	5e                   	pop    esi
1006ccbb:	c3                   	ret
