
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10044f40 <.text+0x43f40>:
10044f40:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10044f45:	ba e0 02 1b 10       	mov    edx,0x101b02e0
10044f4a:	56                   	push   esi
10044f4b:	8b f1                	mov    esi,ecx
10044f4d:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
10044f53:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10044f56:	89 10                	mov    DWORD PTR [eax],edx
10044f58:	8b 06                	mov    eax,DWORD PTR [esi]
10044f5a:	ff 50 30             	call   DWORD PTR [eax+0x30]
10044f5d:	8b 8e 70 01 00 00    	mov    ecx,DWORD PTR [esi+0x170]
10044f63:	85 c9                	test   ecx,ecx
10044f65:	74 10                	je     0x10044f77
10044f67:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10044f6c:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10044f72:	03 c1                	add    eax,ecx
10044f74:	50                   	push   eax
10044f75:	eb 05                	jmp    0x10044f7c
10044f77:	68 ec 02 1b 10       	push   0x101b02ec
10044f7c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10044f7f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10044f85:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10044f8b:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10044f8e:	83 c4 08             	add    esp,0x8
10044f91:	c7 86 68 01 00 00 1a 	mov    DWORD PTR [esi+0x168],0x1a
10044f98:	00 00 00 
10044f9b:	f3 0f 10 82 68 01 00 	movss  xmm0,DWORD PTR [edx+0x168]
10044fa2:	00 
10044fa3:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
10044faa:	76 06                	jbe    0x10044fb2
10044fac:	f3 0f 2c c0          	cvttss2si eax,xmm0
10044fb0:	eb 1c                	jmp    0x10044fce
10044fb2:	0f 2e 05 60 1f 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1f60
10044fb9:	9f                   	lahf
10044fba:	f6 c4 44             	test   ah,0x44
10044fbd:	7a 0a                	jp     0x10044fc9
10044fbf:	c7 86 e4 01 00 00 66 	mov    DWORD PTR [esi+0x1e4],0xfffffd66
10044fc6:	fd ff ff 
10044fc9:	b8 0a 00 00 00       	mov    eax,0xa
10044fce:	89 86 f4 01 00 00    	mov    DWORD PTR [esi+0x1f4],eax
10044fd4:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
10044fdb:	c7 86 98 01 00 00 9a 	mov    DWORD PTR [esi+0x198],0x4019999a
10044fe2:	99 19 40 
10044fe5:	c7 86 58 01 00 00 1e 	mov    DWORD PTR [esi+0x158],0x1e
10044fec:	00 00 00 
10044fef:	c7 86 5c 01 00 00 1f 	mov    DWORD PTR [esi+0x15c],0x1f
10044ff6:	00 00 00 
10044ff9:	75 1d                	jne    0x10045018
10044ffb:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
10045000:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10045005:	b9 0c 03 1b 10       	mov    ecx,0x101b030c
1004500a:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10045010:	89 8e 10 01 00 00    	mov    DWORD PTR [esi+0x110],ecx
10045016:	74 e8                	je     0x10045000
10045018:	8b 86 74 01 00 00    	mov    eax,DWORD PTR [esi+0x174]
1004501e:	85 c0                	test   eax,eax
10045020:	74 06                	je     0x10045028
10045022:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
10045028:	c7 82 60 01 00 00 63 	mov    DWORD PTR [edx+0x160],0x63
1004502f:	00 00 00 
10045032:	b9 ec 02 1b 10       	mov    ecx,0x101b02ec
10045037:	c6 86 3c 01 00 00 01 	mov    BYTE PTR [esi+0x13c],0x1
1004503e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10045043:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10045049:	89 8e 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],ecx
1004504f:	8b ce                	mov    ecx,esi
10045051:	5e                   	pop    esi
10045052:	e9 f9 80 0d 00       	jmp    0x1011d150
