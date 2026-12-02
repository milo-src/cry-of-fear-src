
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100269b0 <.text+0x259b0>:
100269b0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100269b5:	ba a0 b4 1a 10       	mov    edx,0x101ab4a0
100269ba:	56                   	push   esi
100269bb:	8b f1                	mov    esi,ecx
100269bd:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
100269c3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100269c6:	89 10                	mov    DWORD PTR [eax],edx
100269c8:	8b 06                	mov    eax,DWORD PTR [esi]
100269ca:	ff 50 30             	call   DWORD PTR [eax+0x30]
100269cd:	8b 8e 70 01 00 00    	mov    ecx,DWORD PTR [esi+0x170]
100269d3:	85 c9                	test   ecx,ecx
100269d5:	74 10                	je     0x100269e7
100269d7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100269dc:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100269e2:	03 c1                	add    eax,ecx
100269e4:	50                   	push   eax
100269e5:	eb 05                	jmp    0x100269ec
100269e7:	68 f4 9a 1a 10       	push   0x101a9af4
100269ec:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100269ef:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100269f5:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
100269fb:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100269fe:	83 c4 08             	add    esp,0x8
10026a01:	c7 86 68 01 00 00 14 	mov    DWORD PTR [esi+0x168],0x14
10026a08:	00 00 00 
10026a0b:	c7 86 58 01 00 00 00 	mov    DWORD PTR [esi+0x158],0x0
10026a12:	00 00 00 
10026a15:	c7 86 5c 01 00 00 00 	mov    DWORD PTR [esi+0x15c],0x0
10026a1c:	00 00 00 
10026a1f:	f3 0f 10 82 68 01 00 	movss  xmm0,DWORD PTR [edx+0x168]
10026a26:	00 
10026a27:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
10026a2e:	76 06                	jbe    0x10026a36
10026a30:	f3 0f 2c c0          	cvttss2si eax,xmm0
10026a34:	eb 1c                	jmp    0x10026a52
10026a36:	0f 2e 05 60 1f 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1f60
10026a3d:	9f                   	lahf
10026a3e:	f6 c4 44             	test   ah,0x44
10026a41:	7a 0a                	jp     0x10026a4d
10026a43:	c7 86 e4 01 00 00 66 	mov    DWORD PTR [esi+0x1e4],0xfffffd66
10026a4a:	fd ff ff 
10026a4d:	b8 0d 00 00 00       	mov    eax,0xd
10026a52:	89 86 f4 01 00 00    	mov    DWORD PTR [esi+0x1f4],eax
10026a58:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
10026a5f:	c6 86 07 01 00 00 00 	mov    BYTE PTR [esi+0x107],0x0
10026a66:	75 20                	jne    0x10026a88
10026a68:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
10026a6f:	00 
10026a70:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10026a75:	b9 bc b4 1a 10       	mov    ecx,0x101ab4bc
10026a7a:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10026a80:	89 8e 10 01 00 00    	mov    DWORD PTR [esi+0x110],ecx
10026a86:	74 e8                	je     0x10026a70
10026a88:	8b 86 74 01 00 00    	mov    eax,DWORD PTR [esi+0x174]
10026a8e:	85 c0                	test   eax,eax
10026a90:	74 06                	je     0x10026a98
10026a92:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
10026a98:	c7 82 60 01 00 00 63 	mov    DWORD PTR [edx+0x160],0x63
10026a9f:	00 00 00 
10026aa2:	b9 f4 9a 1a 10       	mov    ecx,0x101a9af4
10026aa7:	c6 86 3c 01 00 00 00 	mov    BYTE PTR [esi+0x13c],0x0
10026aae:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10026ab3:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10026ab9:	89 8e 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],ecx
10026abf:	8b ce                	mov    ecx,esi
10026ac1:	5e                   	pop    esi
10026ac2:	e9 89 66 0f 00       	jmp    0x1011d150
