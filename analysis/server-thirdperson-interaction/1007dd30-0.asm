
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007dd30 <.text+0x7cd30>:
1007dd30:	55                   	push   ebp
1007dd31:	8b ec                	mov    ebp,esp
1007dd33:	83 ec 24             	sub    esp,0x24
1007dd36:	57                   	push   edi
1007dd37:	8b f9                	mov    edi,ecx
1007dd39:	8b 07                	mov    eax,DWORD PTR [edi]
1007dd3b:	ff 50 30             	call   DWORD PTR [eax+0x30]
1007dd3e:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1007dd41:	8b 91 b8 00 00 00    	mov    edx,DWORD PTR [ecx+0xb8]
1007dd47:	85 d2                	test   edx,edx
1007dd49:	74 1d                	je     0x1007dd68
1007dd4b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007dd50:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1007dd56:	03 c2                	add    eax,edx
1007dd58:	50                   	push   eax
1007dd59:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1007dd5f:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1007dd65:	83 c4 08             	add    esp,0x8
1007dd68:	53                   	push   ebx
1007dd69:	8d 9f 6c 03 00 00    	lea    ebx,[edi+0x36c]
1007dd6f:	56                   	push   esi
1007dd70:	8b cb                	mov    ecx,ebx
1007dd72:	e8 09 9a f9 ff       	call   0x10017780
1007dd77:	85 c0                	test   eax,eax
1007dd79:	74 14                	je     0x1007dd8f
1007dd7b:	8b cb                	mov    ecx,ebx
1007dd7d:	e8 1e 9a f9 ff       	call   0x100177a0
1007dd82:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007dd85:	81 88 18 01 00 00 80 	or     DWORD PTR [eax+0x118],0x80
1007dd8c:	00 00 00 
1007dd8f:	8d 8f 74 03 00 00    	lea    ecx,[edi+0x374]
1007dd95:	e8 e6 99 f9 ff       	call   0x10017780
1007dd9a:	85 c0                	test   eax,eax
1007dd9c:	74 18                	je     0x1007ddb6
1007dd9e:	8d 8f 74 03 00 00    	lea    ecx,[edi+0x374]
1007dda4:	e8 f7 99 f9 ff       	call   0x100177a0
1007dda9:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007ddac:	81 88 18 01 00 00 80 	or     DWORD PTR [eax+0x118],0x80
1007ddb3:	00 00 00 
1007ddb6:	8b cb                	mov    ecx,ebx
1007ddb8:	e8 c3 99 f9 ff       	call   0x10017780
1007ddbd:	85 c0                	test   eax,eax
1007ddbf:	0f 84 d2 01 00 00    	je     0x1007df97
1007ddc5:	8d 8f 74 03 00 00    	lea    ecx,[edi+0x374]
1007ddcb:	e8 b0 99 f9 ff       	call   0x10017780
1007ddd0:	85 c0                	test   eax,eax
1007ddd2:	0f 84 bf 01 00 00    	je     0x1007df97
1007ddd8:	8b cb                	mov    ecx,ebx
1007ddda:	e8 c1 99 f9 ff       	call   0x100177a0
1007dddf:	8d 8f 74 03 00 00    	lea    ecx,[edi+0x374]
1007dde5:	8b 70 04             	mov    esi,DWORD PTR [eax+0x4]
1007dde8:	e8 b3 99 f9 ff       	call   0x100177a0
1007dded:	8b cb                	mov    ecx,ebx
1007ddef:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007ddf2:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
1007ddf7:	f3 0f 11 45 ec       	movss  DWORD PTR [ebp-0x14],xmm0
1007ddfc:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
1007de01:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
1007de06:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1007de0b:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1007de10:	f3 0f 10 46 0c       	movss  xmm0,DWORD PTR [esi+0xc]
1007de15:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
1007de1a:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1007de1f:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
1007de24:	f3 0f 10 46 10       	movss  xmm0,DWORD PTR [esi+0x10]
1007de29:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
1007de2e:	e8 6d 99 f9 ff       	call   0x100177a0
1007de33:	f3 0f 10 55 fc       	movss  xmm2,DWORD PTR [ebp-0x4]
1007de38:	f3 0f 10 4d f4       	movss  xmm1,DWORD PTR [ebp-0xc]
1007de3d:	f3 0f 10 5d ec       	movss  xmm3,DWORD PTR [ebp-0x14]
1007de42:	f3 0f 5c 55 f8       	subss  xmm2,DWORD PTR [ebp-0x8]
1007de47:	f3 0f 5c 4d f0       	subss  xmm1,DWORD PTR [ebp-0x10]
1007de4c:	f3 0f 5c 5d e8       	subss  xmm3,DWORD PTR [ebp-0x18]
1007de51:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007de54:	f3 0f 10 05 d8 1d 1a 	movss  xmm0,DWORD PTR ds:0x101a1dd8
1007de5b:	10 
1007de5c:	f3 0f 59 d0          	mulss  xmm2,xmm0
1007de60:	f3 0f 59 c8          	mulss  xmm1,xmm0
1007de64:	f3 0f 58 50 0c       	addss  xmm2,DWORD PTR [eax+0xc]
1007de69:	f3 0f 59 d8          	mulss  xmm3,xmm0
1007de6d:	f3 0f 58 48 10       	addss  xmm1,DWORD PTR [eax+0x10]
1007de72:	f3 0f 58 58 08       	addss  xmm3,DWORD PTR [eax+0x8]
1007de77:	8d 45 dc             	lea    eax,[ebp-0x24]
1007de7a:	f3 0f 11 55 e0       	movss  DWORD PTR [ebp-0x20],xmm2
1007de7f:	50                   	push   eax
1007de80:	57                   	push   edi
1007de81:	f3 0f 11 4d e4       	movss  DWORD PTR [ebp-0x1c],xmm1
1007de86:	f3 0f 11 5d dc       	movss  DWORD PTR [ebp-0x24],xmm3
1007de8b:	e8 50 c1 09 00       	call   0x10119fe0
1007de90:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1007de93:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1007de98:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1007de9f:	10 
1007dea0:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
1007dea5:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1007dea8:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007deae:	ff 15 b0 2f 22 10    	call   DWORD PTR ds:0x10222fb0
1007deb4:	83 c4 0c             	add    esp,0xc
1007deb7:	8d 8f 74 03 00 00    	lea    ecx,[edi+0x374]
1007debd:	e8 de 98 f9 ff       	call   0x100177a0
1007dec2:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1007dec5:	f3 0f 10 15 cc 13 1a 	movss  xmm2,DWORD PTR ds:0x101a13cc
1007decc:	10 
1007decd:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007ded0:	f3 0f 7e 40 50       	movq   xmm0,QWORD PTR [eax+0x50]
1007ded5:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
1007deda:	8b 40 58             	mov    eax,DWORD PTR [eax+0x58]
1007dedd:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
1007dee0:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1007dee3:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
1007dee8:	f3 0f 58 05 c4 13 1a 	addss  xmm0,DWORD PTR ds:0x101a13c4
1007deef:	10 
1007def0:	f3 0f 11 40 54       	movss  DWORD PTR [eax+0x54],xmm0
1007def5:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1007def8:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
1007defd:	0f 2f c2             	comiss xmm0,xmm2
1007df00:	76 0c                	jbe    0x1007df0e
1007df02:	f3 0f 5c c2          	subss  xmm0,xmm2
1007df06:	f3 0f 11 40 54       	movss  DWORD PTR [eax+0x54],xmm0
1007df0b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1007df0e:	f3 0f 10 48 54       	movss  xmm1,DWORD PTR [eax+0x54]
1007df13:	0f 57 c0             	xorps  xmm0,xmm0
1007df16:	0f 2f c1             	comiss xmm0,xmm1
1007df19:	76 09                	jbe    0x1007df24
1007df1b:	f3 0f 58 ca          	addss  xmm1,xmm2
1007df1f:	f3 0f 11 48 54       	movss  DWORD PTR [eax+0x54],xmm1
1007df24:	8b cb                	mov    ecx,ebx
1007df26:	e8 75 98 f9 ff       	call   0x100177a0
1007df2b:	8b c8                	mov    ecx,eax
1007df2d:	8b 10                	mov    edx,DWORD PTR [eax]
1007df2f:	ff 92 d0 00 00 00    	call   DWORD PTR [edx+0xd0]
1007df35:	85 c0                	test   eax,eax
1007df37:	74 5e                	je     0x1007df97
1007df39:	8b cb                	mov    ecx,ebx
1007df3b:	e8 60 98 f9 ff       	call   0x100177a0
1007df40:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007df43:	50                   	push   eax
1007df44:	e8 97 46 f9 ff       	call   0x100125e0
1007df49:	83 c4 04             	add    esp,0x4
1007df4c:	8b c8                	mov    ecx,eax
1007df4e:	e8 4d 89 07 00       	call   0x100f68a0
1007df53:	8b cb                	mov    ecx,ebx
1007df55:	e8 46 98 f9 ff       	call   0x100177a0
1007df5a:	8b cb                	mov    ecx,ebx
1007df5c:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007df5f:	81 88 a8 01 00 00 80 	or     DWORD PTR [eax+0x1a8],0x80
1007df66:	00 00 00 
1007df69:	e8 32 98 f9 ff       	call   0x100177a0
1007df6e:	6a 00                	push   0x0
1007df70:	8b cb                	mov    ecx,ebx
1007df72:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007df75:	81 88 a8 01 00 00 00 	or     DWORD PTR [eax+0x1a8],0x1000
1007df7c:	10 00 00 
1007df7f:	e8 1c 98 f9 ff       	call   0x100177a0
1007df84:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007df87:	50                   	push   eax
1007df88:	e8 53 46 f9 ff       	call   0x100125e0
1007df8d:	83 c4 04             	add    esp,0x4
1007df90:	8b c8                	mov    ecx,eax
1007df92:	e8 09 2c 07 00       	call   0x100f0ba0
1007df97:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1007df9a:	5e                   	pop    esi
1007df9b:	5b                   	pop    ebx
1007df9c:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
1007dfa2:	85 c9                	test   ecx,ecx
1007dfa4:	74 15                	je     0x1007dfbb
1007dfa6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007dfab:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1007dfb1:	03 c1                	add    eax,ecx
1007dfb3:	8b cf                	mov    ecx,edi
1007dfb5:	50                   	push   eax
1007dfb6:	e8 f5 fc ff ff       	call   0x1007dcb0
1007dfbb:	8b 07                	mov    eax,DWORD PTR [edi]
1007dfbd:	51                   	push   ecx
1007dfbe:	8b cf                	mov    ecx,edi
1007dfc0:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
1007dfc7:	ff 50 08             	call   DWORD PTR [eax+0x8]
1007dfca:	c7 47 78 20 db 07 10 	mov    DWORD PTR [edi+0x78],0x1007db20
1007dfd1:	5f                   	pop    edi
1007dfd2:	8b e5                	mov    esp,ebp
1007dfd4:	5d                   	pop    ebp
1007dfd5:	c3                   	ret
