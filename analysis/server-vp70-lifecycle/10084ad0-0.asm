
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10084ad0 <.text+0x83ad0>:
10084ad0:	56                   	push   esi
10084ad1:	8b f1                	mov    esi,ecx
10084ad3:	57                   	push   edi
10084ad4:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
10084ada:	8b 86 dc 01 00 00    	mov    eax,DWORD PTR [esi+0x1dc]
10084ae0:	8b 8c 87 40 25 00 00 	mov    ecx,DWORD PTR [edi+eax*4+0x2540]
10084ae7:	85 c9                	test   ecx,ecx
10084ae9:	0f 8e 2e 01 00 00    	jle    0x10084c1d
10084aef:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10084af5:	83 f8 01             	cmp    eax,0x1
10084af8:	0f 84 1f 01 00 00    	je     0x10084c1d
10084afe:	83 f8 02             	cmp    eax,0x2
10084b01:	0f 8f 16 01 00 00    	jg     0x10084c1d
10084b07:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10084b0e:	0f 85 09 01 00 00    	jne    0x10084c1d
10084b14:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10084b19:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10084b20:	00 
10084b21:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10084b25:	0f 2f c1             	comiss xmm0,xmm1
10084b28:	0f 87 ef 00 00 00    	ja     0x10084c1d
10084b2e:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10084b35:	00 
10084b36:	0f 2f c1             	comiss xmm0,xmm1
10084b39:	0f 87 de 00 00 00    	ja     0x10084c1d
10084b3f:	8b 96 e4 01 00 00    	mov    edx,DWORD PTR [esi+0x1e4]
10084b45:	b8 12 00 00 00       	mov    eax,0x12
10084b4a:	2b c2                	sub    eax,edx
10084b4c:	3b c1                	cmp    eax,ecx
10084b4e:	7d 08                	jge    0x10084b58
10084b50:	85 c0                	test   eax,eax
10084b52:	0f 84 c5 00 00 00    	je     0x10084c1d
10084b58:	80 be a4 01 00 00 00 	cmp    BYTE PTR [esi+0x1a4],0x0
10084b5f:	0f 85 b8 00 00 00    	jne    0x10084c1d
10084b65:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
10084b6c:	74 0a                	je     0x10084b78
10084b6e:	5f                   	pop    edi
10084b6f:	c6 86 a4 01 00 00 01 	mov    BYTE PTR [esi+0x1a4],0x1
10084b76:	5e                   	pop    esi
10084b77:	c3                   	ret
10084b78:	c7 86 28 01 00 00 02 	mov    DWORD PTR [esi+0x128],0x2
10084b7f:	00 00 00 
10084b82:	8b cf                	mov    ecx,edi
10084b84:	c7 86 f8 01 00 00 00 	mov    DWORD PTR [esi+0x1f8],0x0
10084b8b:	00 00 00 
10084b8e:	6a 00                	push   0x0
10084b90:	85 d2                	test   edx,edx
10084b92:	74 46                	je     0x10084bda
10084b94:	68 70 e4 1b 10       	push   0x101be470
10084b99:	e8 a2 56 06 00       	call   0x100ea240
10084b9e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10084ba1:	6a 00                	push   0x0
10084ba3:	6a 00                	push   0x0
10084ba5:	c7 86 e4 01 00 00 00 	mov    DWORD PTR [esi+0x1e4],0x0
10084bac:	00 00 00 
10084baf:	6a 06                	push   0x6
10084bb1:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10084bb7:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10084bbd:	83 c4 04             	add    esp,0x4
10084bc0:	50                   	push   eax
10084bc1:	e8 ca a7 f8 ff       	call   0x1000f390
10084bc6:	83 c4 04             	add    esp,0x4
10084bc9:	8b ce                	mov    ecx,esi
10084bcb:	d9 1c 24             	fstp   DWORD PTR [esp]
10084bce:	6a 06                	push   0x6
10084bd0:	6a 12                	push   0x12
10084bd2:	e8 89 79 09 00       	call   0x1011c560
10084bd7:	5f                   	pop    edi
10084bd8:	5e                   	pop    esi
10084bd9:	c3                   	ret
10084bda:	68 7c e4 1b 10       	push   0x101be47c
10084bdf:	e8 5c 56 06 00       	call   0x100ea240
10084be4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10084be7:	6a 00                	push   0x0
10084be9:	6a 00                	push   0x0
10084beb:	c7 86 e4 01 00 00 00 	mov    DWORD PTR [esi+0x1e4],0x0
10084bf2:	00 00 00 
10084bf5:	6a 07                	push   0x7
10084bf7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10084bfd:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10084c03:	83 c4 04             	add    esp,0x4
10084c06:	50                   	push   eax
10084c07:	e8 84 a7 f8 ff       	call   0x1000f390
10084c0c:	83 c4 04             	add    esp,0x4
10084c0f:	8b ce                	mov    ecx,esi
10084c11:	d9 1c 24             	fstp   DWORD PTR [esp]
10084c14:	6a 07                	push   0x7
10084c16:	6a 12                	push   0x12
10084c18:	e8 43 79 09 00       	call   0x1011c560
10084c1d:	5f                   	pop    edi
10084c1e:	5e                   	pop    esi
10084c1f:	c3                   	ret
