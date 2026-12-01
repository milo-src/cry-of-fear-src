
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10075d70 <.text+0x74d70>:
10075d70:	55                   	push   ebp
10075d71:	8b ec                	mov    ebp,esp
10075d73:	56                   	push   esi
10075d74:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10075d77:	57                   	push   edi
10075d78:	8b f9                	mov    edi,ecx
10075d7a:	85 f6                	test   esi,esi
10075d7c:	0f 84 78 01 00 00    	je     0x10075efa
10075d82:	8b 06                	mov    eax,DWORD PTR [esi]
10075d84:	8b ce                	mov    ecx,esi
10075d86:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
10075d8c:	85 c0                	test   eax,eax
10075d8e:	0f 84 66 01 00 00    	je     0x10075efa
10075d94:	56                   	push   esi
10075d95:	ff b7 7c 01 00 00    	push   DWORD PTR [edi+0x17c]
10075d9b:	e8 c0 32 0a 00       	call   0x10119060
10075da0:	83 c4 08             	add    esp,0x8
10075da3:	85 c0                	test   eax,eax
10075da5:	0f 84 4f 01 00 00    	je     0x10075efa
10075dab:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10075db0:	f3 0f 10 87 80 01 00 	movss  xmm0,DWORD PTR [edi+0x180]
10075db7:	00 
10075db8:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
10075dbb:	0f 87 39 01 00 00    	ja     0x10075efa
10075dc1:	ff 76 04             	push   DWORD PTR [esi+0x4]
10075dc4:	e8 17 c8 f9 ff       	call   0x100125e0
10075dc9:	83 c4 04             	add    esp,0x4
10075dcc:	85 c0                	test   eax,eax
10075dce:	0f 84 26 01 00 00    	je     0x10075efa
10075dd4:	8b 8f 84 01 00 00    	mov    ecx,DWORD PTR [edi+0x184]
10075dda:	83 f9 04             	cmp    ecx,0x4
10075ddd:	0f 87 fe 00 00 00    	ja     0x10075ee1
10075de3:	ff 24 8d 00 5f 07 10 	jmp    DWORD PTR [ecx*4+0x10075f00]
10075dea:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10075ded:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10075df3:	6a 00                	push   0x0
10075df5:	ff 35 c8 65 22 10    	push   DWORD PTR ds:0x102265c8
10075dfb:	6a 01                	push   0x1
10075dfd:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10075e03:	6a 01                	push   0x1
10075e05:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10075e0b:	68 60 a8 1b 10       	push   0x101ba860
10075e10:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10075e16:	83 c4 18             	add    esp,0x18
10075e19:	e9 bd 00 00 00       	jmp    0x10075edb
10075e1e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10075e21:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10075e27:	6a 00                	push   0x0
10075e29:	ff 35 c8 65 22 10    	push   DWORD PTR ds:0x102265c8
10075e2f:	6a 01                	push   0x1
10075e31:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10075e37:	6a 02                	push   0x2
10075e39:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10075e3f:	68 a8 ab 1b 10       	push   0x101baba8
10075e44:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10075e4a:	83 c4 18             	add    esp,0x18
10075e4d:	e9 89 00 00 00       	jmp    0x10075edb
10075e52:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10075e55:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10075e5b:	6a 00                	push   0x0
10075e5d:	ff 35 c8 65 22 10    	push   DWORD PTR ds:0x102265c8
10075e63:	6a 01                	push   0x1
10075e65:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10075e6b:	6a 03                	push   0x3
10075e6d:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10075e73:	68 c8 ab 1b 10       	push   0x101babc8
10075e78:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10075e7e:	83 c4 18             	add    esp,0x18
10075e81:	eb 58                	jmp    0x10075edb
10075e83:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10075e86:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10075e8c:	6a 00                	push   0x0
10075e8e:	ff 35 c8 65 22 10    	push   DWORD PTR ds:0x102265c8
10075e94:	6a 01                	push   0x1
10075e96:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10075e9c:	6a 04                	push   0x4
10075e9e:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10075ea4:	68 e8 ab 1b 10       	push   0x101babe8
10075ea9:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10075eaf:	83 c4 18             	add    esp,0x18
10075eb2:	eb 27                	jmp    0x10075edb
10075eb4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10075eb7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10075ebd:	6a 00                	push   0x0
10075ebf:	ff 35 84 65 22 10    	push   DWORD PTR ds:0x10226584
10075ec5:	6a 01                	push   0x1
10075ec7:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10075ecd:	68 04 ac 1b 10       	push   0x101bac04
10075ed2:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10075ed8:	83 c4 14             	add    esp,0x14
10075edb:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10075ee1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10075ee6:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10075eea:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10075ef1:	10 
10075ef2:	f3 0f 11 87 80 01 00 	movss  DWORD PTR [edi+0x180],xmm0
10075ef9:	00 
10075efa:	5f                   	pop    edi
10075efb:	5e                   	pop    esi
10075efc:	5d                   	pop    ebp
10075efd:	c2 10 00             	ret    0x10
