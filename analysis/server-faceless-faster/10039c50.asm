
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10039c50 <.text+0x38c50>:
10039c50:	55                   	push   ebp
10039c51:	8b ec                	mov    ebp,esp
10039c53:	83 e4 f0             	and    esp,0xfffffff0
10039c56:	83 ec 1c             	sub    esp,0x1c
10039c59:	83 7d 14 02          	cmp    DWORD PTR [ebp+0x14],0x2
10039c5d:	56                   	push   esi
10039c5e:	8b f1                	mov    esi,ecx
10039c60:	0f 85 84 01 00 00    	jne    0x10039dea
10039c66:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
10039c69:	f3 0f 10 0d d8 1d 1a 	movss  xmm1,DWORD PTR ds:0x101a1dd8
10039c70:	10 
10039c71:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10039c74:	f3 0f 10 81 d0 00 00 	movss  xmm0,DWORD PTR [ecx+0xd0]
10039c7b:	00 
10039c7c:	f3 0f 58 81 c4 00 00 	addss  xmm0,DWORD PTR [ecx+0xc4]
10039c83:	00 
10039c84:	f3 0f 10 60 08       	movss  xmm4,DWORD PTR [eax+0x8]
10039c89:	f3 0f 10 58 0c       	movss  xmm3,DWORD PTR [eax+0xc]
10039c8e:	f3 0f 10 50 10       	movss  xmm2,DWORD PTR [eax+0x10]
10039c93:	f3 0f 59 c1          	mulss  xmm0,xmm1
10039c97:	f3 0f 5c e0          	subss  xmm4,xmm0
10039c9b:	f3 0f 10 81 d4 00 00 	movss  xmm0,DWORD PTR [ecx+0xd4]
10039ca2:	00 
10039ca3:	f3 0f 58 81 c8 00 00 	addss  xmm0,DWORD PTR [ecx+0xc8]
10039caa:	00 
10039cab:	f3 0f 11 64 24 0c    	movss  DWORD PTR [esp+0xc],xmm4
10039cb1:	f3 0f 59 c1          	mulss  xmm0,xmm1
10039cb5:	f3 0f 5c d8          	subss  xmm3,xmm0
10039cb9:	f3 0f 10 81 d8 00 00 	movss  xmm0,DWORD PTR [ecx+0xd8]
10039cc0:	00 
10039cc1:	f3 0f 58 81 cc 00 00 	addss  xmm0,DWORD PTR [ecx+0xcc]
10039cc8:	00 
10039cc9:	f3 0f 11 5c 24 04    	movss  DWORD PTR [esp+0x4],xmm3
10039ccf:	f3 0f 59 c1          	mulss  xmm0,xmm1
10039cd3:	0f 28 cb             	movaps xmm1,xmm3
10039cd6:	f3 0f 59 cb          	mulss  xmm1,xmm3
10039cda:	f3 0f 5c d0          	subss  xmm2,xmm0
10039cde:	0f 28 c4             	movaps xmm0,xmm4
10039ce1:	f3 0f 59 c4          	mulss  xmm0,xmm4
10039ce5:	f3 0f 58 c8          	addss  xmm1,xmm0
10039ce9:	f3 0f 11 54 24 08    	movss  DWORD PTR [esp+0x8],xmm2
10039cef:	0f 28 c2             	movaps xmm0,xmm2
10039cf2:	f3 0f 59 c2          	mulss  xmm0,xmm2
10039cf6:	f3 0f 58 c8          	addss  xmm1,xmm0
10039cfa:	0f 5a c1             	cvtps2pd xmm0,xmm1
10039cfd:	0f 57 c9             	xorps  xmm1,xmm1
10039d00:	66 0f 2e c8          	ucomisd xmm1,xmm0
10039d04:	77 06                	ja     0x10039d0c
10039d06:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10039d0a:	eb 05                	jmp    0x10039d11
10039d0c:	e8 7f 21 13 00       	call   0x1016be90
10039d11:	0f 57 d2             	xorps  xmm2,xmm2
10039d14:	0f 57 c9             	xorps  xmm1,xmm1
10039d17:	f2 0f 5a d0          	cvtsd2ss xmm2,xmm0
10039d1b:	0f 29 4c 24 10       	movaps XMMWORD PTR [esp+0x10],xmm1
10039d20:	0f 2e d1             	ucomiss xmm2,xmm1
10039d23:	9f                   	lahf
10039d24:	f6 c4 44             	test   ah,0x44
10039d27:	7a 10                	jp     0x10039d39
10039d29:	f3 0f 11 4c 24 04    	movss  DWORD PTR [esp+0x4],xmm1
10039d2f:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
10039d36:	10 
10039d37:	eb 35                	jmp    0x10039d6e
10039d39:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
10039d40:	10 
10039d41:	f3 0f 5e c2          	divss  xmm0,xmm2
10039d45:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
10039d4b:	f3 0f 59 c8          	mulss  xmm1,xmm0
10039d4f:	0f 29 4c 24 10       	movaps XMMWORD PTR [esp+0x10],xmm1
10039d54:	f3 0f 10 4c 24 04    	movss  xmm1,DWORD PTR [esp+0x4]
10039d5a:	f3 0f 59 c8          	mulss  xmm1,xmm0
10039d5e:	f3 0f 11 4c 24 04    	movss  DWORD PTR [esp+0x4],xmm1
10039d64:	f3 0f 10 4c 24 08    	movss  xmm1,DWORD PTR [esp+0x8]
10039d6a:	f3 0f 59 c8          	mulss  xmm1,xmm0
10039d6e:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
10039d73:	51                   	push   ecx
10039d74:	8b ce                	mov    ecx,esi
10039d76:	f3 0f 11 4c 24 0c    	movss  DWORD PTR [esp+0xc],xmm1
10039d7c:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10039d81:	e8 1a e0 04 00       	call   0x10087da0
10039d86:	0f 28 4c 24 10       	movaps xmm1,XMMWORD PTR [esp+0x10]
10039d8b:	f3 0f 10 5c 24 04    	movss  xmm3,DWORD PTR [esp+0x4]
10039d91:	f3 0f 10 54 24 08    	movss  xmm2,DWORD PTR [esp+0x8]
10039d97:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10039d9a:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
10039d9e:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
10039da4:	f3 0f 59 c8          	mulss  xmm1,xmm0
10039da8:	f3 0f 59 d8          	mulss  xmm3,xmm0
10039dac:	f3 0f 58 49 20       	addss  xmm1,DWORD PTR [ecx+0x20]
10039db1:	f3 0f 59 d0          	mulss  xmm2,xmm0
10039db5:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
10039dba:	f3 0f 58 59 24       	addss  xmm3,DWORD PTR [ecx+0x24]
10039dbf:	f3 0f 58 51 28       	addss  xmm2,DWORD PTR [ecx+0x28]
10039dc4:	0f 5a c0             	cvtps2pd xmm0,xmm0
10039dc7:	0f 14 cb             	unpcklps xmm1,xmm3
10039dca:	f2 0f 59 05 78 13 1a 	mulsd  xmm0,QWORD PTR ds:0x101a1378
10039dd1:	10 
10039dd2:	f3 0f 11 54 24 18    	movss  DWORD PTR [esp+0x18],xmm2
10039dd8:	8b 44 24 18          	mov    eax,DWORD PTR [esp+0x18]
10039ddc:	66 0f d6 49 20       	movq   QWORD PTR [ecx+0x20],xmm1
10039de1:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
10039de4:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10039de8:	eb 05                	jmp    0x10039def
10039dea:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
10039def:	8b 06                	mov    eax,DWORD PTR [esi]
10039df1:	8b ce                	mov    ecx,esi
10039df3:	f3 0f 11 44 24 08    	movss  DWORD PTR [esp+0x8],xmm0
10039df9:	8b 80 bc 00 00 00    	mov    eax,DWORD PTR [eax+0xbc]
10039dff:	ff d0                	call   eax
10039e01:	85 c0                	test   eax,eax
10039e03:	74 13                	je     0x10039e18
10039e05:	80 be fc 01 00 00 00 	cmp    BYTE PTR [esi+0x1fc],0x0
10039e0c:	75 0a                	jne    0x10039e18
10039e0e:	8b 06                	mov    eax,DWORD PTR [esi]
10039e10:	8b ce                	mov    ecx,esi
10039e12:	ff 90 38 02 00 00    	call   DWORD PTR [eax+0x238]
10039e18:	ff 75 14             	push   DWORD PTR [ebp+0x14]
10039e1b:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
10039e21:	51                   	push   ecx
10039e22:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10039e27:	8b ce                	mov    ecx,esi
10039e29:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10039e2c:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10039e2f:	e8 1c 1e 05 00       	call   0x1008bc50
10039e34:	5e                   	pop    esi
10039e35:	8b e5                	mov    esp,ebp
10039e37:	5d                   	pop    ebp
10039e38:	c2 10 00             	ret    0x10
