
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ffef0 <.text+0xfeef0>:
100ffef0:	55                   	push   ebp
100ffef1:	8b ec                	mov    ebp,esp
100ffef3:	56                   	push   esi
100ffef4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100ffef7:	57                   	push   edi
100ffef8:	8b f9                	mov    edi,ecx
100ffefa:	56                   	push   esi
100ffefb:	ff b7 f0 00 00 00    	push   DWORD PTR [edi+0xf0]
100fff01:	e8 5a 91 01 00       	call   0x10119060
100fff06:	83 c4 08             	add    esp,0x8
100fff09:	85 c0                	test   eax,eax
100fff0b:	0f 84 dc 00 00 00    	je     0x100fffed
100fff11:	8b 06                	mov    eax,DWORD PTR [esi]
100fff13:	8b ce                	mov    ecx,esi
100fff15:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100fff1b:	85 c0                	test   eax,eax
100fff1d:	0f 84 ca 00 00 00    	je     0x100fffed
100fff23:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100fff26:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
100fff2c:	39 8e b8 22 00 00    	cmp    DWORD PTR [esi+0x22b8],ecx
100fff32:	0f 84 b5 00 00 00    	je     0x100fffed
100fff38:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100fff3b:	0f 57 c0             	xorps  xmm0,xmm0
100fff3e:	f3 0f 10 8a 68 02 00 	movss  xmm1,DWORD PTR [edx+0x268]
100fff45:	00 
100fff46:	0f 2e c8             	ucomiss xmm1,xmm0
100fff49:	9f                   	lahf
100fff4a:	f6 c4 44             	test   ah,0x44
100fff4d:	7b 37                	jnp    0x100fff86
100fff4f:	83 be 00 23 00 00 00 	cmp    DWORD PTR [esi+0x2300],0x0
100fff56:	74 10                	je     0x100fff68
100fff58:	f3 0f 2c 87 ec 00 00 	cvttss2si eax,DWORD PTR [edi+0xec]
100fff5f:	00 
100fff60:	89 86 84 22 00 00    	mov    DWORD PTR [esi+0x2284],eax
100fff66:	eb 73                	jmp    0x100fffdb
100fff68:	89 8e b8 22 00 00    	mov    DWORD PTR [esi+0x22b8],ecx
100fff6e:	8b 87 ec 00 00 00    	mov    eax,DWORD PTR [edi+0xec]
100fff74:	89 86 bc 22 00 00    	mov    DWORD PTR [esi+0x22bc],eax
100fff7a:	c7 86 c0 22 00 00 00 	mov    DWORD PTR [esi+0x22c0],0x0
100fff81:	00 00 00 
100fff84:	eb 2a                	jmp    0x100fffb0
100fff86:	89 8e b8 22 00 00    	mov    DWORD PTR [esi+0x22b8],ecx
100fff8c:	8b 87 ec 00 00 00    	mov    eax,DWORD PTR [edi+0xec]
100fff92:	89 86 bc 22 00 00    	mov    DWORD PTR [esi+0x22bc],eax
100fff98:	c7 86 c0 22 00 00 00 	mov    DWORD PTR [esi+0x22c0],0x0
100fff9f:	00 00 00 
100fffa2:	f3 0f 2c 87 ec 00 00 	cvttss2si eax,DWORD PTR [edi+0xec]
100fffa9:	00 
100fffaa:	89 86 84 22 00 00    	mov    DWORD PTR [esi+0x2284],eax
100fffb0:	ff b2 0c 02 00 00    	push   DWORD PTR [edx+0x20c]
100fffb6:	6a 00                	push   0x0
100fffb8:	6a 25                	push   0x25
100fffba:	6a 01                	push   0x1
100fffbc:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100fffc2:	f3 0f 2c 87 ec 00 00 	cvttss2si eax,DWORD PTR [edi+0xec]
100fffc9:	00 
100fffca:	98                   	cwde
100fffcb:	50                   	push   eax
100fffcc:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100fffd2:	83 c4 14             	add    esp,0x14
100fffd5:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100fffdb:	51                   	push   ecx
100fffdc:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100fffe3:	8b cf                	mov    ecx,edi
100fffe5:	6a 03                	push   0x3
100fffe7:	56                   	push   esi
100fffe8:	e8 43 29 00 00       	call   0x10102930
100fffed:	5f                   	pop    edi
100fffee:	5e                   	pop    esi
100fffef:	5d                   	pop    ebp
100ffff0:	c2 04 00             	ret    0x4
