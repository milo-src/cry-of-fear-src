
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007a360 <.text+0x79360>:
1007a360:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007a365:	ba e0 b9 1b 10       	mov    edx,0x101bb9e0
1007a36a:	56                   	push   esi
1007a36b:	8b f1                	mov    esi,ecx
1007a36d:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
1007a373:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007a376:	89 10                	mov    DWORD PTR [eax],edx
1007a378:	8b 06                	mov    eax,DWORD PTR [esi]
1007a37a:	ff 50 30             	call   DWORD PTR [eax+0x30]
1007a37d:	8b 8e 70 01 00 00    	mov    ecx,DWORD PTR [esi+0x170]
1007a383:	c7 86 68 01 00 00 06 	mov    DWORD PTR [esi+0x168],0x6
1007a38a:	00 00 00 
1007a38d:	85 c9                	test   ecx,ecx
1007a38f:	74 10                	je     0x1007a3a1
1007a391:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007a396:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1007a39c:	03 c1                	add    eax,ecx
1007a39e:	50                   	push   eax
1007a39f:	eb 05                	jmp    0x1007a3a6
1007a3a1:	68 f4 b9 1b 10       	push   0x101bb9f4
1007a3a6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007a3a9:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007a3af:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1007a3b5:	83 c4 08             	add    esp,0x8
1007a3b8:	c7 86 e4 01 00 00 ff 	mov    DWORD PTR [esi+0x1e4],0xffffffff
1007a3bf:	ff ff ff 
1007a3c2:	8b ce                	mov    ecx,esi
1007a3c4:	e8 87 2d 0a 00       	call   0x1011d150
1007a3c9:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
1007a3d0:	c7 86 58 01 00 00 0b 	mov    DWORD PTR [esi+0x158],0xb
1007a3d7:	00 00 00 
1007a3da:	c7 86 5c 01 00 00 0e 	mov    DWORD PTR [esi+0x15c],0xe
1007a3e1:	00 00 00 
1007a3e4:	75 22                	jne    0x1007a408
1007a3e6:	66 66 0f 1f 84 00 00 	data16 nop WORD PTR [eax+eax*1+0x0]
1007a3ed:	00 00 00 
1007a3f0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007a3f5:	b9 24 ba 1b 10       	mov    ecx,0x101bba24
1007a3fa:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1007a400:	89 8e 10 01 00 00    	mov    DWORD PTR [esi+0x110],ecx
1007a406:	74 e8                	je     0x1007a3f0
1007a408:	8b 86 74 01 00 00    	mov    eax,DWORD PTR [esi+0x174]
1007a40e:	85 c0                	test   eax,eax
1007a410:	74 06                	je     0x1007a418
1007a412:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
1007a418:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007a41b:	b9 f4 b9 1b 10       	mov    ecx,0x101bb9f4
1007a420:	c7 80 60 01 00 00 63 	mov    DWORD PTR [eax+0x160],0x63
1007a427:	00 00 00 
1007a42a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007a42f:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1007a435:	89 8e 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],ecx
1007a43b:	5e                   	pop    esi
1007a43c:	c3                   	ret
