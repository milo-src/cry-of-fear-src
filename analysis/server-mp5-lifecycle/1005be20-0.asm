
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005be20 <.text+0x5ae20>:
1005be20:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005be25:	ba 84 44 1b 10       	mov    edx,0x101b4484
1005be2a:	56                   	push   esi
1005be2b:	8b f1                	mov    esi,ecx
1005be2d:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
1005be33:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005be36:	89 10                	mov    DWORD PTR [eax],edx
1005be38:	8b 06                	mov    eax,DWORD PTR [esi]
1005be3a:	ff 50 30             	call   DWORD PTR [eax+0x30]
1005be3d:	8b 8e 70 01 00 00    	mov    ecx,DWORD PTR [esi+0x170]
1005be43:	85 c9                	test   ecx,ecx
1005be45:	74 10                	je     0x1005be57
1005be47:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005be4c:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1005be52:	03 c1                	add    eax,ecx
1005be54:	50                   	push   eax
1005be55:	eb 05                	jmp    0x1005be5c
1005be57:	68 90 44 1b 10       	push   0x101b4490
1005be5c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005be5f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005be65:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1005be6b:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1005be6e:	83 c4 08             	add    esp,0x8
1005be71:	c7 86 68 01 00 00 1b 	mov    DWORD PTR [esi+0x168],0x1b
1005be78:	00 00 00 
1005be7b:	c7 86 58 01 00 00 0e 	mov    DWORD PTR [esi+0x158],0xe
1005be82:	00 00 00 
1005be85:	c7 86 5c 01 00 00 0e 	mov    DWORD PTR [esi+0x15c],0xe
1005be8c:	00 00 00 
1005be8f:	f3 0f 10 82 68 01 00 	movss  xmm0,DWORD PTR [edx+0x168]
1005be96:	00 
1005be97:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
1005be9e:	76 06                	jbe    0x1005bea6
1005bea0:	f3 0f 2c c0          	cvttss2si eax,xmm0
1005bea4:	eb 1c                	jmp    0x1005bec2
1005bea6:	0f 2e 05 60 1f 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1f60
1005bead:	9f                   	lahf
1005beae:	f6 c4 44             	test   ah,0x44
1005beb1:	7a 0a                	jp     0x1005bebd
1005beb3:	c7 86 e4 01 00 00 66 	mov    DWORD PTR [esi+0x1e4],0xfffffd66
1005beba:	fd ff ff 
1005bebd:	b8 2c 01 00 00       	mov    eax,0x12c
1005bec2:	89 86 f4 01 00 00    	mov    DWORD PTR [esi+0x1f4],eax
1005bec8:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
1005becf:	c7 86 98 01 00 00 33 	mov    DWORD PTR [esi+0x198],0x3eb33333
1005bed6:	33 b3 3e 
1005bed9:	75 1d                	jne    0x1005bef8
1005bedb:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
1005bee0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005bee5:	b9 b0 44 1b 10       	mov    ecx,0x101b44b0
1005beea:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1005bef0:	89 8e 10 01 00 00    	mov    DWORD PTR [esi+0x110],ecx
1005bef6:	74 e8                	je     0x1005bee0
1005bef8:	8b 86 74 01 00 00    	mov    eax,DWORD PTR [esi+0x174]
1005befe:	85 c0                	test   eax,eax
1005bf00:	74 06                	je     0x1005bf08
1005bf02:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
1005bf08:	c7 82 60 01 00 00 63 	mov    DWORD PTR [edx+0x160],0x63
1005bf0f:	00 00 00 
1005bf12:	b9 90 44 1b 10       	mov    ecx,0x101b4490
1005bf17:	c6 86 3c 01 00 00 01 	mov    BYTE PTR [esi+0x13c],0x1
1005bf1e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005bf23:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1005bf29:	89 8e 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],ecx
1005bf2f:	8b ce                	mov    ecx,esi
1005bf31:	5e                   	pop    esi
1005bf32:	e9 19 12 0c 00       	jmp    0x1011d150
