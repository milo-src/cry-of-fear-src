
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10092b90 <.text+0x91b90>:
10092b90:	55                   	push   ebp
10092b91:	8b ec                	mov    ebp,esp
10092b93:	83 ec 08             	sub    esp,0x8
10092b96:	56                   	push   esi
10092b97:	57                   	push   edi
10092b98:	8b f9                	mov    edi,ecx
10092b9a:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
10092b9d:	f6 82 a4 01 00 00 04 	test   BYTE PTR [edx+0x1a4],0x4
10092ba4:	0f 84 02 01 00 00    	je     0x10092cac
10092baa:	8b 75 0c             	mov    esi,DWORD PTR [ebp+0xc]
10092bad:	85 f6                	test   esi,esi
10092baf:	74 19                	je     0x10092bca
10092bb1:	8b 06                	mov    eax,DWORD PTR [esi]
10092bb3:	8b ce                	mov    ecx,esi
10092bb5:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
10092bbb:	85 c0                	test   eax,eax
10092bbd:	74 0b                	je     0x10092bca
10092bbf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10092bc2:	8b b0 0c 02 00 00    	mov    esi,DWORD PTR [eax+0x20c]
10092bc8:	eb 0d                	jmp    0x10092bd7
10092bca:	6a 01                	push   0x1
10092bcc:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
10092bd2:	83 c4 04             	add    esp,0x4
10092bd5:	8b f0                	mov    esi,eax
10092bd7:	85 f6                	test   esi,esi
10092bd9:	0f 84 ae 00 00 00    	je     0x10092c8d
10092bdf:	83 ec 08             	sub    esp,0x8
10092be2:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x41200000
10092be9:	41 
10092bea:	c7 04 24 00 00 20 c1 	mov    DWORD PTR [esp],0xc1200000
10092bf1:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10092bf7:	d9 5d 0c             	fstp   DWORD PTR [ebp+0xc]
10092bfa:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x41200000
10092c01:	41 
10092c02:	c7 04 24 00 00 20 c1 	mov    DWORD PTR [esp],0xc1200000
10092c09:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10092c0f:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10092c12:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x41200000
10092c19:	41 
10092c1a:	c7 04 24 00 00 20 c1 	mov    DWORD PTR [esp],0xc1200000
10092c21:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10092c27:	f3 0f 10 8e fc 01 00 	movss  xmm1,DWORD PTR [esi+0x1fc]
10092c2e:	00 
10092c2f:	83 c4 08             	add    esp,0x8
10092c32:	f3 0f 10 9e 8c 00 00 	movss  xmm3,DWORD PTR [esi+0x8c]
10092c39:	00 
10092c3a:	f3 0f 10 96 00 02 00 	movss  xmm2,DWORD PTR [esi+0x200]
10092c41:	00 
10092c42:	f3 0f 58 d9          	addss  xmm3,xmm1
10092c46:	f3 0f 10 a6 90 00 00 	movss  xmm4,DWORD PTR [esi+0x90]
10092c4d:	00 
10092c4e:	f3 0f 10 86 88 00 00 	movss  xmm0,DWORD PTR [esi+0x88]
10092c55:	00 
10092c56:	f3 0f 58 e2          	addss  xmm4,xmm2
10092c5a:	f3 0f 58 86 f8 01 00 	addss  xmm0,DWORD PTR [esi+0x1f8]
10092c61:	00 
10092c62:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10092c65:	f3 0f 58 5d fc       	addss  xmm3,DWORD PTR [ebp-0x4]
10092c6a:	d9 5d f8             	fstp   DWORD PTR [ebp-0x8]
10092c6d:	f3 0f 58 65 f8       	addss  xmm4,DWORD PTR [ebp-0x8]
10092c72:	f3 0f 58 45 0c       	addss  xmm0,DWORD PTR [ebp+0xc]
10092c77:	5f                   	pop    edi
10092c78:	f3 0f 11 58 04       	movss  DWORD PTR [eax+0x4],xmm3
10092c7d:	5e                   	pop    esi
10092c7e:	f3 0f 11 60 08       	movss  DWORD PTR [eax+0x8],xmm4
10092c83:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10092c87:	8b e5                	mov    esp,ebp
10092c89:	5d                   	pop    ebp
10092c8a:	c2 08 00             	ret    0x8
10092c8d:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
10092c90:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10092c93:	8b 4a 08             	mov    ecx,DWORD PTR [edx+0x8]
10092c96:	5f                   	pop    edi
10092c97:	5e                   	pop    esi
10092c98:	89 08                	mov    DWORD PTR [eax],ecx
10092c9a:	8b 4a 0c             	mov    ecx,DWORD PTR [edx+0xc]
10092c9d:	89 48 04             	mov    DWORD PTR [eax+0x4],ecx
10092ca0:	8b 4a 10             	mov    ecx,DWORD PTR [edx+0x10]
10092ca3:	89 48 08             	mov    DWORD PTR [eax+0x8],ecx
10092ca6:	8b e5                	mov    esp,ebp
10092ca8:	5d                   	pop    ebp
10092ca9:	c2 08 00             	ret    0x8
10092cac:	8b 8a cc 01 00 00    	mov    ecx,DWORD PTR [edx+0x1cc]
10092cb2:	85 c9                	test   ecx,ecx
10092cb4:	74 da                	je     0x10092c90
10092cb6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10092cbb:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10092cbe:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10092cc4:	03 c1                	add    eax,ecx
10092cc6:	50                   	push   eax
10092cc7:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10092cca:	57                   	push   edi
10092ccb:	56                   	push   esi
10092ccc:	e8 3f 54 02 00       	call   0x100b8110
10092cd1:	83 c4 10             	add    esp,0x10
10092cd4:	8b c6                	mov    eax,esi
10092cd6:	5f                   	pop    edi
10092cd7:	5e                   	pop    esi
10092cd8:	8b e5                	mov    esp,ebp
10092cda:	5d                   	pop    ebp
10092cdb:	c2 08 00             	ret    0x8
