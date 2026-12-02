
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10034b50 <.text+0x33b50>:
10034b50:	56                   	push   esi
10034b51:	8b f1                	mov    esi,ecx
10034b53:	57                   	push   edi
10034b54:	8b 86 04 02 00 00    	mov    eax,DWORD PTR [esi+0x204]
10034b5a:	83 f8 03             	cmp    eax,0x3
10034b5d:	0f 84 74 01 00 00    	je     0x10034cd7
10034b63:	83 f8 07             	cmp    eax,0x7
10034b66:	0f 84 ba 00 00 00    	je     0x10034c26
10034b6c:	83 f8 13             	cmp    eax,0x13
10034b6f:	0f 85 4a 02 00 00    	jne    0x10034dbf
10034b75:	68 64 df 1a 10       	push   0x101adf64
10034b7a:	e8 e1 b2 0a 00       	call   0x100dfe60
10034b7f:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034b85:	bf 08 00 00 00       	mov    edi,0x8
10034b8a:	83 c4 04             	add    esp,0x4
10034b8d:	8d 04 85 40 25 00 00 	lea    eax,[eax*4+0x2540]
10034b94:	2b b9 dc 05 00 00    	sub    edi,DWORD PTR [ecx+0x5dc]
10034b9a:	3b 3c 01             	cmp    edi,DWORD PTR [ecx+eax*1]
10034b9d:	7c 1d                	jl     0x10034bbc
10034b9f:	68 64 df 1a 10       	push   0x101adf64
10034ba4:	e8 b7 b2 0a 00       	call   0x100dfe60
10034ba9:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034baf:	83 c4 04             	add    esp,0x4
10034bb2:	8d 04 85 40 25 00 00 	lea    eax,[eax*4+0x2540]
10034bb9:	8b 3c 01             	mov    edi,DWORD PTR [ecx+eax*1]
10034bbc:	01 b9 dc 05 00 00    	add    DWORD PTR [ecx+0x5dc],edi
10034bc2:	68 64 df 1a 10       	push   0x101adf64
10034bc7:	e8 94 b2 0a 00       	call   0x100dfe60
10034bcc:	83 c4 04             	add    esp,0x4
10034bcf:	8d 0c 85 40 25 00 00 	lea    ecx,[eax*4+0x2540]
10034bd6:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10034bdc:	29 3c 01             	sub    DWORD PTR [ecx+eax*1],edi
10034bdf:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034be5:	e8 c6 12 0c 00       	call   0x100f5eb0
10034bea:	6a 01                	push   0x1
10034bec:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10034bf2:	b9 c0 18 21 10       	mov    ecx,0x102118c0
10034bf7:	c7 86 f0 01 00 00 00 	mov    DWORD PTR [esi+0x1f0],0x0
10034bfe:	00 00 00 
10034c01:	e8 0a 43 00 00       	call   0x10038f10
10034c06:	6a 64                	push   0x64
10034c08:	6a 00                	push   0x0
10034c0a:	83 ec 08             	sub    esp,0x8
10034c0d:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10034c14:	00 
10034c15:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10034c1c:	68 6c df 1a 10       	push   0x101adf6c
10034c21:	e9 5d 01 00 00       	jmp    0x10034d83
10034c26:	68 40 df 1a 10       	push   0x101adf40
10034c2b:	e8 30 b2 0a 00       	call   0x100dfe60
10034c30:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034c36:	bf 08 00 00 00       	mov    edi,0x8
10034c3b:	83 c4 04             	add    esp,0x4
10034c3e:	8d 04 85 40 25 00 00 	lea    eax,[eax*4+0x2540]
10034c45:	2b b9 dc 05 00 00    	sub    edi,DWORD PTR [ecx+0x5dc]
10034c4b:	3b 3c 01             	cmp    edi,DWORD PTR [ecx+eax*1]
10034c4e:	7c 1d                	jl     0x10034c6d
10034c50:	68 40 df 1a 10       	push   0x101adf40
10034c55:	e8 06 b2 0a 00       	call   0x100dfe60
10034c5a:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034c60:	83 c4 04             	add    esp,0x4
10034c63:	8d 04 85 40 25 00 00 	lea    eax,[eax*4+0x2540]
10034c6a:	8b 3c 01             	mov    edi,DWORD PTR [ecx+eax*1]
10034c6d:	01 b9 dc 05 00 00    	add    DWORD PTR [ecx+0x5dc],edi
10034c73:	68 40 df 1a 10       	push   0x101adf40
10034c78:	e8 e3 b1 0a 00       	call   0x100dfe60
10034c7d:	83 c4 04             	add    esp,0x4
10034c80:	8d 0c 85 40 25 00 00 	lea    ecx,[eax*4+0x2540]
10034c87:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10034c8d:	29 3c 01             	sub    DWORD PTR [ecx+eax*1],edi
10034c90:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034c96:	e8 15 12 0c 00       	call   0x100f5eb0
10034c9b:	6a 06                	push   0x6
10034c9d:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10034ca3:	b9 c0 18 21 10       	mov    ecx,0x102118c0
10034ca8:	c7 86 f0 01 00 00 00 	mov    DWORD PTR [esi+0x1f0],0x0
10034caf:	00 00 00 
10034cb2:	e8 59 42 00 00       	call   0x10038f10
10034cb7:	6a 64                	push   0x64
10034cb9:	6a 00                	push   0x0
10034cbb:	83 ec 08             	sub    esp,0x8
10034cbe:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10034cc5:	00 
10034cc6:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10034ccd:	68 48 df 1a 10       	push   0x101adf48
10034cd2:	e9 ac 00 00 00       	jmp    0x10034d83
10034cd7:	68 18 df 1a 10       	push   0x101adf18
10034cdc:	e8 7f b1 0a 00       	call   0x100dfe60
10034ce1:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034ce7:	bf 0f 00 00 00       	mov    edi,0xf
10034cec:	83 c4 04             	add    esp,0x4
10034cef:	8d 04 85 40 25 00 00 	lea    eax,[eax*4+0x2540]
10034cf6:	2b b9 dc 05 00 00    	sub    edi,DWORD PTR [ecx+0x5dc]
10034cfc:	3b 3c 01             	cmp    edi,DWORD PTR [ecx+eax*1]
10034cff:	7c 1d                	jl     0x10034d1e
10034d01:	68 18 df 1a 10       	push   0x101adf18
10034d06:	e8 55 b1 0a 00       	call   0x100dfe60
10034d0b:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034d11:	83 c4 04             	add    esp,0x4
10034d14:	8d 04 85 40 25 00 00 	lea    eax,[eax*4+0x2540]
10034d1b:	8b 3c 01             	mov    edi,DWORD PTR [ecx+eax*1]
10034d1e:	01 b9 dc 05 00 00    	add    DWORD PTR [ecx+0x5dc],edi
10034d24:	68 18 df 1a 10       	push   0x101adf18
10034d29:	e8 32 b1 0a 00       	call   0x100dfe60
10034d2e:	83 c4 04             	add    esp,0x4
10034d31:	8d 0c 85 40 25 00 00 	lea    ecx,[eax*4+0x2540]
10034d38:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10034d3e:	29 3c 01             	sub    DWORD PTR [ecx+eax*1],edi
10034d41:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034d47:	e8 64 11 0c 00       	call   0x100f5eb0
10034d4c:	6a 06                	push   0x6
10034d4e:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10034d54:	b9 c0 18 21 10       	mov    ecx,0x102118c0
10034d59:	c7 86 f0 01 00 00 00 	mov    DWORD PTR [esi+0x1f0],0x0
10034d60:	00 00 00 
10034d63:	e8 a8 41 00 00       	call   0x10038f10
10034d68:	6a 64                	push   0x64
10034d6a:	6a 00                	push   0x0
10034d6c:	83 ec 08             	sub    esp,0x8
10034d6f:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10034d76:	00 
10034d77:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10034d7e:	68 20 df 1a 10       	push   0x101adf20
10034d83:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10034d88:	6a 00                	push   0x0
10034d8a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10034d8e:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10034d95:	10 
10034d96:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10034d9d:	00 
10034d9e:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10034da5:	00 
10034da6:	f3 0f 11 05 bc 19 21 	movss  DWORD PTR ds:0x102119bc,xmm0
10034dad:	10 
10034dae:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10034db1:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10034db7:	e8 34 7c 0c 00       	call   0x100fc9f0
10034dbc:	83 c4 1c             	add    esp,0x1c
10034dbf:	5f                   	pop    edi
10034dc0:	5e                   	pop    esi
10034dc1:	c3                   	ret
