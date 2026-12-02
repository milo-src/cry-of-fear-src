
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10030e90 <.text+0x2fe90>:
10030e90:	55                   	push   ebp
10030e91:	8b ec                	mov    ebp,esp
10030e93:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10030e98:	53                   	push   ebx
10030e99:	8a 5d 08             	mov    bl,BYTE PTR [ebp+0x8]
10030e9c:	56                   	push   esi
10030e9d:	8b f1                	mov    esi,ecx
10030e9f:	84 db                	test   bl,bl
10030ea1:	74 0a                	je     0x10030ead
10030ea3:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10030eaa:	00 
10030eab:	eb 08                	jmp    0x10030eb5
10030ead:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10030eb4:	00 
10030eb5:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
10030eb8:	0f 87 3e 01 00 00    	ja     0x10030ffc
10030ebe:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10030ec4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10030ec7:	8b 80 a8 01 00 00    	mov    eax,DWORD PTR [eax+0x1a8]
10030ecd:	a9 00 00 04 00       	test   eax,0x40000
10030ed2:	0f 85 24 01 00 00    	jne    0x10030ffc
10030ed8:	a9 00 02 00 00       	test   eax,0x200
10030edd:	0f 84 19 01 00 00    	je     0x10030ffc
10030ee3:	6a 01                	push   0x1
10030ee5:	6a 00                	push   0x0
10030ee7:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10030eed:	83 c4 08             	add    esp,0x8
10030ef0:	83 e8 00             	sub    eax,0x0
10030ef3:	74 09                	je     0x10030efe
10030ef5:	83 e8 01             	sub    eax,0x1
10030ef8:	0f 85 9f 00 00 00    	jne    0x10030f9d
10030efe:	84 db                	test   bl,bl
10030f00:	74 52                	je     0x10030f54
10030f02:	6a 11                	push   0x11
10030f04:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10030f0a:	b9 c0 18 21 10       	mov    ecx,0x102118c0
10030f0f:	e8 fc 7f 00 00       	call   0x10038f10
10030f14:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10030f19:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10030f1d:	0f 5a c0             	cvtps2pd xmm0,xmm0
10030f20:	c7 05 d8 19 21 10 0a 	mov    DWORD PTR ds:0x102119d8,0xa
10030f27:	00 00 00 
10030f2a:	f2 0f 58 05 a8 e0 1a 	addsd  xmm0,QWORD PTR ds:0x101ae0a8
10030f31:	10 
10030f32:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10030f36:	f3 0f 11 05 dc 19 21 	movss  DWORD PTR ds:0x102119dc,xmm0
10030f3d:	10 
10030f3e:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10030f42:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10030f49:	10 
10030f4a:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10030f51:	00 
10030f52:	eb 49                	jmp    0x10030f9d
10030f54:	8b 06                	mov    eax,DWORD PTR [esi]
10030f56:	8b ce                	mov    ecx,esi
10030f58:	6a 00                	push   0x0
10030f5a:	6a 01                	push   0x1
10030f5c:	6a 11                	push   0x11
10030f5e:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10030f64:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10030f6a:	51                   	push   ecx
10030f6b:	c7 04 24 7b 14 ae 3e 	mov    DWORD PTR [esp],0x3eae147b
10030f72:	8b 01                	mov    eax,DWORD PTR [ecx]
10030f74:	ff 50 08             	call   DWORD PTR [eax+0x8]
10030f77:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10030f7d:	c7 40 78 90 6e 0e 10 	mov    DWORD PTR [eax+0x78],0x100e6e90
10030f84:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10030f89:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10030f8d:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10030f94:	10 
10030f95:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10030f9c:	00 
10030f9d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10030fa3:	6a 64                	push   0x64
10030fa5:	6a 00                	push   0x0
10030fa7:	83 ec 08             	sub    esp,0x8
10030faa:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10030fad:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10030fb4:	3f 
10030fb5:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10030fbc:	68 f0 b3 1a 10       	push   0x101ab3f0
10030fc1:	6a 01                	push   0x1
10030fc3:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10030fc9:	e8 22 ba 0c 00       	call   0x100fc9f0
10030fce:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10030fd3:	83 c4 1c             	add    esp,0x1c
10030fd6:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10030fda:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10030fe1:	10 
10030fe2:	84 db                	test   bl,bl
10030fe4:	74 0e                	je     0x10030ff4
10030fe6:	5e                   	pop    esi
10030fe7:	f3 0f 11 05 b0 19 21 	movss  DWORD PTR ds:0x102119b0,xmm0
10030fee:	10 
10030fef:	5b                   	pop    ebx
10030ff0:	5d                   	pop    ebp
10030ff1:	c2 04 00             	ret    0x4
10030ff4:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10030ffb:	00 
10030ffc:	5e                   	pop    esi
10030ffd:	5b                   	pop    ebx
10030ffe:	5d                   	pop    ebp
10030fff:	c2 04 00             	ret    0x4
