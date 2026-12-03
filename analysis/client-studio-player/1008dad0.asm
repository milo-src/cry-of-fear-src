
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008dad0 <.text+0x8cad0>:
1008dad0:	55                   	push   ebp
1008dad1:	8b ec                	mov    ebp,esp
1008dad3:	81 ec f0 0b 00 00    	sub    esp,0xbf0
1008dad9:	a1 00 06 19 10       	mov    eax,ds:0x10190600
1008dade:	33 c5                	xor    eax,ebp
1008dae0:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1008dae3:	53                   	push   ebx
1008dae4:	56                   	push   esi
1008dae5:	57                   	push   edi
1008dae6:	8b 7d 0c             	mov    edi,DWORD PTR [ebp+0xc]
1008dae9:	8b d9                	mov    ebx,ecx
1008daeb:	e8 20 4c fe ff       	call   0x10072710
1008daf0:	84 c0                	test   al,al
1008daf2:	0f 85 4f 06 00 00    	jne    0x1008e147
1008daf8:	83 3d c0 2b 54 10 00 	cmp    DWORD PTR ds:0x10542bc0,0x0
1008daff:	0f 85 42 06 00 00    	jne    0x1008e147
1008db05:	ff 15 c8 57 54 10    	call   DWORD PTR ds:0x105457c8
1008db0b:	89 43 30             	mov    DWORD PTR [ebx+0x30],eax
1008db0e:	8d 4b 20             	lea    ecx,[ebx+0x20]
1008db11:	8d 43 10             	lea    eax,[ebx+0x10]
1008db14:	50                   	push   eax
1008db15:	8d 43 08             	lea    eax,[ebx+0x8]
1008db18:	50                   	push   eax
1008db19:	51                   	push   ecx
1008db1a:	ff 15 d8 57 54 10    	call   DWORD PTR ds:0x105457d8
1008db20:	8d 83 80 40 00 00    	lea    eax,[ebx+0x4080]
1008db26:	50                   	push   eax
1008db27:	8d 83 74 40 00 00    	lea    eax,[ebx+0x4074]
1008db2d:	50                   	push   eax
1008db2e:	8d 83 68 40 00 00    	lea    eax,[ebx+0x4068]
1008db34:	50                   	push   eax
1008db35:	8d 83 8c 40 00 00    	lea    eax,[ebx+0x408c]
1008db3b:	50                   	push   eax
1008db3c:	ff 15 e0 57 54 10    	call   DWORD PTR ds:0x105457e0
1008db42:	8d 83 64 40 00 00    	lea    eax,[ebx+0x4064]
1008db48:	50                   	push   eax
1008db49:	8d 83 60 40 00 00    	lea    eax,[ebx+0x4060]
1008db4f:	50                   	push   eax
1008db50:	ff 15 ec 57 54 10    	call   DWORD PTR ds:0x105457ec
1008db56:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008db59:	83 c4 24             	add    esp,0x24
1008db5c:	f3 0f 10 80 54 0b 00 	movss  xmm0,DWORD PTR [eax+0xb54]
1008db63:	00 
1008db64:	c7 80 54 0b 00 00 00 	mov    DWORD PTR [eax+0xb54],0x0
1008db6b:	00 00 00 
1008db6e:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008db71:	f3 0f 11 85 40 f4 ff 	movss  DWORD PTR [ebp-0xbc0],xmm0
1008db78:	ff 
1008db79:	c7 80 cc 02 00 00 00 	mov    DWORD PTR [eax+0x2cc],0x0
1008db80:	00 00 00 
1008db83:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008db86:	c7 80 78 01 00 00 00 	mov    DWORD PTR [eax+0x178],0x0
1008db8d:	00 00 00 
1008db90:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008db93:	c7 80 28 0b 00 00 00 	mov    DWORD PTR [eax+0xb28],0x0
1008db9a:	00 00 00 
1008db9d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1008dba0:	83 c0 ff             	add    eax,0xffffffff
1008dba3:	89 43 3c             	mov    DWORD PTR [ebx+0x3c],eax
1008dba6:	0f 88 9b 05 00 00    	js     0x1008e147
1008dbac:	8b f0                	mov    esi,eax
1008dbae:	ff 15 98 26 1b 10    	call   DWORD PTR ds:0x101b2698
1008dbb4:	3b f0                	cmp    esi,eax
1008dbb6:	0f 8d 8b 05 00 00    	jge    0x1008e147
1008dbbc:	56                   	push   esi
1008dbbd:	ff 15 2c 58 54 10    	call   DWORD PTR ds:0x1054582c
1008dbc3:	83 c4 04             	add    esp,0x4
1008dbc6:	89 43 34             	mov    DWORD PTR [ebx+0x34],eax
1008dbc9:	85 c0                	test   eax,eax
1008dbcb:	0f 84 76 05 00 00    	je     0x1008e147
1008dbd1:	50                   	push   eax
1008dbd2:	ff 15 c0 57 54 10    	call   DWORD PTR ds:0x105457c0
1008dbd8:	50                   	push   eax
1008dbd9:	89 43 44             	mov    DWORD PTR [ebx+0x44],eax
1008dbdc:	ff 15 3c 58 54 10    	call   DWORD PTR ds:0x1054583c
1008dbe2:	ff 73 34             	push   DWORD PTR [ebx+0x34]
1008dbe5:	ff 15 40 58 54 10    	call   DWORD PTR ds:0x10545840
1008dbeb:	a1 08 d5 4c 10       	mov    eax,ds:0x104cd508
1008dbf0:	83 c4 0c             	add    esp,0xc
1008dbf3:	0f 57 db             	xorps  xmm3,xmm3
1008dbf6:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1008dbfb:	0f 2e c3             	ucomiss xmm0,xmm3
1008dbfe:	9f                   	lahf
1008dbff:	f6 c4 44             	test   ah,0x44
1008dc02:	7b 1a                	jnp    0x1008dc1e
1008dc04:	a1 38 d5 4c 10       	mov    eax,ds:0x104cd538
1008dc09:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1008dc0e:	0f 2e c3             	ucomiss xmm0,xmm3
1008dc11:	9f                   	lahf
1008dc12:	f6 c4 44             	test   ah,0x44
1008dc15:	7b 07                	jnp    0x1008dc1e
1008dc17:	8b cb                	mov    ecx,ebx
1008dc19:	e8 62 b0 fd ff       	call   0x10068c80
1008dc1e:	83 bf b8 00 00 00 00 	cmp    DWORD PTR [edi+0xb8],0x0
1008dc25:	0f 84 2b 01 00 00    	je     0x1008dd56
1008dc2b:	ff 73 3c             	push   DWORD PTR [ebx+0x3c]
1008dc2e:	ff 15 cc 57 54 10    	call   DWORD PTR ds:0x105457cc
1008dc34:	89 43 38             	mov    DWORD PTR [ebx+0x38],eax
1008dc37:	83 c4 04             	add    esp,0x4
1008dc3a:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008dc3d:	8b cb                	mov    ecx,ebx
1008dc3f:	57                   	push   edi
1008dc40:	f3 0f 10 80 54 0b 00 	movss  xmm0,DWORD PTR [eax+0xb54]
1008dc47:	00 
1008dc48:	f3 0f 11 85 3c f4 ff 	movss  DWORD PTR [ebp-0xbc4],xmm0
1008dc4f:	ff 
1008dc50:	f3 0f 10 80 58 0b 00 	movss  xmm0,DWORD PTR [eax+0xb58]
1008dc57:	00 
1008dc58:	f3 0f 11 85 38 f4 ff 	movss  DWORD PTR [ebp-0xbc8],xmm0
1008dc5f:	ff 
1008dc60:	f3 0f 10 80 5c 0b 00 	movss  xmm0,DWORD PTR [eax+0xb5c]
1008dc67:	00 
1008dc68:	8b 03                	mov    eax,DWORD PTR [ebx]
1008dc6a:	f3 0f 11 85 34 f4 ff 	movss  DWORD PTR [ebp-0xbcc],xmm0
1008dc71:	ff 
1008dc72:	ff 50 60             	call   DWORD PTR [eax+0x60]
1008dc75:	f3 0f 10 85 40 f4 ff 	movss  xmm0,DWORD PTR [ebp-0xbc0]
1008dc7c:	ff 
1008dc7d:	0f 57 c9             	xorps  xmm1,xmm1
1008dc80:	f3 0f 58 05 3c ef 13 	addss  xmm0,DWORD PTR ds:0x1013ef3c
1008dc87:	10 
1008dc88:	f3 0f 10 15 48 ef 13 	movss  xmm2,DWORD PTR ds:0x1013ef48
1008dc8f:	10 
1008dc90:	8b 4b 38             	mov    ecx,DWORD PTR [ebx+0x38]
1008dc93:	8b 87 b8 00 00 00    	mov    eax,DWORD PTR [edi+0xb8]
1008dc99:	f3 0f 5f c8          	maxss  xmm1,xmm0
1008dc9d:	f3 0f 10 05 28 e4 13 	movss  xmm0,DWORD PTR ds:0x1013e428
1008dca4:	10 
1008dca5:	89 81 7c 01 00 00    	mov    DWORD PTR [ecx+0x17c],eax
1008dcab:	c7 43 38 00 00 00 00 	mov    DWORD PTR [ebx+0x38],0x0
1008dcb2:	f3 0f 5d d1          	minss  xmm2,xmm1
1008dcb6:	f3 0f 10 0d f0 cc 13 	movss  xmm1,DWORD PTR ds:0x1013ccf0
1008dcbd:	10 
1008dcbe:	0f 28 d9             	movaps xmm3,xmm1
1008dcc1:	f3 0f 5e 15 48 ef 13 	divss  xmm2,DWORD PTR ds:0x1013ef48
1008dcc8:	10 
1008dcc9:	f3 0f 5d da          	minss  xmm3,xmm2
1008dccd:	0f 2f c3             	comiss xmm0,xmm3
1008dcd0:	76 03                	jbe    0x1008dcd5
1008dcd2:	0f 28 d9             	movaps xmm3,xmm1
1008dcd5:	f3 0f 10 0d 48 f5 13 	movss  xmm1,DWORD PTR ds:0x1013f548
1008dcdc:	10 
1008dcdd:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008dce0:	0f 28 c1             	movaps xmm0,xmm1
1008dce3:	f3 0f 59 d9          	mulss  xmm3,xmm1
1008dce7:	6a 00                	push   0x0
1008dce9:	f3 0f 5c c3          	subss  xmm0,xmm3
1008dced:	f3 0f 5d c8          	minss  xmm1,xmm0
1008dcf1:	0f 57 c0             	xorps  xmm0,xmm0
1008dcf4:	f3 0f 5f c1          	maxss  xmm0,xmm1
1008dcf8:	f3 0f 2c c8          	cvttss2si ecx,xmm0
1008dcfc:	88 88 1b 03 00 00    	mov    BYTE PTR [eax+0x31b],cl
1008dd02:	8b 4b 30             	mov    ecx,DWORD PTR [ebx+0x30]
1008dd05:	8a 81 1b 03 00 00    	mov    al,BYTE PTR [ecx+0x31b]
1008dd0b:	88 81 3f 0b 00 00    	mov    BYTE PTR [ecx+0xb3f],al
1008dd11:	8b cb                	mov    ecx,ebx
1008dd13:	8b 03                	mov    eax,DWORD PTR [ebx]
1008dd15:	ff 50 14             	call   DWORD PTR [eax+0x14]
1008dd18:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008dd1b:	f3 0f 10 85 3c f4 ff 	movss  xmm0,DWORD PTR [ebp-0xbc4]
1008dd22:	ff 
1008dd23:	f3 0f 11 80 54 0b 00 	movss  DWORD PTR [eax+0xb54],xmm0
1008dd2a:	00 
1008dd2b:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008dd2e:	f3 0f 10 85 38 f4 ff 	movss  xmm0,DWORD PTR [ebp-0xbc8]
1008dd35:	ff 
1008dd36:	f3 0f 11 80 58 0b 00 	movss  DWORD PTR [eax+0xb58],xmm0
1008dd3d:	00 
1008dd3e:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008dd41:	f3 0f 10 85 34 f4 ff 	movss  xmm0,DWORD PTR [ebp-0xbcc]
1008dd48:	ff 
1008dd49:	f3 0f 11 80 5c 0b 00 	movss  DWORD PTR [eax+0xb5c],xmm0
1008dd50:	00 
1008dd51:	e9 f1 00 00 00       	jmp    0x1008de47
1008dd56:	f3 0f 10 85 40 f4 ff 	movss  xmm0,DWORD PTR [ebp-0xbc0]
1008dd5d:	ff 
1008dd5e:	0f 57 c9             	xorps  xmm1,xmm1
1008dd61:	f3 0f 58 05 3c ef 13 	addss  xmm0,DWORD PTR ds:0x1013ef3c
1008dd68:	10 
1008dd69:	f3 0f 10 15 48 ef 13 	movss  xmm2,DWORD PTR ds:0x1013ef48
1008dd70:	10 
1008dd71:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008dd74:	f3 0f 5f c8          	maxss  xmm1,xmm0
1008dd78:	f3 0f 10 05 28 e4 13 	movss  xmm0,DWORD PTR ds:0x1013e428
1008dd7f:	10 
1008dd80:	c6 80 18 03 00 00 7f 	mov    BYTE PTR [eax+0x318],0x7f
1008dd87:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008dd8a:	f3 0f 5d d1          	minss  xmm2,xmm1
1008dd8e:	f3 0f 10 0d f0 cc 13 	movss  xmm1,DWORD PTR ds:0x1013ccf0
1008dd95:	10 
1008dd96:	c6 80 19 03 00 00 7f 	mov    BYTE PTR [eax+0x319],0x7f
1008dd9d:	0f 28 e1             	movaps xmm4,xmm1
1008dda0:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008dda3:	f3 0f 5e 15 48 ef 13 	divss  xmm2,DWORD PTR ds:0x1013ef48
1008ddaa:	10 
1008ddab:	c6 80 1a 03 00 00 7f 	mov    BYTE PTR [eax+0x31a],0x7f
1008ddb2:	8b 4b 30             	mov    ecx,DWORD PTR [ebx+0x30]
1008ddb5:	8a 81 18 03 00 00    	mov    al,BYTE PTR [ecx+0x318]
1008ddbb:	88 81 3c 0b 00 00    	mov    BYTE PTR [ecx+0xb3c],al
1008ddc1:	8b 4b 30             	mov    ecx,DWORD PTR [ebx+0x30]
1008ddc4:	8a 81 19 03 00 00    	mov    al,BYTE PTR [ecx+0x319]
1008ddca:	88 81 3d 0b 00 00    	mov    BYTE PTR [ecx+0xb3d],al
1008ddd0:	8b 4b 30             	mov    ecx,DWORD PTR [ebx+0x30]
1008ddd3:	8a 81 1a 03 00 00    	mov    al,BYTE PTR [ecx+0x31a]
1008ddd9:	88 81 3e 0b 00 00    	mov    BYTE PTR [ecx+0xb3e],al
1008dddf:	f3 0f 5d e2          	minss  xmm4,xmm2
1008dde3:	0f 2f c4             	comiss xmm0,xmm4
1008dde6:	76 03                	jbe    0x1008ddeb
1008dde8:	0f 28 e1             	movaps xmm4,xmm1
1008ddeb:	f3 0f 10 0d 48 f5 13 	movss  xmm1,DWORD PTR ds:0x1013f548
1008ddf2:	10 
1008ddf3:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008ddf6:	0f 28 c1             	movaps xmm0,xmm1
1008ddf9:	f3 0f 59 e1          	mulss  xmm4,xmm1
1008ddfd:	f3 0f 5c c4          	subss  xmm0,xmm4
1008de01:	f3 0f 5d c8          	minss  xmm1,xmm0
1008de05:	0f 57 c0             	xorps  xmm0,xmm0
1008de08:	f3 0f 5f c1          	maxss  xmm0,xmm1
1008de0c:	f3 0f 2c c8          	cvttss2si ecx,xmm0
1008de10:	88 88 1b 03 00 00    	mov    BYTE PTR [eax+0x31b],cl
1008de16:	8b 4b 30             	mov    ecx,DWORD PTR [ebx+0x30]
1008de19:	8a 81 1b 03 00 00    	mov    al,BYTE PTR [ecx+0x31b]
1008de1f:	88 81 3f 0b 00 00    	mov    BYTE PTR [ecx+0xb3f],al
1008de25:	ff 73 3c             	push   DWORD PTR [ebx+0x3c]
1008de28:	ff 15 cc 57 54 10    	call   DWORD PTR ds:0x105457cc
1008de2e:	89 43 38             	mov    DWORD PTR [ebx+0x38],eax
1008de31:	83 c4 04             	add    esp,0x4
1008de34:	8b cb                	mov    ecx,ebx
1008de36:	c7 80 7c 01 00 00 00 	mov    DWORD PTR [eax+0x17c],0x0
1008de3d:	00 00 00 
1008de40:	8b 03                	mov    eax,DWORD PTR [ebx]
1008de42:	6a 00                	push   0x0
1008de44:	ff 50 14             	call   DWORD PTR [eax+0x14]
1008de47:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1008de4a:	83 e6 01             	and    esi,0x1
1008de4d:	74 2e                	je     0x1008de7d
1008de4f:	ff 15 04 58 54 10    	call   DWORD PTR ds:0x10545804
1008de55:	85 c0                	test   eax,eax
1008de57:	0f 84 ea 02 00 00    	je     0x1008e147
1008de5d:	8b 83 9c 40 00 00    	mov    eax,DWORD PTR [ebx+0x409c]
1008de63:	ff 00                	inc    DWORD PTR [eax]
1008de65:	8b 83 98 40 00 00    	mov    eax,DWORD PTR [ebx+0x4098]
1008de6b:	ff 00                	inc    DWORD PTR [eax]
1008de6d:	8b 43 44             	mov    eax,DWORD PTR [ebx+0x44]
1008de70:	83 b8 cc 00 00 00 00 	cmp    DWORD PTR [eax+0xcc],0x0
1008de77:	0f 84 b2 02 00 00    	je     0x1008e12f
1008de7d:	ff 73 3c             	push   DWORD PTR [ebx+0x3c]
1008de80:	ff 15 cc 57 54 10    	call   DWORD PTR ds:0x105457cc
1008de86:	89 43 38             	mov    DWORD PTR [ebx+0x38],eax
1008de89:	83 c4 04             	add    esp,0x4
1008de8c:	8b 03                	mov    eax,DWORD PTR [ebx]
1008de8e:	8b cb                	mov    ecx,ebx
1008de90:	ff 50 18             	call   DWORD PTR [eax+0x18]
1008de93:	8b 03                	mov    eax,DWORD PTR [ebx]
1008de95:	8b cb                	mov    ecx,ebx
1008de97:	ff 50 20             	call   DWORD PTR [eax+0x20]
1008de9a:	f6 45 08 02          	test   BYTE PTR [ebp+0x8],0x2
1008de9e:	8b 4b 38             	mov    ecx,DWORD PTR [ebx+0x38]
1008dea1:	8b 43 20             	mov    eax,DWORD PTR [ebx+0x20]
1008dea4:	89 81 78 01 00 00    	mov    DWORD PTR [ecx+0x178],eax
1008deaa:	c7 43 38 00 00 00 00 	mov    DWORD PTR [ebx+0x38],0x0
1008deb1:	74 4d                	je     0x1008df00
1008deb3:	8b 03                	mov    eax,DWORD PTR [ebx]
1008deb5:	8b cb                	mov    ecx,ebx
1008deb7:	ff 50 1c             	call   DWORD PTR [eax+0x1c]
1008deba:	ff 15 30 58 54 10    	call   DWORD PTR ds:0x10545830
1008dec0:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008dec3:	8b 00                	mov    eax,DWORD PTR [eax]
1008dec5:	85 c0                	test   eax,eax
1008dec7:	7e 37                	jle    0x1008df00
1008dec9:	50                   	push   eax
1008deca:	ff 15 dc 26 1b 10    	call   DWORD PTR ds:0x101b26dc
1008ded0:	8b 4b 30             	mov    ecx,DWORD PTR [ebx+0x30]
1008ded3:	83 c4 04             	add    esp,0x4
1008ded6:	0f 10 81 60 0b 00 00 	movups xmm0,XMMWORD PTR [ecx+0xb60]
1008dedd:	0f 11 80 60 0b 00 00 	movups XMMWORD PTR [eax+0xb60],xmm0
1008dee4:	0f 10 81 70 0b 00 00 	movups xmm0,XMMWORD PTR [ecx+0xb70]
1008deeb:	0f 11 80 70 0b 00 00 	movups XMMWORD PTR [eax+0xb70],xmm0
1008def2:	0f 10 81 80 0b 00 00 	movups xmm0,XMMWORD PTR [ecx+0xb80]
1008def9:	0f 11 80 80 0b 00 00 	movups XMMWORD PTR [eax+0xb80],xmm0
1008df00:	85 f6                	test   esi,esi
1008df02:	0f 84 f3 01 00 00    	je     0x1008e0fb
1008df08:	a1 08 d5 4c 10       	mov    eax,ds:0x104cd508
1008df0d:	0f 57 c9             	xorps  xmm1,xmm1
1008df10:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1008df15:	0f 2e c1             	ucomiss xmm0,xmm1
1008df18:	9f                   	lahf
1008df19:	f6 c4 44             	test   ah,0x44
1008df1c:	7b 1c                	jnp    0x1008df3a
1008df1e:	a1 38 d5 4c 10       	mov    eax,ds:0x104cd538
1008df23:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1008df28:	0f 2e c1             	ucomiss xmm0,xmm1
1008df2b:	9f                   	lahf
1008df2c:	f6 c4 44             	test   ah,0x44
1008df2f:	7b 09                	jnp    0x1008df3a
1008df31:	8b cb                	mov    ecx,ebx
1008df33:	e8 98 99 fd ff       	call   0x100678d0
1008df38:	eb 39                	jmp    0x1008df73
1008df3a:	8d 85 10 f4 ff ff    	lea    eax,[ebp-0xbf0]
1008df40:	89 85 30 f4 ff ff    	mov    DWORD PTR [ebp-0xbd0],eax
1008df46:	8d 85 1c f4 ff ff    	lea    eax,[ebp-0xbe4]
1008df4c:	50                   	push   eax
1008df4d:	ff 73 30             	push   DWORD PTR [ebx+0x30]
1008df50:	ff 15 08 58 54 10    	call   DWORD PTR ds:0x10545808
1008df56:	8d 85 1c f4 ff ff    	lea    eax,[ebp-0xbe4]
1008df5c:	50                   	push   eax
1008df5d:	ff 15 0c 58 54 10    	call   DWORD PTR ds:0x1054580c
1008df63:	8d 85 1c f4 ff ff    	lea    eax,[ebp-0xbe4]
1008df69:	50                   	push   eax
1008df6a:	ff 15 10 58 54 10    	call   DWORD PTR ds:0x10545810
1008df70:	83 c4 10             	add    esp,0x10
1008df73:	ff 73 3c             	push   DWORD PTR [ebx+0x3c]
1008df76:	ff 15 cc 57 54 10    	call   DWORD PTR ds:0x105457cc
1008df7c:	89 43 38             	mov    DWORD PTR [ebx+0x38],eax
1008df7f:	83 c4 04             	add    esp,0x4
1008df82:	8b 88 70 01 00 00    	mov    ecx,DWORD PTR [eax+0x170]
1008df88:	89 4b 50             	mov    DWORD PTR [ebx+0x50],ecx
1008df8b:	8b 80 74 01 00 00    	mov    eax,DWORD PTR [eax+0x174]
1008df91:	89 43 54             	mov    DWORD PTR [ebx+0x54],eax
1008df94:	85 c9                	test   ecx,ecx
1008df96:	79 0b                	jns    0x1008dfa3
1008df98:	c7 43 50 00 00 00 00 	mov    DWORD PTR [ebx+0x50],0x0
1008df9f:	33 c9                	xor    ecx,ecx
1008dfa1:	eb 14                	jmp    0x1008dfb7
1008dfa3:	81 f9 68 01 00 00    	cmp    ecx,0x168
1008dfa9:	7e 0c                	jle    0x1008dfb7
1008dfab:	c7 43 50 68 01 00 00 	mov    DWORD PTR [ebx+0x50],0x168
1008dfb2:	b9 68 01 00 00       	mov    ecx,0x168
1008dfb7:	85 c0                	test   eax,eax
1008dfb9:	79 0b                	jns    0x1008dfc6
1008dfbb:	c7 43 54 00 00 00 00 	mov    DWORD PTR [ebx+0x54],0x0
1008dfc2:	33 c0                	xor    eax,eax
1008dfc4:	eb 13                	jmp    0x1008dfd9
1008dfc6:	3d 68 01 00 00       	cmp    eax,0x168
1008dfcb:	7e 0c                	jle    0x1008dfd9
1008dfcd:	c7 43 54 68 01 00 00 	mov    DWORD PTR [ebx+0x54],0x168
1008dfd4:	b8 68 01 00 00       	mov    eax,0x168
1008dfd9:	50                   	push   eax
1008dfda:	51                   	push   ecx
1008dfdb:	ff 15 28 58 54 10    	call   DWORD PTR ds:0x10545828
1008dfe1:	8b 03                	mov    eax,DWORD PTR [ebx]
1008dfe3:	83 c4 08             	add    esp,0x8
1008dfe6:	8b cb                	mov    ecx,ebx
1008dfe8:	ff 50 48             	call   DWORD PTR [eax+0x48]
1008dfeb:	c7 43 38 00 00 00 00 	mov    DWORD PTR [ebx+0x38],0x0
1008dff2:	83 bf b4 00 00 00 00 	cmp    DWORD PTR [edi+0xb4],0x0
1008dff9:	0f 84 fc 00 00 00    	je     0x1008e0fb
1008dfff:	ff 73 30             	push   DWORD PTR [ebx+0x30]
1008e002:	8d 8d 44 f4 ff ff    	lea    ecx,[ebp-0xbbc]
1008e008:	e8 e3 d3 ff ff       	call   0x1008b3f0
1008e00d:	ff b7 b4 00 00 00    	push   DWORD PTR [edi+0xb4]
1008e013:	ff 15 c4 57 54 10    	call   DWORD PTR ds:0x105457c4
1008e019:	8b f0                	mov    esi,eax
1008e01b:	56                   	push   esi
1008e01c:	ff 15 c0 57 54 10    	call   DWORD PTR ds:0x105457c0
1008e022:	50                   	push   eax
1008e023:	89 43 44             	mov    DWORD PTR [ebx+0x44],eax
1008e026:	ff 15 3c 58 54 10    	call   DWORD PTR ds:0x1054583c
1008e02c:	8b 0d 08 d5 4c 10    	mov    ecx,DWORD PTR ds:0x104cd508
1008e032:	83 c4 0c             	add    esp,0xc
1008e035:	0f 57 c9             	xorps  xmm1,xmm1
1008e038:	f3 0f 10 41 0c       	movss  xmm0,DWORD PTR [ecx+0xc]
1008e03d:	0f 2e c1             	ucomiss xmm0,xmm1
1008e040:	9f                   	lahf
1008e041:	f6 c4 44             	test   ah,0x44
1008e044:	7b 1a                	jnp    0x1008e060
1008e046:	a1 38 d5 4c 10       	mov    eax,ds:0x104cd538
1008e04b:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1008e050:	0f 2e c1             	ucomiss xmm0,xmm1
1008e053:	9f                   	lahf
1008e054:	f6 c4 44             	test   ah,0x44
1008e057:	7b 07                	jnp    0x1008e060
1008e059:	8b cb                	mov    ecx,ebx
1008e05b:	e8 20 ac fd ff       	call   0x10068c80
1008e060:	8b 03                	mov    eax,DWORD PTR [ebx]
1008e062:	8b cb                	mov    ecx,ebx
1008e064:	56                   	push   esi
1008e065:	ff 50 24             	call   DWORD PTR [eax+0x24]
1008e068:	a1 08 d5 4c 10       	mov    eax,ds:0x104cd508
1008e06d:	0f 57 c9             	xorps  xmm1,xmm1
1008e070:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1008e075:	0f 2e c1             	ucomiss xmm0,xmm1
1008e078:	9f                   	lahf
1008e079:	f6 c4 44             	test   ah,0x44
1008e07c:	7b 1c                	jnp    0x1008e09a
1008e07e:	a1 38 d5 4c 10       	mov    eax,ds:0x104cd538
1008e083:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1008e088:	0f 2e c1             	ucomiss xmm0,xmm1
1008e08b:	9f                   	lahf
1008e08c:	f6 c4 44             	test   ah,0x44
1008e08f:	7b 09                	jnp    0x1008e09a
1008e091:	8b cb                	mov    ecx,ebx
1008e093:	e8 38 98 fd ff       	call   0x100678d0
1008e098:	eb 10                	jmp    0x1008e0aa
1008e09a:	8d 85 1c f4 ff ff    	lea    eax,[ebp-0xbe4]
1008e0a0:	50                   	push   eax
1008e0a1:	ff 15 10 58 54 10    	call   DWORD PTR ds:0x10545810
1008e0a7:	83 c4 04             	add    esp,0x4
1008e0aa:	8b 03                	mov    eax,DWORD PTR [ebx]
1008e0ac:	8b cb                	mov    ecx,ebx
1008e0ae:	ff 50 48             	call   DWORD PTR [eax+0x48]
1008e0b1:	8b 03                	mov    eax,DWORD PTR [ebx]
1008e0b3:	8b cb                	mov    ecx,ebx
1008e0b5:	ff 50 1c             	call   DWORD PTR [eax+0x1c]
1008e0b8:	83 3d 74 a4 1b 10 00 	cmp    DWORD PTR ds:0x101ba474,0x0
1008e0bf:	74 2a                	je     0x1008e0eb
1008e0c1:	8b 4b 30             	mov    ecx,DWORD PTR [ebx+0x30]
1008e0c4:	a1 7c a4 1b 10       	mov    eax,ds:0x101ba47c
1008e0c9:	3b 01                	cmp    eax,DWORD PTR [ecx]
1008e0cb:	75 1e                	jne    0x1008e0eb
1008e0cd:	51                   	push   ecx
1008e0ce:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1008e0d5:	8b cb                	mov    ecx,ebx
1008e0d7:	6a 00                	push   0x0
1008e0d9:	6a 00                	push   0x0
1008e0db:	56                   	push   esi
1008e0dc:	c7 05 74 a4 1b 10 00 	mov    DWORD PTR ds:0x101ba474,0x0
1008e0e3:	00 00 00 
1008e0e6:	e8 45 20 00 00       	call   0x10090130
1008e0eb:	8b 7b 30             	mov    edi,DWORD PTR [ebx+0x30]
1008e0ee:	8d b5 44 f4 ff ff    	lea    esi,[ebp-0xbbc]
1008e0f4:	b9 ee 02 00 00       	mov    ecx,0x2ee
1008e0f9:	f3 a5                	rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
1008e0fb:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008e0fe:	f3 0f 10 85 40 f4 ff 	movss  xmm0,DWORD PTR [ebp-0xbc0]
1008e105:	ff 
1008e106:	f3 0f 11 80 54 0b 00 	movss  DWORD PTR [eax+0xb54],xmm0
1008e10d:	00 
1008e10e:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008e111:	f3 0f 11 80 cc 02 00 	movss  DWORD PTR [eax+0x2cc],xmm0
1008e118:	00 
1008e119:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008e11c:	f3 0f 11 80 78 01 00 	movss  DWORD PTR [eax+0x178],xmm0
1008e123:	00 
1008e124:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008e127:	f3 0f 11 80 28 0b 00 	movss  DWORD PTR [eax+0xb28],xmm0
1008e12e:	00 
1008e12f:	5f                   	pop    edi
1008e130:	5e                   	pop    esi
1008e131:	b8 01 00 00 00       	mov    eax,0x1
1008e136:	5b                   	pop    ebx
1008e137:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1008e13a:	33 cd                	xor    ecx,ebp
1008e13c:	e8 7f 61 02 00       	call   0x100b42c0
1008e141:	8b e5                	mov    esp,ebp
1008e143:	5d                   	pop    ebp
1008e144:	c2 08 00             	ret    0x8
1008e147:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1008e14a:	33 c0                	xor    eax,eax
1008e14c:	5f                   	pop    edi
1008e14d:	5e                   	pop    esi
1008e14e:	33 cd                	xor    ecx,ebp
1008e150:	5b                   	pop    ebx
1008e151:	e8 6a 61 02 00       	call   0x100b42c0
1008e156:	8b e5                	mov    esp,ebp
1008e158:	5d                   	pop    ebp
1008e159:	c2 08 00             	ret    0x8
