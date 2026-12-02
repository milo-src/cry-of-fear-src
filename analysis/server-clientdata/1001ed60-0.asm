
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001ed60 <.text+0x1dd60>:
1001ed60:	55                   	push   ebp
1001ed61:	8b ec                	mov    ebp,esp
1001ed63:	56                   	push   esi
1001ed64:	8b 75 10             	mov    esi,DWORD PTR [ebp+0x10]
1001ed67:	57                   	push   edi
1001ed68:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1001ed6b:	8b 87 28 02 00 00    	mov    eax,DWORD PTR [edi+0x228]
1001ed71:	89 46 28             	mov    DWORD PTR [esi+0x28],eax
1001ed74:	8b 87 e4 01 00 00    	mov    eax,DWORD PTR [edi+0x1e4]
1001ed7a:	89 46 40             	mov    DWORD PTR [esi+0x40],eax
1001ed7d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1001ed82:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1001ed88:	03 87 3c 01 00 00    	add    eax,DWORD PTR [edi+0x13c]
1001ed8e:	50                   	push   eax
1001ed8f:	ff 15 54 2f 22 10    	call   DWORD PTR ds:0x10222f54
1001ed95:	89 46 18             	mov    DWORD PTR [esi+0x18],eax
1001ed98:	83 c4 04             	add    esp,0x4
1001ed9b:	8b 87 44 02 00 00    	mov    eax,DWORD PTR [edi+0x244]
1001eda1:	89 46 2c             	mov    DWORD PTR [esi+0x2c],eax
1001eda4:	8b 87 48 02 00 00    	mov    eax,DWORD PTR [edi+0x248]
1001edaa:	89 46 30             	mov    DWORD PTR [esi+0x30],eax
1001edad:	8b 87 ec 01 00 00    	mov    eax,DWORD PTR [edi+0x1ec]
1001edb3:	89 46 48             	mov    DWORD PTR [esi+0x48],eax
1001edb6:	f3 0f 7e 87 88 00 00 	movq   xmm0,QWORD PTR [edi+0x88]
1001edbd:	00 
1001edbe:	66 0f d6 06          	movq   QWORD PTR [esi],xmm0
1001edc2:	8b 87 90 00 00 00    	mov    eax,DWORD PTR [edi+0x90]
1001edc8:	89 46 08             	mov    DWORD PTR [esi+0x8],eax
1001edcb:	f3 0f 7e 87 a0 00 00 	movq   xmm0,QWORD PTR [edi+0xa0]
1001edd2:	00 
1001edd3:	66 0f d6 46 0c       	movq   QWORD PTR [esi+0xc],xmm0
1001edd8:	8b 87 a8 00 00 00    	mov    eax,DWORD PTR [edi+0xa8]
1001edde:	89 46 14             	mov    DWORD PTR [esi+0x14],eax
1001ede1:	f3 0f 7e 87 f8 01 00 	movq   xmm0,QWORD PTR [edi+0x1f8]
1001ede8:	00 
1001ede9:	66 0f d6 46 34       	movq   QWORD PTR [esi+0x34],xmm0
1001edee:	8b 87 00 02 00 00    	mov    eax,DWORD PTR [edi+0x200]
1001edf4:	89 46 3c             	mov    DWORD PTR [esi+0x3c],eax
1001edf7:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1001edfd:	85 c9                	test   ecx,ecx
1001edff:	74 1d                	je     0x1001ee1e
1001ee01:	8b 01                	mov    eax,DWORD PTR [ecx]
1001ee03:	ff 50 20             	call   DWORD PTR [eax+0x20]
1001ee06:	85 c0                	test   eax,eax
1001ee08:	74 14                	je     0x1001ee1e
1001ee0a:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
1001ee11:	10 
1001ee12:	66 0f d6 46 1c       	movq   QWORD PTR [esi+0x1c],xmm0
1001ee17:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
1001ee1c:	eb 13                	jmp    0x1001ee31
1001ee1e:	f3 0f 7e 87 e8 00 00 	movq   xmm0,QWORD PTR [edi+0xe8]
1001ee25:	00 
1001ee26:	66 0f d6 46 1c       	movq   QWORD PTR [esi+0x1c],xmm0
1001ee2b:	8b 87 f0 00 00 00    	mov    eax,DWORD PTR [edi+0xf0]
1001ee31:	89 46 24             	mov    DWORD PTR [esi+0x24],eax
1001ee34:	8b 87 a4 02 00 00    	mov    eax,DWORD PTR [edi+0x2a4]
1001ee3a:	89 46 44             	mov    DWORD PTR [esi+0x44],eax
1001ee3d:	8b 87 a8 02 00 00    	mov    eax,DWORD PTR [edi+0x2a8]
1001ee43:	89 46 4c             	mov    DWORD PTR [esi+0x4c],eax
1001ee46:	8b 87 b0 02 00 00    	mov    eax,DWORD PTR [edi+0x2b0]
1001ee4c:	89 46 50             	mov    DWORD PTR [esi+0x50],eax
1001ee4f:	8b 87 ac 02 00 00    	mov    eax,DWORD PTR [edi+0x2ac]
1001ee55:	89 46 54             	mov    DWORD PTR [esi+0x54],eax
1001ee58:	f3 0f 2c 87 38 02 00 	cvttss2si eax,DWORD PTR [edi+0x238]
1001ee5f:	00 
1001ee60:	57                   	push   edi
1001ee61:	89 46 58             	mov    DWORD PTR [esi+0x58],eax
1001ee64:	ff 15 2c 31 22 10    	call   DWORD PTR ds:0x1022312c
1001ee6a:	8b d6                	mov    edx,esi
1001ee6c:	83 c4 04             	add    esp,0x4
1001ee6f:	2b d0                	sub    edx,eax
1001ee71:	8a 08                	mov    cl,BYTE PTR [eax]
1001ee73:	8d 40 01             	lea    eax,[eax+0x1]
1001ee76:	88 8c 02 8b 00 00 00 	mov    BYTE PTR [edx+eax*1+0x8b],cl
1001ee7d:	84 c9                	test   cl,cl
1001ee7f:	75 f0                	jne    0x1001ee71
1001ee81:	8b 87 94 02 00 00    	mov    eax,DWORD PTR [edi+0x294]
1001ee87:	89 46 5c             	mov    DWORD PTR [esi+0x5c],eax
1001ee8a:	8b 87 98 02 00 00    	mov    eax,DWORD PTR [edi+0x298]
1001ee90:	89 46 60             	mov    DWORD PTR [esi+0x60],eax
1001ee93:	8b 87 9c 02 00 00    	mov    eax,DWORD PTR [edi+0x29c]
1001ee99:	89 46 64             	mov    DWORD PTR [esi+0x64],eax
1001ee9c:	8b 87 a0 02 00 00    	mov    eax,DWORD PTR [edi+0x2a0]
1001eea2:	89 86 84 00 00 00    	mov    DWORD PTR [esi+0x84],eax
1001eea8:	8b 87 8c 02 00 00    	mov    eax,DWORD PTR [edi+0x28c]
1001eeae:	85 c0                	test   eax,eax
1001eeb0:	75 12                	jne    0x1001eec4
1001eeb2:	50                   	push   eax
1001eeb3:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1001eeb9:	83 c4 04             	add    esp,0x4
1001eebc:	85 c0                	test   eax,eax
1001eebe:	0f 84 4d 01 00 00    	je     0x1001f011
1001eec4:	8b 78 7c             	mov    edi,DWORD PTR [eax+0x7c]
1001eec7:	85 ff                	test   edi,edi
1001eec9:	0f 84 42 01 00 00    	je     0x1001f011
1001eecf:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1001eed2:	0f 57 c0             	xorps  xmm0,xmm0
1001eed5:	8b 80 74 02 00 00    	mov    eax,DWORD PTR [eax+0x274]
1001eedb:	89 86 b8 01 00 00    	mov    DWORD PTR [esi+0x1b8],eax
1001eee1:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1001eee4:	8b 80 78 02 00 00    	mov    eax,DWORD PTR [eax+0x278]
1001eeea:	89 86 bc 01 00 00    	mov    DWORD PTR [esi+0x1bc],eax
1001eef0:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1001eef3:	8b 80 7c 02 00 00    	mov    eax,DWORD PTR [eax+0x27c]
1001eef9:	89 86 c0 01 00 00    	mov    DWORD PTR [esi+0x1c0],eax
1001eeff:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1001ef02:	8b 80 8c 02 00 00    	mov    eax,DWORD PTR [eax+0x28c]
1001ef08:	89 86 d0 01 00 00    	mov    DWORD PTR [esi+0x1d0],eax
1001ef0e:	8b 87 2c 25 00 00    	mov    eax,DWORD PTR [edi+0x252c]
1001ef14:	85 c0                	test   eax,eax
1001ef16:	74 08                	je     0x1001ef20
1001ef18:	f3 0f 10 80 18 01 00 	movss  xmm0,DWORD PTR [eax+0x118]
1001ef1f:	00 
1001ef20:	f3 0f 11 86 d4 01 00 	movss  DWORD PTR [esi+0x1d4],xmm0
1001ef27:	00 
1001ef28:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1001ef2b:	8b 80 94 02 00 00    	mov    eax,DWORD PTR [eax+0x294]
1001ef31:	89 86 d8 01 00 00    	mov    DWORD PTR [esi+0x1d8],eax
1001ef37:	8b 87 2c 25 00 00    	mov    eax,DWORD PTR [edi+0x252c]
1001ef3d:	85 c0                	test   eax,eax
1001ef3f:	0f 84 a1 00 00 00    	je     0x1001efe6
1001ef45:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1001ef48:	ba d4 96 1a 10       	mov    edx,0x101a96d4
1001ef4d:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
1001ef53:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
1001ef59:	f7 d9                	neg    ecx
1001ef5b:	1b c9                	sbb    ecx,ecx
1001ef5d:	23 c8                	and    ecx,eax
1001ef5f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1001ef64:	8b 09                	mov    ecx,DWORD PTR [ecx]
1001ef66:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1001ef6c:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
1001ef70:	8a 01                	mov    al,BYTE PTR [ecx]
1001ef72:	3a 02                	cmp    al,BYTE PTR [edx]
1001ef74:	75 1a                	jne    0x1001ef90
1001ef76:	84 c0                	test   al,al
1001ef78:	74 12                	je     0x1001ef8c
1001ef7a:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
1001ef7d:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
1001ef80:	75 0e                	jne    0x1001ef90
1001ef82:	83 c1 02             	add    ecx,0x2
1001ef85:	83 c2 02             	add    edx,0x2
1001ef88:	84 c0                	test   al,al
1001ef8a:	75 e4                	jne    0x1001ef70
1001ef8c:	33 c0                	xor    eax,eax
1001ef8e:	eb 05                	jmp    0x1001ef95
1001ef90:	1b c0                	sbb    eax,eax
1001ef92:	83 c8 01             	or     eax,0x1
1001ef95:	85 c0                	test   eax,eax
1001ef97:	75 2c                	jne    0x1001efc5
1001ef99:	6a 09                	push   0x9
1001ef9b:	8b cf                	mov    ecx,edi
1001ef9d:	e8 6e 13 0c 00       	call   0x100e0310
1001efa2:	85 c0                	test   eax,eax
1001efa4:	74 1f                	je     0x1001efc5
1001efa6:	80 b8 00 02 00 00 00 	cmp    BYTE PTR [eax+0x200],0x0
1001efad:	74 0c                	je     0x1001efbb
1001efaf:	c7 86 c4 01 00 00 00 	mov    DWORD PTR [esi+0x1c4],0x3f800000
1001efb6:	00 80 3f 
1001efb9:	eb 0a                	jmp    0x1001efc5
1001efbb:	c7 86 c4 01 00 00 00 	mov    DWORD PTR [esi+0x1c4],0x0
1001efc2:	00 00 00 
1001efc5:	8b 87 2c 25 00 00    	mov    eax,DWORD PTR [edi+0x252c]
1001efcb:	8b 80 9c 01 00 00    	mov    eax,DWORD PTR [eax+0x19c]
1001efd1:	89 86 c8 01 00 00    	mov    DWORD PTR [esi+0x1c8],eax
1001efd7:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1001efda:	8b 80 88 02 00 00    	mov    eax,DWORD PTR [eax+0x288]
1001efe0:	89 86 cc 01 00 00    	mov    DWORD PTR [esi+0x1cc],eax
1001efe6:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1001efe9:	f3 0f 7e 80 68 02 00 	movq   xmm0,QWORD PTR [eax+0x268]
1001eff0:	00 
1001eff1:	66 0f d6 86 ac 01 00 	movq   QWORD PTR [esi+0x1ac],xmm0
1001eff8:	00 
1001eff9:	8b 80 70 02 00 00    	mov    eax,DWORD PTR [eax+0x270]
1001efff:	89 86 b4 01 00 00    	mov    DWORD PTR [esi+0x1b4],eax
1001f005:	8b 87 c4 00 00 00    	mov    eax,DWORD PTR [edi+0xc4]
1001f00b:	89 86 dc 01 00 00    	mov    DWORD PTR [esi+0x1dc],eax
1001f011:	5f                   	pop    edi
1001f012:	5e                   	pop    esi
1001f013:	5d                   	pop    ebp
1001f014:	c3                   	ret
