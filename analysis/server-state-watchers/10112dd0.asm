
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10112dd0 <.text+0x111dd0>:
10112dd0:	56                   	push   esi
10112dd1:	8b f1                	mov    esi,ecx
10112dd3:	57                   	push   edi
10112dd4:	51                   	push   ecx
10112dd5:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
10112ddc:	8b 06                	mov    eax,DWORD PTR [esi]
10112dde:	ff 50 08             	call   DWORD PTR [eax+0x8]
10112de1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10112de4:	33 ff                	xor    edi,edi
10112de6:	8b 88 ec 01 00 00    	mov    ecx,DWORD PTR [eax+0x1ec]
10112dec:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10112df1:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10112df7:	51                   	push   ecx
10112df8:	57                   	push   edi
10112df9:	e8 92 57 00 00       	call   0x10118590
10112dfe:	83 c4 08             	add    esp,0x8
10112e01:	85 c0                	test   eax,eax
10112e03:	74 24                	je     0x10112e29
10112e05:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10112e08:	47                   	inc    edi
10112e09:	8b 91 ec 01 00 00    	mov    edx,DWORD PTR [ecx+0x1ec]
10112e0f:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
10112e15:	03 91 98 00 00 00    	add    edx,DWORD PTR [ecx+0x98]
10112e1b:	52                   	push   edx
10112e1c:	50                   	push   eax
10112e1d:	e8 6e 57 00 00       	call   0x10118590
10112e22:	83 c4 08             	add    esp,0x8
10112e25:	85 c0                	test   eax,eax
10112e27:	75 dc                	jne    0x10112e05
10112e29:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10112e2c:	8b 88 a4 01 00 00    	mov    ecx,DWORD PTR [eax+0x1a4]
10112e32:	f7 c1 00 80 00 00    	test   ecx,0x8000
10112e38:	0f 84 b4 00 00 00    	je     0x10112ef2
10112e3e:	f3 0f 10 88 68 01 00 	movss  xmm1,DWORD PTR [eax+0x168]
10112e45:	00 
10112e46:	66 0f 6e c7          	movd   xmm0,edi
10112e4a:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10112e4d:	0f 2f c1             	comiss xmm0,xmm1
10112e50:	76 4d                	jbe    0x10112e9f
10112e52:	8b 90 88 01 00 00    	mov    edx,DWORD PTR [eax+0x188]
10112e58:	8b c8                	mov    ecx,eax
10112e5a:	3b fa                	cmp    edi,edx
10112e5c:	7d 35                	jge    0x10112e93
10112e5e:	66 0f 6e c2          	movd   xmm0,edx
10112e62:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10112e65:	0f 2f c8             	comiss xmm1,xmm0
10112e68:	72 29                	jb     0x10112e93
10112e6a:	51                   	push   ecx
10112e6b:	8b 88 d4 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d4]
10112e71:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10112e76:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10112e7d:	6a 03                	push   0x3
10112e7f:	56                   	push   esi
10112e80:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10112e86:	56                   	push   esi
10112e87:	51                   	push   ecx
10112e88:	e8 63 f1 fe ff       	call   0x10101ff0
10112e8d:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10112e90:	83 c4 14             	add    esp,0x14
10112e93:	51                   	push   ecx
10112e94:	8b 89 f0 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1f0]
10112e9a:	e9 82 00 00 00       	jmp    0x10112f21
10112e9f:	0f 2f c8             	comiss xmm1,xmm0
10112ea2:	0f 86 98 00 00 00    	jbe    0x10112f40
10112ea8:	8b 90 88 01 00 00    	mov    edx,DWORD PTR [eax+0x188]
10112eae:	8b c8                	mov    ecx,eax
10112eb0:	3b fa                	cmp    edi,edx
10112eb2:	7c 35                	jl     0x10112ee9
10112eb4:	66 0f 6e c2          	movd   xmm0,edx
10112eb8:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10112ebb:	0f 2f c1             	comiss xmm0,xmm1
10112ebe:	76 29                	jbe    0x10112ee9
10112ec0:	51                   	push   ecx
10112ec1:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
10112ec7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10112ecc:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10112ed3:	6a 03                	push   0x3
10112ed5:	56                   	push   esi
10112ed6:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10112edc:	56                   	push   esi
10112edd:	51                   	push   ecx
10112ede:	e8 0d f1 fe ff       	call   0x10101ff0
10112ee3:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10112ee6:	83 c4 14             	add    esp,0x14
10112ee9:	51                   	push   ecx
10112eea:	8b 89 f4 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1f4]
10112ef0:	eb 2f                	jmp    0x10112f21
10112ef2:	81 c9 00 80 00 00    	or     ecx,0x8000
10112ef8:	89 88 a4 01 00 00    	mov    DWORD PTR [eax+0x1a4],ecx
10112efe:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10112f01:	f6 81 a4 01 00 00 01 	test   BYTE PTR [ecx+0x1a4],0x1
10112f08:	74 36                	je     0x10112f40
10112f0a:	51                   	push   ecx
10112f0b:	3b b9 88 01 00 00    	cmp    edi,DWORD PTR [ecx+0x188]
10112f11:	7d 08                	jge    0x10112f1b
10112f13:	8b 89 d4 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d4]
10112f19:	eb 06                	jmp    0x10112f21
10112f1b:	8b 89 d8 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d8]
10112f21:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10112f26:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10112f2d:	6a 03                	push   0x3
10112f2f:	56                   	push   esi
10112f30:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10112f36:	56                   	push   esi
10112f37:	51                   	push   ecx
10112f38:	e8 b3 f0 fe ff       	call   0x10101ff0
10112f3d:	83 c4 14             	add    esp,0x14
10112f40:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10112f43:	66 0f 6e c7          	movd   xmm0,edi
10112f47:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10112f4a:	5f                   	pop    edi
10112f4b:	5e                   	pop    esi
10112f4c:	f3 0f 11 80 68 01 00 	movss  DWORD PTR [eax+0x168],xmm0
10112f53:	00 
10112f54:	c3                   	ret
