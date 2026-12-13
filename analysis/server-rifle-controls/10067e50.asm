
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10067e50 <.text+0x66e50>:
10067e50:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10067e55:	ba 6c 76 1b 10       	mov    edx,0x101b766c
10067e5a:	56                   	push   esi
10067e5b:	8b f1                	mov    esi,ecx
10067e5d:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
10067e63:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10067e66:	89 10                	mov    DWORD PTR [eax],edx
10067e68:	8b 06                	mov    eax,DWORD PTR [esi]
10067e6a:	ff 50 30             	call   DWORD PTR [eax+0x30]
10067e6d:	8b 8e 70 01 00 00    	mov    ecx,DWORD PTR [esi+0x170]
10067e73:	85 c9                	test   ecx,ecx
10067e75:	74 10                	je     0x10067e87
10067e77:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10067e7c:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10067e82:	03 c1                	add    eax,ecx
10067e84:	50                   	push   eax
10067e85:	eb 05                	jmp    0x10067e8c
10067e87:	68 7c 76 1b 10       	push   0x101b767c
10067e8c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10067e8f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10067e95:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10067e9b:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10067e9e:	83 c4 08             	add    esp,0x8
10067ea1:	c7 86 68 01 00 00 0b 	mov    DWORD PTR [esi+0x168],0xb
10067ea8:	00 00 00 
10067eab:	c7 86 58 01 00 00 01 	mov    DWORD PTR [esi+0x158],0x1
10067eb2:	00 00 00 
10067eb5:	c7 86 5c 01 00 00 02 	mov    DWORD PTR [esi+0x15c],0x2
10067ebc:	00 00 00 
10067ebf:	f3 0f 10 82 68 01 00 	movss  xmm0,DWORD PTR [edx+0x168]
10067ec6:	00 
10067ec7:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
10067ece:	76 06                	jbe    0x10067ed6
10067ed0:	f3 0f 2c c0          	cvttss2si eax,xmm0
10067ed4:	eb 1c                	jmp    0x10067ef2
10067ed6:	0f 2e 05 60 1f 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1f60
10067edd:	9f                   	lahf
10067ede:	f6 c4 44             	test   ah,0x44
10067ee1:	7a 0a                	jp     0x10067eed
10067ee3:	c7 86 e4 01 00 00 66 	mov    DWORD PTR [esi+0x1e4],0xfffffd66
10067eea:	fd ff ff 
10067eed:	b8 05 00 00 00       	mov    eax,0x5
10067ef2:	89 86 f4 01 00 00    	mov    DWORD PTR [esi+0x1f4],eax
10067ef8:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
10067eff:	c7 86 98 01 00 00 00 	mov    DWORD PTR [esi+0x198],0x40a00000
10067f06:	00 a0 40 
10067f09:	c6 86 3c 01 00 00 01 	mov    BYTE PTR [esi+0x13c],0x1
10067f10:	75 26                	jne    0x10067f38
10067f12:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
10067f16:	66 66 0f 1f 84 00 00 	data16 nop WORD PTR [eax+eax*1+0x0]
10067f1d:	00 00 00 
10067f20:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10067f25:	b9 a0 76 1b 10       	mov    ecx,0x101b76a0
10067f2a:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10067f30:	89 8e 10 01 00 00    	mov    DWORD PTR [esi+0x110],ecx
10067f36:	74 e8                	je     0x10067f20
10067f38:	8b 86 74 01 00 00    	mov    eax,DWORD PTR [esi+0x174]
10067f3e:	85 c0                	test   eax,eax
10067f40:	74 06                	je     0x10067f48
10067f42:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
10067f48:	c7 82 60 01 00 00 63 	mov    DWORD PTR [edx+0x160],0x63
10067f4f:	00 00 00 
10067f52:	b9 7c 76 1b 10       	mov    ecx,0x101b767c
10067f57:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10067f5c:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10067f62:	89 8e 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],ecx
10067f68:	8b ce                	mov    ecx,esi
10067f6a:	5e                   	pop    esi
10067f6b:	e9 e0 51 0b 00       	jmp    0x1011d150
