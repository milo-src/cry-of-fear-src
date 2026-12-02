
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10034de0 <.text+0x33de0>:
10034de0:	56                   	push   esi
10034de1:	8b f1                	mov    esi,ecx
10034de3:	57                   	push   edi
10034de4:	8b 86 00 02 00 00    	mov    eax,DWORD PTR [esi+0x200]
10034dea:	83 f8 03             	cmp    eax,0x3
10034ded:	0f 84 70 01 00 00    	je     0x10034f63
10034df3:	83 f8 07             	cmp    eax,0x7
10034df6:	0f 84 b8 00 00 00    	je     0x10034eb4
10034dfc:	83 f8 13             	cmp    eax,0x13
10034dff:	0f 85 3c 02 00 00    	jne    0x10035041
10034e05:	68 64 df 1a 10       	push   0x101adf64
10034e0a:	e8 51 b0 0a 00       	call   0x100dfe60
10034e0f:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034e15:	bf 08 00 00 00       	mov    edi,0x8
10034e1a:	83 c4 04             	add    esp,0x4
10034e1d:	8d 04 85 40 25 00 00 	lea    eax,[eax*4+0x2540]
10034e24:	2b b9 e0 05 00 00    	sub    edi,DWORD PTR [ecx+0x5e0]
10034e2a:	3b 3c 01             	cmp    edi,DWORD PTR [ecx+eax*1]
10034e2d:	7c 1d                	jl     0x10034e4c
10034e2f:	68 64 df 1a 10       	push   0x101adf64
10034e34:	e8 27 b0 0a 00       	call   0x100dfe60
10034e39:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034e3f:	83 c4 04             	add    esp,0x4
10034e42:	8d 04 85 40 25 00 00 	lea    eax,[eax*4+0x2540]
10034e49:	8b 3c 01             	mov    edi,DWORD PTR [ecx+eax*1]
10034e4c:	01 b9 e0 05 00 00    	add    DWORD PTR [ecx+0x5e0],edi
10034e52:	68 64 df 1a 10       	push   0x101adf64
10034e57:	e8 04 b0 0a 00       	call   0x100dfe60
10034e5c:	83 c4 04             	add    esp,0x4
10034e5f:	8d 0c 85 40 25 00 00 	lea    ecx,[eax*4+0x2540]
10034e66:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10034e6c:	29 3c 01             	sub    DWORD PTR [ecx+eax*1],edi
10034e6f:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034e75:	e8 36 10 0c 00       	call   0x100f5eb0
10034e7a:	8b 06                	mov    eax,DWORD PTR [esi]
10034e7c:	8b ce                	mov    ecx,esi
10034e7e:	6a 00                	push   0x0
10034e80:	6a 01                	push   0x1
10034e82:	6a 01                	push   0x1
10034e84:	c7 86 f0 01 00 00 00 	mov    DWORD PTR [esi+0x1f0],0x0
10034e8b:	00 00 00 
10034e8e:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10034e94:	6a 64                	push   0x64
10034e96:	6a 00                	push   0x0
10034e98:	83 ec 08             	sub    esp,0x8
10034e9b:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10034ea2:	00 
10034ea3:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10034eaa:	68 6c df 1a 10       	push   0x101adf6c
10034eaf:	e9 59 01 00 00       	jmp    0x1003500d
10034eb4:	68 40 df 1a 10       	push   0x101adf40
10034eb9:	e8 a2 af 0a 00       	call   0x100dfe60
10034ebe:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034ec4:	bf 08 00 00 00       	mov    edi,0x8
10034ec9:	83 c4 04             	add    esp,0x4
10034ecc:	8d 04 85 40 25 00 00 	lea    eax,[eax*4+0x2540]
10034ed3:	2b b9 e0 05 00 00    	sub    edi,DWORD PTR [ecx+0x5e0]
10034ed9:	3b 3c 01             	cmp    edi,DWORD PTR [ecx+eax*1]
10034edc:	7c 1d                	jl     0x10034efb
10034ede:	68 40 df 1a 10       	push   0x101adf40
10034ee3:	e8 78 af 0a 00       	call   0x100dfe60
10034ee8:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034eee:	83 c4 04             	add    esp,0x4
10034ef1:	8d 04 85 40 25 00 00 	lea    eax,[eax*4+0x2540]
10034ef8:	8b 3c 01             	mov    edi,DWORD PTR [ecx+eax*1]
10034efb:	01 b9 e0 05 00 00    	add    DWORD PTR [ecx+0x5e0],edi
10034f01:	68 40 df 1a 10       	push   0x101adf40
10034f06:	e8 55 af 0a 00       	call   0x100dfe60
10034f0b:	83 c4 04             	add    esp,0x4
10034f0e:	8d 0c 85 40 25 00 00 	lea    ecx,[eax*4+0x2540]
10034f15:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10034f1b:	29 3c 01             	sub    DWORD PTR [ecx+eax*1],edi
10034f1e:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034f24:	e8 87 0f 0c 00       	call   0x100f5eb0
10034f29:	8b 06                	mov    eax,DWORD PTR [esi]
10034f2b:	8b ce                	mov    ecx,esi
10034f2d:	6a 00                	push   0x0
10034f2f:	6a 01                	push   0x1
10034f31:	6a 06                	push   0x6
10034f33:	c7 86 f0 01 00 00 00 	mov    DWORD PTR [esi+0x1f0],0x0
10034f3a:	00 00 00 
10034f3d:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10034f43:	6a 64                	push   0x64
10034f45:	6a 00                	push   0x0
10034f47:	83 ec 08             	sub    esp,0x8
10034f4a:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10034f51:	00 
10034f52:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10034f59:	68 48 df 1a 10       	push   0x101adf48
10034f5e:	e9 aa 00 00 00       	jmp    0x1003500d
10034f63:	68 18 df 1a 10       	push   0x101adf18
10034f68:	e8 f3 ae 0a 00       	call   0x100dfe60
10034f6d:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034f73:	bf 0f 00 00 00       	mov    edi,0xf
10034f78:	83 c4 04             	add    esp,0x4
10034f7b:	8d 04 85 40 25 00 00 	lea    eax,[eax*4+0x2540]
10034f82:	2b b9 e0 05 00 00    	sub    edi,DWORD PTR [ecx+0x5e0]
10034f88:	3b 3c 01             	cmp    edi,DWORD PTR [ecx+eax*1]
10034f8b:	7c 1d                	jl     0x10034faa
10034f8d:	68 18 df 1a 10       	push   0x101adf18
10034f92:	e8 c9 ae 0a 00       	call   0x100dfe60
10034f97:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034f9d:	83 c4 04             	add    esp,0x4
10034fa0:	8d 04 85 40 25 00 00 	lea    eax,[eax*4+0x2540]
10034fa7:	8b 3c 01             	mov    edi,DWORD PTR [ecx+eax*1]
10034faa:	01 b9 e0 05 00 00    	add    DWORD PTR [ecx+0x5e0],edi
10034fb0:	68 18 df 1a 10       	push   0x101adf18
10034fb5:	e8 a6 ae 0a 00       	call   0x100dfe60
10034fba:	83 c4 04             	add    esp,0x4
10034fbd:	8d 0c 85 40 25 00 00 	lea    ecx,[eax*4+0x2540]
10034fc4:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10034fca:	29 3c 01             	sub    DWORD PTR [ecx+eax*1],edi
10034fcd:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034fd3:	e8 d8 0e 0c 00       	call   0x100f5eb0
10034fd8:	8b 06                	mov    eax,DWORD PTR [esi]
10034fda:	8b ce                	mov    ecx,esi
10034fdc:	6a 00                	push   0x0
10034fde:	6a 01                	push   0x1
10034fe0:	6a 06                	push   0x6
10034fe2:	c7 86 f0 01 00 00 00 	mov    DWORD PTR [esi+0x1f0],0x0
10034fe9:	00 00 00 
10034fec:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10034ff2:	6a 64                	push   0x64
10034ff4:	6a 00                	push   0x0
10034ff6:	83 ec 08             	sub    esp,0x8
10034ff9:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10035000:	00 
10035001:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10035008:	68 20 df 1a 10       	push   0x101adf20
1003500d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10035012:	6a 00                	push   0x0
10035014:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10035018:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1003501f:	10 
10035020:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10035023:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1003502a:	00 
1003502b:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10035032:	00 
10035033:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10035039:	e8 b2 79 0c 00       	call   0x100fc9f0
1003503e:	83 c4 1c             	add    esp,0x1c
10035041:	5f                   	pop    edi
10035042:	5e                   	pop    esi
10035043:	c3                   	ret
