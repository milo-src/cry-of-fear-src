
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10015e30 <.text+0x14e30>:
10015e30:	55                   	push   ebp
10015e31:	8b ec                	mov    ebp,esp
10015e33:	83 ec 0c             	sub    esp,0xc
10015e36:	0f 57 c0             	xorps  xmm0,xmm0
10015e39:	0f 2f 45 08          	comiss xmm0,DWORD PTR [ebp+0x8]
10015e3d:	56                   	push   esi
10015e3e:	8b f1                	mov    esi,ecx
10015e40:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10015e43:	72 43                	jb     0x10015e88
10015e45:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
10015e4c:	10 
10015e4d:	66 0f d6 41 5c       	movq   QWORD PTR [ecx+0x5c],xmm0
10015e52:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
10015e57:	89 41 64             	mov    DWORD PTR [ecx+0x64],eax
10015e5a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10015e5d:	f3 0f 7e 86 8c 01 00 	movq   xmm0,QWORD PTR [esi+0x18c]
10015e64:	00 
10015e65:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
10015e6a:	8b 86 94 01 00 00    	mov    eax,DWORD PTR [esi+0x194]
10015e70:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
10015e73:	8b ce                	mov    ecx,esi
10015e75:	e8 56 1c 00 00       	call   0x10017ad0
10015e7a:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
10015e81:	5e                   	pop    esi
10015e82:	8b e5                	mov    esp,ebp
10015e84:	5d                   	pop    ebp
10015e85:	c2 04 00             	ret    0x4
10015e88:	f3 0f 10 96 88 01 00 	movss  xmm2,DWORD PTR [esi+0x188]
10015e8f:	00 
10015e90:	f3 0f 10 59 44       	movss  xmm3,DWORD PTR [ecx+0x44]
10015e95:	f3 0f 10 49 48       	movss  xmm1,DWORD PTR [ecx+0x48]
10015e9a:	0f 57 15 e0 13 1a 10 	xorps  xmm2,XMMWORD PTR ds:0x101a13e0
10015ea1:	f3 0f 10 41 4c       	movss  xmm0,DWORD PTR [ecx+0x4c]
10015ea6:	f3 0f 59 da          	mulss  xmm3,xmm2
10015eaa:	51                   	push   ecx
10015eab:	f3 0f 59 ca          	mulss  xmm1,xmm2
10015eaf:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
10015eb6:	f3 0f 59 c2          	mulss  xmm0,xmm2
10015eba:	0f 14 d9             	unpcklps xmm3,xmm1
10015ebd:	66 0f d6 59 5c       	movq   QWORD PTR [ecx+0x5c],xmm3
10015ec2:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
10015ec7:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
10015eca:	89 41 64             	mov    DWORD PTR [ecx+0x64],eax
10015ecd:	8b ce                	mov    ecx,esi
10015ecf:	8b 06                	mov    eax,DWORD PTR [esi]
10015ed1:	ff 50 08             	call   DWORD PTR [eax+0x8]
10015ed4:	5e                   	pop    esi
10015ed5:	8b e5                	mov    esp,ebp
10015ed7:	5d                   	pop    ebp
10015ed8:	c2 04 00             	ret    0x4
