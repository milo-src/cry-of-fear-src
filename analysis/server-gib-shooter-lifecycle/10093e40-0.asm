
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10093e40 <.text+0x92e40>:
10093e40:	55                   	push   ebp
10093e41:	8b ec                	mov    ebp,esp
10093e43:	83 ec 08             	sub    esp,0x8
10093e46:	57                   	push   edi
10093e47:	68 ac ec 1b 10       	push   0x101becac
10093e4c:	8b f9                	mov    edi,ecx
10093e4e:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
10093e54:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10093e57:	f3 0f 10 4d fc       	movss  xmm1,DWORD PTR [ebp-0x4]
10093e5c:	83 c4 04             	add    esp,0x4
10093e5f:	0f 57 c0             	xorps  xmm0,xmm0
10093e62:	0f 2e c8             	ucomiss xmm1,xmm0
10093e65:	9f                   	lahf
10093e66:	f6 c4 44             	test   ah,0x44
10093e69:	7a 09                	jp     0x10093e74
10093e6b:	33 c0                	xor    eax,eax
10093e6d:	5f                   	pop    edi
10093e6e:	8b e5                	mov    esp,ebp
10093e70:	5d                   	pop    ebp
10093e71:	c2 18 00             	ret    0x18
10093e74:	56                   	push   esi
10093e75:	6a 00                	push   0x0
10093e77:	e8 64 6a f9 ff       	call   0x1002a8e0
10093e7c:	f3 0f 7e 45 08       	movq   xmm0,QWORD PTR [ebp+0x8]
10093e81:	8b f0                	mov    esi,eax
10093e83:	83 c4 04             	add    esp,0x4
10093e86:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10093e89:	66 0f d6 42 08       	movq   QWORD PTR [edx+0x8],xmm0
10093e8e:	8b 4d 10             	mov    ecx,DWORD PTR [ebp+0x10]
10093e91:	89 4a 10             	mov    DWORD PTR [edx+0x10],ecx
10093e94:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093e97:	f3 0f 7e 45 14       	movq   xmm0,QWORD PTR [ebp+0x14]
10093e9c:	66 0f d6 41 20       	movq   QWORD PTR [ecx+0x20],xmm0
10093ea1:	8b 45 1c             	mov    eax,DWORD PTR [ebp+0x1c]
10093ea4:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
10093ea7:	8b ce                	mov    ecx,esi
10093ea9:	8b 87 18 01 00 00    	mov    eax,DWORD PTR [edi+0x118]
10093eaf:	3d c3 00 00 00       	cmp    eax,0xc3
10093eb4:	75 11                	jne    0x10093ec7
10093eb6:	68 84 ec 1b 10       	push   0x101bec84
10093ebb:	e8 c0 6d ff ff       	call   0x1008ac80
10093ec0:	b8 c3 00 00 00       	mov    eax,0xc3
10093ec5:	eb 20                	jmp    0x10093ee7
10093ec7:	68 70 ec 1b 10       	push   0x101bec70
10093ecc:	85 c0                	test   eax,eax
10093ece:	74 0d                	je     0x10093edd
10093ed0:	e8 ab 6d ff ff       	call   0x1008ac80
10093ed5:	8b 87 18 01 00 00    	mov    eax,DWORD PTR [edi+0x118]
10093edb:	eb 0a                	jmp    0x10093ee7
10093edd:	e8 9e 6d ff ff       	call   0x1008ac80
10093ee2:	b8 f7 00 00 00       	mov    eax,0xf7
10093ee7:	89 86 dc 00 00 00    	mov    DWORD PTR [esi+0xdc],eax
10093eed:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10093ef0:	83 b8 14 01 00 00 01 	cmp    DWORD PTR [eax+0x114],0x1
10093ef7:	7f 13                	jg     0x10093f0c
10093ef9:	68 48 13 1c 10       	push   0x101c1348
10093efe:	6a 02                	push   0x2
10093f00:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10093f06:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10093f09:	83 c4 08             	add    esp,0x8
10093f0c:	8b 80 14 01 00 00    	mov    eax,DWORD PTR [eax+0x114]
10093f12:	48                   	dec    eax
10093f13:	50                   	push   eax
10093f14:	6a 01                	push   0x1
10093f16:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10093f1c:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093f1f:	c7 44 24 04 66 66 86 	mov    DWORD PTR [esp+0x4],0x3f866666
10093f26:	3f 
10093f27:	c7 04 24 33 33 73 3f 	mov    DWORD PTR [esp],0x3f733333
10093f2e:	89 81 14 01 00 00    	mov    DWORD PTR [ecx+0x114],eax
10093f34:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10093f39:	f3 0f 10 46 58       	movss  xmm0,DWORD PTR [esi+0x58]
10093f3e:	f3 0f 5c 00          	subss  xmm0,DWORD PTR [eax]
10093f42:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
10093f47:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10093f4d:	d8 8f 00 01 00 00    	fmul   DWORD PTR [edi+0x100]
10093f53:	83 c4 08             	add    esp,0x8
10093f56:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
10093f5b:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10093f5e:	f3 0f 10 4d fc       	movss  xmm1,DWORD PTR [ebp-0x4]
10093f63:	0f 2f c1             	comiss xmm0,xmm1
10093f66:	f3 0f 11 8e e8 00 00 	movss  DWORD PTR [esi+0xe8],xmm1
10093f6d:	00 
10093f6e:	76 17                	jbe    0x10093f87
10093f70:	8b 06                	mov    eax,DWORD PTR [esi]
10093f72:	51                   	push   ecx
10093f73:	8b ce                	mov    ecx,esi
10093f75:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
10093f7a:	ff 50 08             	call   DWORD PTR [eax+0x8]
10093f7d:	c7 86 e8 00 00 00 00 	mov    DWORD PTR [esi+0xe8],0x0
10093f84:	00 00 00 
10093f87:	83 ec 08             	sub    esp,0x8
10093f8a:	c7 44 24 04 00 00 48 	mov    DWORD PTR [esp+0x4],0x43480000
10093f91:	43 
10093f92:	c7 04 24 00 00 c8 42 	mov    DWORD PTR [esp],0x42c80000
10093f99:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10093f9f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10093fa2:	c7 44 24 04 00 00 96 	mov    DWORD PTR [esp+0x4],0x43960000
10093fa9:	43 
10093faa:	c7 04 24 00 00 c8 42 	mov    DWORD PTR [esp],0x42c80000
10093fb1:	d9 58 5c             	fstp   DWORD PTR [eax+0x5c]
10093fb4:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10093fba:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10093fbd:	83 c4 08             	add    esp,0x8
10093fc0:	d9 58 60             	fstp   DWORD PTR [eax+0x60]
10093fc3:	8b c6                	mov    eax,esi
10093fc5:	5e                   	pop    esi
10093fc6:	5f                   	pop    edi
10093fc7:	8b e5                	mov    esp,ebp
10093fc9:	5d                   	pop    ebp
10093fca:	c2 18 00             	ret    0x18
