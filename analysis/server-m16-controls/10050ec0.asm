
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10050ec0 <.text+0x4fec0>:
10050ec0:	55                   	push   ebp
10050ec1:	8b ec                	mov    ebp,esp
10050ec3:	83 ec 0c             	sub    esp,0xc
10050ec6:	56                   	push   esi
10050ec7:	8b f1                	mov    esi,ecx
10050ec9:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10050ed0:	74 5b                	je     0x10050f2d
10050ed2:	6a 00                	push   0x0
10050ed4:	68 ff 00 00 00       	push   0xff
10050ed9:	83 ec 08             	sub    esp,0x8
10050edc:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
10050ee3:	8d 45 f4             	lea    eax,[ebp-0xc]
10050ee6:	c7 86 48 01 00 00 00 	mov    DWORD PTR [esi+0x148],0x0
10050eed:	00 00 00 
10050ef0:	c7 86 40 01 00 00 00 	mov    DWORD PTR [esi+0x140],0x0
10050ef7:	00 00 00 
10050efa:	c7 45 f4 00 00 00 43 	mov    DWORD PTR [ebp-0xc],0x43000000
10050f01:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10050f08:	00 
10050f09:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
10050f10:	50                   	push   eax
10050f11:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10050f17:	c7 45 f8 00 00 00 43 	mov    DWORD PTR [ebp-0x8],0x43000000
10050f1e:	c7 45 fc 00 00 00 43 	mov    DWORD PTR [ebp-0x4],0x43000000
10050f25:	e8 d6 8c 0c 00       	call   0x10119c00
10050f2a:	83 c4 18             	add    esp,0x18
10050f2d:	80 be 00 02 00 00 00 	cmp    BYTE PTR [esi+0x200],0x0
10050f34:	8b ce                	mov    ecx,esi
10050f36:	8b 06                	mov    eax,DWORD PTR [esi]
10050f38:	6a 00                	push   0x0
10050f3a:	6a 01                	push   0x1
10050f3c:	74 04                	je     0x10050f42
10050f3e:	6a 0c                	push   0xc
10050f40:	eb 02                	jmp    0x10050f44
10050f42:	6a 05                	push   0x5
10050f44:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10050f4a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10050f4f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10050f53:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10050f59:	0f 5a c0             	cvtps2pd xmm0,xmm0
10050f5c:	5e                   	pop    esi
10050f5d:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
10050f64:	10 
10050f65:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10050f69:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
10050f70:	00 
10050f71:	8b e5                	mov    esp,ebp
10050f73:	5d                   	pop    ebp
10050f74:	c3                   	ret
