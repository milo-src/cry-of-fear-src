
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003ace0 <.text+0x39ce0>:
1003ace0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003ace5:	56                   	push   esi
1003ace6:	8b f1                	mov    esi,ecx
1003ace8:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1003acec:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1003acf3:	00 
1003acf4:	0f 2f c1             	comiss xmm0,xmm1
1003acf7:	0f 87 9d 00 00 00    	ja     0x1003ad9a
1003acfd:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1003ad04:	00 
1003ad05:	0f 2f c1             	comiss xmm0,xmm1
1003ad08:	0f 87 8c 00 00 00    	ja     0x1003ad9a
1003ad0e:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
1003ad15:	00 
1003ad16:	0f 2f c1             	comiss xmm0,xmm1
1003ad19:	77 7f                	ja     0x1003ad9a
1003ad1b:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1003ad22:	75 76                	jne    0x1003ad9a
1003ad24:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1003ad2b:	75 6d                	jne    0x1003ad9a
1003ad2d:	68 57 02 00 00       	push   0x257
1003ad32:	6a 00                	push   0x0
1003ad34:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003ad3a:	83 c4 08             	add    esp,0x8
1003ad3d:	83 f8 32             	cmp    eax,0x32
1003ad40:	75 58                	jne    0x1003ad9a
1003ad42:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1003ad49:	75 4f                	jne    0x1003ad9a
1003ad4b:	6a 02                	push   0x2
1003ad4d:	6a 00                	push   0x0
1003ad4f:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003ad55:	83 c4 08             	add    esp,0x8
1003ad58:	83 e8 00             	sub    eax,0x0
1003ad5b:	74 2d                	je     0x1003ad8a
1003ad5d:	83 e8 01             	sub    eax,0x1
1003ad60:	74 16                	je     0x1003ad78
1003ad62:	83 e8 01             	sub    eax,0x1
1003ad65:	75 33                	jne    0x1003ad9a
1003ad67:	50                   	push   eax
1003ad68:	8b 06                	mov    eax,DWORD PTR [esi]
1003ad6a:	8b ce                	mov    ecx,esi
1003ad6c:	6a 01                	push   0x1
1003ad6e:	6a 0e                	push   0xe
1003ad70:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003ad76:	5e                   	pop    esi
1003ad77:	c3                   	ret
1003ad78:	8b 06                	mov    eax,DWORD PTR [esi]
1003ad7a:	8b ce                	mov    ecx,esi
1003ad7c:	6a 00                	push   0x0
1003ad7e:	6a 01                	push   0x1
1003ad80:	6a 0d                	push   0xd
1003ad82:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003ad88:	5e                   	pop    esi
1003ad89:	c3                   	ret
1003ad8a:	8b 06                	mov    eax,DWORD PTR [esi]
1003ad8c:	8b ce                	mov    ecx,esi
1003ad8e:	6a 00                	push   0x0
1003ad90:	6a 01                	push   0x1
1003ad92:	6a 0c                	push   0xc
1003ad94:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003ad9a:	5e                   	pop    esi
1003ad9b:	c3                   	ret
