
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100fccc0 <.text+0xfbcc0>:
100fccc0:	55                   	push   ebp
100fccc1:	8b ec                	mov    ebp,esp
100fccc3:	83 ec 08             	sub    esp,0x8
100fccc6:	53                   	push   ebx
100fccc7:	8b d9                	mov    ebx,ecx
100fccc9:	56                   	push   esi
100fccca:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100fcccd:	f3 0f 10 80 64 01 00 	movss  xmm0,DWORD PTR [eax+0x164]
100fccd4:	00 
100fccd5:	f3 0f 59 05 e0 1e 1a 	mulss  xmm0,DWORD PTR ds:0x101a1ee0
100fccdc:	10 
100fccdd:	f3 0f 2c c8          	cvttss2si ecx,xmm0
100fcce1:	89 8b f4 00 00 00    	mov    DWORD PTR [ebx+0xf4],ecx
100fcce7:	83 f9 64             	cmp    ecx,0x64
100fccea:	7e 11                	jle    0x100fccfd
100fccec:	c7 83 f4 00 00 00 64 	mov    DWORD PTR [ebx+0xf4],0x64
100fccf3:	00 00 00 
100fccf6:	b9 64 00 00 00       	mov    ecx,0x64
100fccfb:	eb 10                	jmp    0x100fcd0d
100fccfd:	85 c9                	test   ecx,ecx
100fccff:	79 0c                	jns    0x100fcd0d
100fcd01:	c7 83 f4 00 00 00 00 	mov    DWORD PTR [ebx+0xf4],0x0
100fcd08:	00 00 00 
100fcd0b:	33 c9                	xor    ecx,ecx
100fcd0d:	8b 83 e0 00 00 00    	mov    eax,DWORD PTR [ebx+0xe0]
100fcd13:	57                   	push   edi
100fcd14:	8d bb e0 00 00 00    	lea    edi,[ebx+0xe0]
100fcd1a:	85 c0                	test   eax,eax
100fcd1c:	0f 84 c3 00 00 00    	je     0x100fcde5
100fcd22:	83 f8 1b             	cmp    eax,0x1b
100fcd25:	0f 8f ba 00 00 00    	jg     0x100fcde5
100fcd2b:	6b c0 64             	imul   eax,eax,0x64
100fcd2e:	b9 19 00 00 00       	mov    ecx,0x19
100fcd33:	ba 65 00 00 00       	mov    edx,0x65
100fcd38:	8d b0 84 8e 21 10    	lea    esi,[eax+0x10218e84]
100fcd3e:	f3 a5                	rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
100fcd40:	8b 8b f0 00 00 00    	mov    ecx,DWORD PTR [ebx+0xf0]
100fcd46:	89 4d f8             	mov    DWORD PTR [ebp-0x8],ecx
100fcd49:	85 c9                	test   ecx,ecx
100fcd4b:	7e 0a                	jle    0x100fcd57
100fcd4d:	8b c2                	mov    eax,edx
100fcd4f:	2b c1                	sub    eax,ecx
100fcd51:	c1 e0 06             	shl    eax,0x6
100fcd54:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
100fcd57:	8b b3 ec 00 00 00    	mov    esi,DWORD PTR [ebx+0xec]
100fcd5d:	85 f6                	test   esi,esi
100fcd5f:	7e 09                	jle    0x100fcd6a
100fcd61:	8b c2                	mov    eax,edx
100fcd63:	2b c6                	sub    eax,esi
100fcd65:	c1 e0 06             	shl    eax,0x6
100fcd68:	8b f0                	mov    esi,eax
100fcd6a:	8b 83 f8 00 00 00    	mov    eax,DWORD PTR [ebx+0xf8]
100fcd70:	8d 04 80             	lea    eax,[eax+eax*4]
100fcd73:	03 c0                	add    eax,eax
100fcd75:	89 83 f8 00 00 00    	mov    DWORD PTR [ebx+0xf8],eax
100fcd7b:	8b 83 f4 00 00 00    	mov    eax,DWORD PTR [ebx+0xf4]
100fcd81:	8d 0c 80             	lea    ecx,[eax+eax*4]
100fcd84:	8b 83 fc 00 00 00    	mov    eax,DWORD PTR [ebx+0xfc]
100fcd8a:	03 c9                	add    ecx,ecx
100fcd8c:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100fcd8f:	89 8b f4 00 00 00    	mov    DWORD PTR [ebx+0xf4],ecx
100fcd95:	85 c0                	test   eax,eax
100fcd97:	7e 0e                	jle    0x100fcda7
100fcd99:	8b c2                	mov    eax,edx
100fcd9b:	2b 83 fc 00 00 00    	sub    eax,DWORD PTR [ebx+0xfc]
100fcda1:	c1 e0 06             	shl    eax,0x6
100fcda4:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100fcda7:	8b bb 00 01 00 00    	mov    edi,DWORD PTR [ebx+0x100]
100fcdad:	85 ff                	test   edi,edi
100fcdaf:	7e 07                	jle    0x100fcdb8
100fcdb1:	2b d7                	sub    edx,edi
100fcdb3:	c1 e2 06             	shl    edx,0x6
100fcdb6:	8b fa                	mov    edi,edx
100fcdb8:	8b 83 08 01 00 00    	mov    eax,DWORD PTR [ebx+0x108]
100fcdbe:	c1 e0 08             	shl    eax,0x8
100fcdc1:	89 83 08 01 00 00    	mov    DWORD PTR [ebx+0x108],eax
100fcdc7:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
100fcdca:	89 83 30 01 00 00    	mov    DWORD PTR [ebx+0x130],eax
100fcdd0:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
100fcdd3:	89 bb 34 01 00 00    	mov    DWORD PTR [ebx+0x134],edi
100fcdd9:	89 b3 20 01 00 00    	mov    DWORD PTR [ebx+0x120],esi
100fcddf:	89 83 24 01 00 00    	mov    DWORD PTR [ebx+0x124],eax
100fcde5:	8b 83 30 01 00 00    	mov    eax,DWORD PTR [ebx+0x130]
100fcdeb:	89 83 fc 00 00 00    	mov    DWORD PTR [ebx+0xfc],eax
100fcdf1:	c7 83 00 01 00 00 00 	mov    DWORD PTR [ebx+0x100],0x0
100fcdf8:	00 00 00 
100fcdfb:	85 c0                	test   eax,eax
100fcdfd:	74 06                	je     0x100fce05
100fcdff:	8b 8b f8 00 00 00    	mov    ecx,DWORD PTR [ebx+0xf8]
100fce05:	89 8b 2c 01 00 00    	mov    DWORD PTR [ebx+0x12c],ecx
100fce0b:	8b bb 20 01 00 00    	mov    edi,DWORD PTR [ebx+0x120]
100fce11:	89 bb ec 00 00 00    	mov    DWORD PTR [ebx+0xec],edi
100fce17:	c7 83 f0 00 00 00 00 	mov    DWORD PTR [ebx+0xf0],0x0
100fce1e:	00 00 00 
100fce21:	85 ff                	test   edi,edi
100fce23:	74 08                	je     0x100fce2d
100fce25:	8b b3 e8 00 00 00    	mov    esi,DWORD PTR [ebx+0xe8]
100fce2b:	eb 06                	jmp    0x100fce33
100fce2d:	8b b3 e4 00 00 00    	mov    esi,DWORD PTR [ebx+0xe4]
100fce33:	89 b3 1c 01 00 00    	mov    DWORD PTR [ebx+0x11c],esi
100fce39:	85 f6                	test   esi,esi
100fce3b:	75 0f                	jne    0x100fce4c
100fce3d:	c7 83 1c 01 00 00 64 	mov    DWORD PTR [ebx+0x11c],0x64
100fce44:	00 00 00 
100fce47:	be 64 00 00 00       	mov    esi,0x64
100fce4c:	8b c6                	mov    eax,esi
100fce4e:	c7 83 3c 01 00 00 00 	mov    DWORD PTR [ebx+0x13c],0x0
100fce55:	00 00 00 
100fce58:	c1 e0 08             	shl    eax,0x8
100fce5b:	89 83 28 01 00 00    	mov    DWORD PTR [ebx+0x128],eax
100fce61:	8b c1                	mov    eax,ecx
100fce63:	c1 e0 08             	shl    eax,0x8
100fce66:	89 83 38 01 00 00    	mov    DWORD PTR [ebx+0x138],eax
100fce6c:	8b 83 08 01 00 00    	mov    eax,DWORD PTR [ebx+0x108]
100fce72:	99                   	cdq
100fce73:	33 c2                	xor    eax,edx
100fce75:	c7 83 18 01 00 00 01 	mov    DWORD PTR [ebx+0x118],0x1
100fce7c:	00 00 00 
100fce7f:	2b c2                	sub    eax,edx
100fce81:	83 bb 14 01 00 00 00 	cmp    DWORD PTR [ebx+0x114],0x0
100fce88:	89 83 08 01 00 00    	mov    DWORD PTR [ebx+0x108],eax
100fce8e:	74 29                	je     0x100fceb9
100fce90:	8b 8b e8 00 00 00    	mov    ecx,DWORD PTR [ebx+0xe8]
100fce96:	b8 ff 00 00 00       	mov    eax,0xff
100fce9b:	2b c1                	sub    eax,ecx
100fce9d:	99                   	cdq
100fce9e:	f7 bb 14 01 00 00    	idiv   DWORD PTR [ebx+0x114]
100fcea4:	03 c1                	add    eax,ecx
100fcea6:	b9 ff 00 00 00       	mov    ecx,0xff
100fceab:	3d ff 00 00 00       	cmp    eax,0xff
100fceb0:	0f 4f c1             	cmovg  eax,ecx
100fceb3:	89 83 e4 00 00 00    	mov    DWORD PTR [ebx+0xe4],eax
100fceb9:	85 ff                	test   edi,edi
100fcebb:	5f                   	pop    edi
100fcebc:	75 1b                	jne    0x100fced9
100fcebe:	83 bb 24 01 00 00 00 	cmp    DWORD PTR [ebx+0x124],0x0
100fcec5:	75 12                	jne    0x100fced9
100fcec7:	83 bb 04 01 00 00 00 	cmp    DWORD PTR [ebx+0x104],0x0
100fcece:	74 18                	je     0x100fcee8
100fced0:	83 bb 0c 01 00 00 00 	cmp    DWORD PTR [ebx+0x10c],0x0
100fced7:	74 0f                	je     0x100fcee8
100fced9:	83 fe 64             	cmp    esi,0x64
100fcedc:	75 0a                	jne    0x100fcee8
100fcede:	c7 83 1c 01 00 00 65 	mov    DWORD PTR [ebx+0x11c],0x65
100fcee5:	00 00 00 
100fcee8:	5e                   	pop    esi
100fcee9:	5b                   	pop    ebx
100fceea:	8b e5                	mov    esp,ebp
100fceec:	5d                   	pop    ebp
100fceed:	c3                   	ret
