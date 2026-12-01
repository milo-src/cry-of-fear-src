
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100bdd30 <.text+0xbcd30>:
100bdd30:	55                   	push   ebp
100bdd31:	8b ec                	mov    ebp,esp
100bdd33:	83 e4 f8             	and    esp,0xfffffff8
100bdd36:	51                   	push   ecx
100bdd37:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100bdd3a:	56                   	push   esi
100bdd3b:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100bdd3e:	f3 0f 10 0e          	movss  xmm1,DWORD PTR [esi]
100bdd42:	f3 0f 10 56 04       	movss  xmm2,DWORD PTR [esi+0x4]
100bdd47:	f3 0f 5c 50 0c       	subss  xmm2,DWORD PTR [eax+0xc]
100bdd4c:	f3 0f 5c 48 08       	subss  xmm1,DWORD PTR [eax+0x8]
100bdd51:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
100bdd56:	f3 0f 5c 40 10       	subss  xmm0,DWORD PTR [eax+0x10]
100bdd5b:	f3 0f 59 d2          	mulss  xmm2,xmm2
100bdd5f:	f3 0f 59 c9          	mulss  xmm1,xmm1
100bdd63:	f3 0f 59 c0          	mulss  xmm0,xmm0
100bdd67:	f3 0f 58 d1          	addss  xmm2,xmm1
100bdd6b:	0f 57 c9             	xorps  xmm1,xmm1
100bdd6e:	f3 0f 58 d0          	addss  xmm2,xmm0
100bdd72:	0f 5a c2             	cvtps2pd xmm0,xmm2
100bdd75:	66 0f 2e c8          	ucomisd xmm1,xmm0
100bdd79:	77 06                	ja     0x100bdd81
100bdd7b:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100bdd7f:	eb 05                	jmp    0x100bdd86
100bdd81:	e8 0a e1 0a 00       	call   0x1016be90
100bdd86:	66 0f 6e 4e 10       	movd   xmm1,DWORD PTR [esi+0x10]
100bdd8b:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100bdd8f:	5e                   	pop    esi
100bdd90:	0f 5b c9             	cvtdq2ps xmm1,xmm1
100bdd93:	f3 0f 5c c8          	subss  xmm1,xmm0
100bdd97:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
100bdd9c:	d9 04 24             	fld    DWORD PTR [esp]
100bdd9f:	8b e5                	mov    esp,ebp
100bdda1:	5d                   	pop    ebp
100bdda2:	c2 04 00             	ret    0x4
