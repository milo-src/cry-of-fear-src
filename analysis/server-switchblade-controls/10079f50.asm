
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10079f50 <.text+0x78f50>:
10079f50:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10079f55:	56                   	push   esi
10079f56:	8b f1                	mov    esi,ecx
10079f58:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10079f5f:	00 
10079f60:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
10079f63:	0f 87 96 01 00 00    	ja     0x1007a0ff
10079f69:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10079f70:	0f 85 89 01 00 00    	jne    0x1007a0ff
10079f76:	8a 86 04 02 00 00    	mov    al,BYTE PTR [esi+0x204]
10079f7c:	84 c0                	test   al,al
10079f7e:	75 3e                	jne    0x10079fbe
10079f80:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10079f86:	6a 64                	push   0x64
10079f88:	6a 00                	push   0x0
10079f8a:	83 ec 08             	sub    esp,0x8
10079f8d:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10079f90:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10079f97:	3f 
10079f98:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10079f9f:	68 60 de 1a 10       	push   0x101ade60
10079fa4:	6a 01                	push   0x1
10079fa6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10079fac:	e8 3f 2a 08 00       	call   0x100fc9f0
10079fb1:	8a 86 04 02 00 00    	mov    al,BYTE PTR [esi+0x204]
10079fb7:	83 c4 1c             	add    esp,0x1c
10079fba:	84 c0                	test   al,al
10079fbc:	74 6f                	je     0x1007a02d
10079fbe:	6a 02                	push   0x2
10079fc0:	6a 00                	push   0x0
10079fc2:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10079fc8:	83 c4 08             	add    esp,0x8
10079fcb:	83 e8 00             	sub    eax,0x0
10079fce:	74 12                	je     0x10079fe2
10079fd0:	83 e8 01             	sub    eax,0x1
10079fd3:	74 05                	je     0x10079fda
10079fd5:	83 e8 01             	sub    eax,0x1
10079fd8:	75 18                	jne    0x10079ff2
10079fda:	6a 00                	push   0x0
10079fdc:	6a 01                	push   0x1
10079fde:	6a 12                	push   0x12
10079fe0:	eb 06                	jmp    0x10079fe8
10079fe2:	6a 00                	push   0x0
10079fe4:	6a 01                	push   0x1
10079fe6:	6a 08                	push   0x8
10079fe8:	8b 06                	mov    eax,DWORD PTR [esi]
10079fea:	8b ce                	mov    ecx,esi
10079fec:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10079ff2:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10079ff8:	51                   	push   ecx
10079ff9:	c7 04 24 0a d7 23 3e 	mov    DWORD PTR [esp],0x3e23d70a
1007a000:	8b 01                	mov    eax,DWORD PTR [ecx]
1007a002:	ff 50 08             	call   DWORD PTR [eax+0x8]
1007a005:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1007a00b:	ba 40 bb 1b 10       	mov    edx,0x101bbb40
1007a010:	c7 40 78 b0 80 0e 10 	mov    DWORD PTR [eax+0x78],0x100e80b0
1007a017:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007a01c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007a020:	0f 5a c0             	cvtps2pd xmm0,xmm0
1007a023:	f2 0f 58 05 70 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e70
1007a02a:	10 
1007a02b:	eb 6d                	jmp    0x1007a09a
1007a02d:	6a 02                	push   0x2
1007a02f:	6a 00                	push   0x0
1007a031:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1007a037:	83 c4 08             	add    esp,0x8
1007a03a:	83 e8 00             	sub    eax,0x0
1007a03d:	74 12                	je     0x1007a051
1007a03f:	83 e8 01             	sub    eax,0x1
1007a042:	74 05                	je     0x1007a049
1007a044:	83 e8 01             	sub    eax,0x1
1007a047:	75 18                	jne    0x1007a061
1007a049:	6a 00                	push   0x0
1007a04b:	6a 01                	push   0x1
1007a04d:	6a 10                	push   0x10
1007a04f:	eb 06                	jmp    0x1007a057
1007a051:	6a 00                	push   0x0
1007a053:	6a 01                	push   0x1
1007a055:	6a 03                	push   0x3
1007a057:	8b 06                	mov    eax,DWORD PTR [esi]
1007a059:	8b ce                	mov    ecx,esi
1007a05b:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1007a061:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1007a067:	51                   	push   ecx
1007a068:	c7 04 24 0a d7 23 3e 	mov    DWORD PTR [esp],0x3e23d70a
1007a06f:	8b 01                	mov    eax,DWORD PTR [ecx]
1007a071:	ff 50 08             	call   DWORD PTR [eax+0x8]
1007a074:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1007a07a:	ba 54 bb 1b 10       	mov    edx,0x101bbb54
1007a07f:	c7 40 78 d0 87 0e 10 	mov    DWORD PTR [eax+0x78],0x100e87d0
1007a086:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007a08b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007a08f:	0f 5a c0             	cvtps2pd xmm0,xmm0
1007a092:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
1007a099:	10 
1007a09a:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1007a0a0:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1007a0a4:	6a 00                	push   0x0
1007a0a6:	52                   	push   edx
1007a0a7:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1007a0ae:	00 
1007a0af:	e8 8c 01 07 00       	call   0x100ea240
1007a0b4:	80 be 04 02 00 00 00 	cmp    BYTE PTR [esi+0x204],0x0
1007a0bb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007a0c0:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007a0c4:	74 21                	je     0x1007a0e7
1007a0c6:	0f 5a c0             	cvtps2pd xmm0,xmm0
1007a0c9:	f2 0f 58 05 c0 e0 1a 	addsd  xmm0,QWORD PTR ds:0x101ae0c0
1007a0d0:	10 
1007a0d1:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1007a0d5:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1007a0dc:	00 
1007a0dd:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1007a0e4:	00 
1007a0e5:	5e                   	pop    esi
1007a0e6:	c3                   	ret
1007a0e7:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1007a0ee:	10 
1007a0ef:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1007a0f6:	00 
1007a0f7:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1007a0fe:	00 
1007a0ff:	5e                   	pop    esi
1007a100:	c3                   	ret
