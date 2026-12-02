
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10110980 <.text+0x10f980>:
10110980:	57                   	push   edi
10110981:	8b f9                	mov    edi,ecx
10110983:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10110986:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1011098d:	00 00 00 
10110990:	8b 8f e0 00 00 00    	mov    ecx,DWORD PTR [edi+0xe0]
10110996:	c7 87 80 00 00 00 90 	mov    DWORD PTR [edi+0x80],0x1010e190
1011099d:	e1 10 10 
101109a0:	c7 47 78 80 da 10 10 	mov    DWORD PTR [edi+0x78],0x1010da80
101109a7:	c7 87 dc 00 00 00 00 	mov    DWORD PTR [edi+0xdc],0x0
101109ae:	00 00 00 
101109b1:	83 f9 10             	cmp    ecx,0x10
101109b4:	7e 37                	jle    0x101109ed
101109b6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101109bb:	51                   	push   ecx
101109bc:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
101109bf:	6a 10                	push   0x10
101109c1:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
101109c7:	03 81 d0 01 00 00    	add    eax,DWORD PTR [ecx+0x1d0]
101109cd:	50                   	push   eax
101109ce:	68 20 0a 1e 10       	push   0x101e0a20
101109d3:	6a 01                	push   0x1
101109d5:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
101109db:	83 c4 14             	add    esp,0x14
101109de:	c7 87 e0 00 00 00 10 	mov    DWORD PTR [edi+0xe0],0x10
101109e5:	00 00 00 
101109e8:	b9 10 00 00 00       	mov    ecx,0x10
101109ed:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101109f0:	f7 80 a4 01 00 00 00 	test   DWORD PTR [eax+0x1a4],0x20000000
101109f7:	00 00 20 
101109fa:	75 0a                	jne    0x10110a06
101109fc:	c7 87 8c 01 00 00 03 	mov    DWORD PTR [edi+0x18c],0x3
10110a03:	00 00 00 
10110a06:	56                   	push   esi
10110a07:	33 c0                	xor    eax,eax
10110a09:	8d 70 01             	lea    esi,[eax+0x1]
10110a0c:	3b ce                	cmp    ecx,esi
10110a0e:	7e 4a                	jle    0x10110a5a
10110a10:	8d 97 30 01 00 00    	lea    edx,[edi+0x130]
10110a16:	66 66 0f 1f 84 00 00 	data16 nop WORD PTR [eax+eax*1+0x0]
10110a1d:	00 00 00 
10110a20:	f3 0f 10 0a          	movss  xmm1,DWORD PTR [edx]
10110a24:	f3 0f 10 42 fc       	movss  xmm0,DWORD PTR [edx-0x4]
10110a29:	0f 2f c1             	comiss xmm0,xmm1
10110a2c:	76 1a                	jbe    0x10110a48
10110a2e:	8b 42 bc             	mov    eax,DWORD PTR [edx-0x44]
10110a31:	8b 4a c0             	mov    ecx,DWORD PTR [edx-0x40]
10110a34:	89 42 c0             	mov    DWORD PTR [edx-0x40],eax
10110a37:	b8 01 00 00 00       	mov    eax,0x1
10110a3c:	f3 0f 11 02          	movss  DWORD PTR [edx],xmm0
10110a40:	89 4a bc             	mov    DWORD PTR [edx-0x44],ecx
10110a43:	f3 0f 11 4a fc       	movss  DWORD PTR [edx-0x4],xmm1
10110a48:	8b 8f e0 00 00 00    	mov    ecx,DWORD PTR [edi+0xe0]
10110a4e:	46                   	inc    esi
10110a4f:	83 c2 04             	add    edx,0x4
10110a52:	3b f1                	cmp    esi,ecx
10110a54:	7c ca                	jl     0x10110a20
10110a56:	85 c0                	test   eax,eax
10110a58:	75 ad                	jne    0x10110a07
10110a5a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10110a5d:	5e                   	pop    esi
10110a5e:	f6 80 a4 01 00 00 10 	test   BYTE PTR [eax+0x1a4],0x10
10110a65:	74 1a                	je     0x10110a81
10110a67:	57                   	push   edi
10110a68:	c7 47 78 00 5b 11 10 	mov    DWORD PTR [edi+0x78],0x10115b00
10110a6f:	c7 87 80 00 00 00 00 	mov    DWORD PTR [edi+0x80],0x0
10110a76:	00 00 00 
10110a79:	e8 d2 3d fb ff       	call   0x100c4850
10110a7e:	83 c4 04             	add    esp,0x4
10110a81:	5f                   	pop    edi
10110a82:	c3                   	ret
