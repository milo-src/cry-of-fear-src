
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009ed60 <.text+0x9dd60>:
1009ed60:	55                   	push   ebp
1009ed61:	8b ec                	mov    ebp,esp
1009ed63:	83 ec 0c             	sub    esp,0xc
1009ed66:	56                   	push   esi
1009ed67:	8b f1                	mov    esi,ecx
1009ed69:	83 be 04 01 00 00 00 	cmp    DWORD PTR [esi+0x104],0x0
1009ed70:	75 0c                	jne    0x1009ed7e
1009ed72:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
1009ed79:	5e                   	pop    esi
1009ed7a:	8b e5                	mov    esp,ebp
1009ed7c:	5d                   	pop    ebp
1009ed7d:	c3                   	ret
1009ed7e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009ed81:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1009ed88:	00 00 00 
1009ed8b:	8b 06                	mov    eax,DWORD PTR [esi]
1009ed8d:	ff 50 30             	call   DWORD PTR [eax+0x30]
1009ed90:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009ed95:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009ed98:	8b 00                	mov    eax,DWORD PTR [eax]
1009ed9a:	89 81 e8 01 00 00    	mov    DWORD PTR [ecx+0x1e8],eax
1009eda0:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009eda3:	f3 0f 10 81 54 01 00 	movss  xmm0,DWORD PTR [ecx+0x154]
1009edaa:	00 
1009edab:	0f 2e 05 34 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f34
1009edb2:	9f                   	lahf
1009edb3:	f6 c4 44             	test   ah,0x44
1009edb6:	7a 50                	jp     0x1009ee08
1009edb8:	f3 0f 10 81 58 01 00 	movss  xmm0,DWORD PTR [ecx+0x158]
1009edbf:	00 
1009edc0:	0f 2e 05 38 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f38
1009edc7:	9f                   	lahf
1009edc8:	f6 c4 44             	test   ah,0x44
1009edcb:	7a 3b                	jp     0x1009ee08
1009edcd:	f3 0f 10 81 5c 01 00 	movss  xmm0,DWORD PTR [ecx+0x15c]
1009edd4:	00 
1009edd5:	0f 2e 05 3c 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f3c
1009eddc:	9f                   	lahf
1009eddd:	f6 c4 44             	test   ah,0x44
1009ede0:	7a 26                	jp     0x1009ee08
1009ede2:	f3 0f 10 05 c0 22 1a 	movss  xmm0,DWORD PTR ds:0x101a22c0
1009ede9:	10 
1009edea:	0f 14 c0             	unpcklps xmm0,xmm0
1009eded:	c7 45 fc 00 00 7f 43 	mov    DWORD PTR [ebp-0x4],0x437f0000
1009edf4:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1009edf7:	66 0f d6 81 54 01 00 	movq   QWORD PTR [ecx+0x154],xmm0
1009edfe:	00 
1009edff:	89 81 5c 01 00 00    	mov    DWORD PTR [ecx+0x15c],eax
1009ee05:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009ee08:	f3 0f 10 81 68 01 00 	movss  xmm0,DWORD PTR [ecx+0x168]
1009ee0f:	00 
1009ee10:	0f 57 c9             	xorps  xmm1,xmm1
1009ee13:	0f 2e c1             	ucomiss xmm0,xmm1
1009ee16:	9f                   	lahf
1009ee17:	f6 c4 44             	test   ah,0x44
1009ee1a:	7a 0a                	jp     0x1009ee26
1009ee1c:	c7 81 68 01 00 00 00 	mov    DWORD PTR [ecx+0x168],0x44800000
1009ee23:	00 80 44 
1009ee26:	f3 0f 10 86 e8 00 00 	movss  xmm0,DWORD PTR [esi+0xe8]
1009ee2d:	00 
1009ee2e:	0f 2e c1             	ucomiss xmm0,xmm1
1009ee31:	9f                   	lahf
1009ee32:	f6 c4 44             	test   ah,0x44
1009ee35:	0f 8a a3 00 00 00    	jp     0x1009eede
1009ee3b:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009ee3e:	f6 81 a4 01 00 00 08 	test   BYTE PTR [ecx+0x1a4],0x8
1009ee45:	0f 85 93 00 00 00    	jne    0x1009eede
1009ee4b:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
1009ee52:	f3 0f 10 81 e4 01 00 	movss  xmm0,DWORD PTR [ecx+0x1e4]
1009ee59:	00 
1009ee5a:	0f 2e c1             	ucomiss xmm0,xmm1
1009ee5d:	9f                   	lahf
1009ee5e:	f6 c4 44             	test   ah,0x44
1009ee61:	7a 09                	jp     0x1009ee6c
1009ee63:	83 b9 cc 01 00 00 00 	cmp    DWORD PTR [ecx+0x1cc],0x0
1009ee6a:	74 19                	je     0x1009ee85
1009ee6c:	8b 06                	mov    eax,DWORD PTR [esi]
1009ee6e:	51                   	push   ecx
1009ee6f:	8b ce                	mov    ecx,esi
1009ee71:	c7 46 78 d0 16 0a 10 	mov    DWORD PTR [esi+0x78],0x100a16d0
1009ee78:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
1009ee7f:	ff 50 08             	call   DWORD PTR [eax+0x8]
1009ee82:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009ee85:	83 b9 d0 01 00 00 00 	cmp    DWORD PTR [ecx+0x1d0],0x0
1009ee8c:	0f 84 96 00 00 00    	je     0x1009ef28
1009ee92:	f6 81 a4 01 00 00 01 	test   BYTE PTR [ecx+0x1a4],0x1
1009ee99:	75 2a                	jne    0x1009eec5
1009ee9b:	c7 81 18 01 00 00 80 	mov    DWORD PTR [ecx+0x118],0x80
1009eea2:	00 00 00 
1009eea5:	8b ce                	mov    ecx,esi
1009eea7:	c7 86 dc 00 00 00 00 	mov    DWORD PTR [esi+0xdc],0x0
1009eeae:	00 00 00 
1009eeb1:	e8 1a 8c f7 ff       	call   0x10017ad0
1009eeb6:	c7 86 80 00 00 00 80 	mov    DWORD PTR [esi+0x80],0x100a1480
1009eebd:	14 0a 10 
1009eec0:	5e                   	pop    esi
1009eec1:	8b e5                	mov    esp,ebp
1009eec3:	5d                   	pop    ebp
1009eec4:	c3                   	ret
1009eec5:	c7 86 dc 00 00 00 01 	mov    DWORD PTR [esi+0xdc],0x1
1009eecc:	00 00 00 
1009eecf:	c7 86 80 00 00 00 80 	mov    DWORD PTR [esi+0x80],0x100a1480
1009eed6:	14 0a 10 
1009eed9:	5e                   	pop    esi
1009eeda:	8b e5                	mov    esp,ebp
1009eedc:	5d                   	pop    ebp
1009eedd:	c3                   	ret
1009eede:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009eee1:	c7 86 dc 00 00 00 00 	mov    DWORD PTR [esi+0xdc],0x0
1009eee8:	00 00 00 
1009eeeb:	8b 88 d0 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d0]
1009eef1:	85 c9                	test   ecx,ecx
1009eef3:	74 1d                	je     0x1009ef12
1009eef5:	c7 86 80 00 00 00 60 	mov    DWORD PTR [esi+0x80],0x100a0360
1009eefc:	03 0a 10 
1009eeff:	8b 88 d0 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d0]
1009ef05:	85 c9                	test   ecx,ecx
1009ef07:	74 09                	je     0x1009ef12
1009ef09:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
1009ef10:	74 16                	je     0x1009ef28
1009ef12:	8b 06                	mov    eax,DWORD PTR [esi]
1009ef14:	51                   	push   ecx
1009ef15:	8b ce                	mov    ecx,esi
1009ef17:	c7 46 78 20 ff 09 10 	mov    DWORD PTR [esi+0x78],0x1009ff20
1009ef1e:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1009ef25:	ff 50 08             	call   DWORD PTR [eax+0x8]
1009ef28:	5e                   	pop    esi
1009ef29:	8b e5                	mov    esp,ebp
1009ef2b:	5d                   	pop    ebp
1009ef2c:	c3                   	ret
