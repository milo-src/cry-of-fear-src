
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10015cc0 <.text+0x14cc0>:
10015cc0:	55                   	push   ebp
10015cc1:	8b ec                	mov    ebp,esp
10015cc3:	83 ec 0c             	sub    esp,0xc
10015cc6:	56                   	push   esi
10015cc7:	8b f1                	mov    esi,ecx
10015cc9:	57                   	push   edi
10015cca:	33 ff                	xor    edi,edi
10015ccc:	39 be 80 01 00 00    	cmp    DWORD PTR [esi+0x180],edi
10015cd2:	75 13                	jne    0x10015ce7
10015cd4:	8b 86 84 01 00 00    	mov    eax,DWORD PTR [esi+0x184]
10015cda:	bf 01 00 00 00       	mov    edi,0x1
10015cdf:	f7 d8                	neg    eax
10015ce1:	89 86 84 01 00 00    	mov    DWORD PTR [esi+0x184],eax
10015ce7:	8b 06                	mov    eax,DWORD PTR [esi]
10015ce9:	51                   	push   ecx
10015cea:	c7 86 80 01 00 00 01 	mov    DWORD PTR [esi+0x180],0x1
10015cf1:	00 00 00 
10015cf4:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
10015cfb:	ff 50 08             	call   DWORD PTR [eax+0x8]
10015cfe:	8b 86 84 01 00 00    	mov    eax,DWORD PTR [esi+0x184]
10015d04:	85 c0                	test   eax,eax
10015d06:	7e 47                	jle    0x10015d4f
10015d08:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
10015d0d:	0f 2f 05 90 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1390
10015d14:	72 7d                	jb     0x10015d93
10015d16:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10015d19:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
10015d20:	10 
10015d21:	5f                   	pop    edi
10015d22:	66 0f d6 41 5c       	movq   QWORD PTR [ecx+0x5c],xmm0
10015d27:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
10015d2c:	89 41 64             	mov    DWORD PTR [ecx+0x64],eax
10015d2f:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10015d32:	f3 0f 7e 86 98 01 00 	movq   xmm0,QWORD PTR [esi+0x198]
10015d39:	00 
10015d3a:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
10015d3f:	8b 86 a0 01 00 00    	mov    eax,DWORD PTR [esi+0x1a0]
10015d45:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
10015d48:	5e                   	pop    esi
10015d49:	8b e5                	mov    esp,ebp
10015d4b:	5d                   	pop    ebp
10015d4c:	c2 04 00             	ret    0x4
10015d4f:	79 42                	jns    0x10015d93
10015d51:	0f 57 c0             	xorps  xmm0,xmm0
10015d54:	0f 2f 45 08          	comiss xmm0,DWORD PTR [ebp+0x8]
10015d58:	72 39                	jb     0x10015d93
10015d5a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10015d5d:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
10015d64:	10 
10015d65:	5f                   	pop    edi
10015d66:	66 0f d6 41 5c       	movq   QWORD PTR [ecx+0x5c],xmm0
10015d6b:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
10015d70:	89 41 64             	mov    DWORD PTR [ecx+0x64],eax
10015d73:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10015d76:	f3 0f 7e 86 8c 01 00 	movq   xmm0,QWORD PTR [esi+0x18c]
10015d7d:	00 
10015d7e:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
10015d83:	8b 86 94 01 00 00    	mov    eax,DWORD PTR [esi+0x194]
10015d89:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
10015d8c:	5e                   	pop    esi
10015d8d:	8b e5                	mov    esp,ebp
10015d8f:	5d                   	pop    ebp
10015d90:	c2 04 00             	ret    0x4
10015d93:	85 ff                	test   edi,edi
10015d95:	74 07                	je     0x10015d9e
10015d97:	8b ce                	mov    ecx,esi
10015d99:	e8 c2 e2 ff ff       	call   0x10014060
10015d9e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10015da1:	f3 0f 10 4e 58       	movss  xmm1,DWORD PTR [esi+0x58]
10015da6:	8b 16                	mov    edx,DWORD PTR [esi]
10015da8:	51                   	push   ecx
10015da9:	f3 0f 10 80 00 01 00 	movss  xmm0,DWORD PTR [eax+0x100]
10015db0:	00 
10015db1:	8b ce                	mov    ecx,esi
10015db3:	0f 2f c1             	comiss xmm0,xmm1
10015db6:	76 0c                	jbe    0x10015dc4
10015db8:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
10015dbf:	ff 52 08             	call   DWORD PTR [edx+0x8]
10015dc2:	eb 17                	jmp    0x10015ddb
10015dc4:	0f 5a c1             	cvtps2pd xmm0,xmm1
10015dc7:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
10015dce:	10 
10015dcf:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10015dd3:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10015dd8:	ff 52 10             	call   DWORD PTR [edx+0x10]
10015ddb:	66 0f 6e 96 84 01 00 	movd   xmm2,DWORD PTR [esi+0x184]
10015de2:	00 
10015de3:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10015de6:	0f 5b d2             	cvtdq2ps xmm2,xmm2
10015de9:	5f                   	pop    edi
10015dea:	f3 0f 10 59 44       	movss  xmm3,DWORD PTR [ecx+0x44]
10015def:	f3 0f 59 91 fc 01 00 	mulss  xmm2,DWORD PTR [ecx+0x1fc]
10015df6:	00 
10015df7:	f3 0f 10 49 48       	movss  xmm1,DWORD PTR [ecx+0x48]
10015dfc:	f3 0f 10 41 4c       	movss  xmm0,DWORD PTR [ecx+0x4c]
10015e01:	f3 0f 59 da          	mulss  xmm3,xmm2
10015e05:	f3 0f 59 ca          	mulss  xmm1,xmm2
10015e09:	f3 0f 59 c2          	mulss  xmm0,xmm2
10015e0d:	0f 14 d9             	unpcklps xmm3,xmm1
10015e10:	66 0f d6 59 5c       	movq   QWORD PTR [ecx+0x5c],xmm3
10015e15:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
10015e1a:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
10015e1d:	89 41 64             	mov    DWORD PTR [ecx+0x64],eax
10015e20:	c7 46 78 e0 3f 01 10 	mov    DWORD PTR [esi+0x78],0x10013fe0
10015e27:	5e                   	pop    esi
10015e28:	8b e5                	mov    esp,ebp
10015e2a:	5d                   	pop    ebp
10015e2b:	c2 04 00             	ret    0x4
