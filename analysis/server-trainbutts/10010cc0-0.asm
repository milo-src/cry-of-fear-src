
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10010cc0 <.text+0xfcc0>:
10010cc0:	55                   	push   ebp
10010cc1:	8b ec                	mov    ebp,esp
10010cc3:	83 ec 0c             	sub    esp,0xc
10010cc6:	56                   	push   esi
10010cc7:	8b f1                	mov    esi,ecx
10010cc9:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10010ccc:	8b 82 48 02 00 00    	mov    eax,DWORD PTR [edx+0x248]
10010cd2:	83 e8 00             	sub    eax,0x0
10010cd5:	74 6e                	je     0x10010d45
10010cd7:	83 e8 01             	sub    eax,0x1
10010cda:	74 39                	je     0x10010d15
10010cdc:	83 e8 01             	sub    eax,0x1
10010cdf:	0f 85 b4 00 00 00    	jne    0x10010d99
10010ce5:	66 0f 6e 82 50 02 00 	movd   xmm0,DWORD PTR [edx+0x250]
10010cec:	00 
10010ced:	f3 0f 10 4a 10       	movss  xmm1,DWORD PTR [edx+0x10]
10010cf2:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10010cf5:	0f 2f c1             	comiss xmm0,xmm1
10010cf8:	76 14                	jbe    0x10010d0e
10010cfa:	f3 0f 10 82 58 02 00 	movss  xmm0,DWORD PTR [edx+0x258]
10010d01:	00 
10010d02:	f3 0f 58 c1          	addss  xmm0,xmm1
10010d06:	f3 0f 11 42 10       	movss  DWORD PTR [edx+0x10],xmm0
10010d0b:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10010d0e:	f3 0f 10 42 10       	movss  xmm0,DWORD PTR [edx+0x10]
10010d13:	eb 5e                	jmp    0x10010d73
10010d15:	66 0f 6e 82 50 02 00 	movd   xmm0,DWORD PTR [edx+0x250]
10010d1c:	00 
10010d1d:	f3 0f 10 4a 0c       	movss  xmm1,DWORD PTR [edx+0xc]
10010d22:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10010d25:	0f 2f c1             	comiss xmm0,xmm1
10010d28:	76 14                	jbe    0x10010d3e
10010d2a:	f3 0f 10 82 58 02 00 	movss  xmm0,DWORD PTR [edx+0x258]
10010d31:	00 
10010d32:	f3 0f 58 c1          	addss  xmm0,xmm1
10010d36:	f3 0f 11 42 0c       	movss  DWORD PTR [edx+0xc],xmm0
10010d3b:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10010d3e:	f3 0f 10 42 0c       	movss  xmm0,DWORD PTR [edx+0xc]
10010d43:	eb 2e                	jmp    0x10010d73
10010d45:	66 0f 6e 82 50 02 00 	movd   xmm0,DWORD PTR [edx+0x250]
10010d4c:	00 
10010d4d:	f3 0f 10 4a 08       	movss  xmm1,DWORD PTR [edx+0x8]
10010d52:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10010d55:	0f 2f c1             	comiss xmm0,xmm1
10010d58:	76 14                	jbe    0x10010d6e
10010d5a:	f3 0f 10 82 58 02 00 	movss  xmm0,DWORD PTR [edx+0x258]
10010d61:	00 
10010d62:	f3 0f 58 c1          	addss  xmm0,xmm1
10010d66:	f3 0f 11 42 08       	movss  DWORD PTR [edx+0x8],xmm0
10010d6b:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10010d6e:	f3 0f 10 42 08       	movss  xmm0,DWORD PTR [edx+0x8]
10010d73:	66 0f 6e 8a 50 02 00 	movd   xmm1,DWORD PTR [edx+0x250]
10010d7a:	00 
10010d7b:	0f 5b c9             	cvtdq2ps xmm1,xmm1
10010d7e:	0f 2f c1             	comiss xmm0,xmm1
10010d81:	72 16                	jb     0x10010d99
10010d83:	f3 0f 7e 82 68 02 00 	movq   xmm0,QWORD PTR [edx+0x268]
10010d8a:	00 
10010d8b:	66 0f d6 42 08       	movq   QWORD PTR [edx+0x8],xmm0
10010d90:	8b 82 70 02 00 00    	mov    eax,DWORD PTR [edx+0x270]
10010d96:	89 42 10             	mov    DWORD PTR [edx+0x10],eax
10010d99:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10010d9c:	83 ec 10             	sub    esp,0x10
10010d9f:	66 0f 6e 81 50 02 00 	movd   xmm0,DWORD PTR [ecx+0x250]
10010da6:	00 
10010da7:	8b 81 48 02 00 00    	mov    eax,DWORD PTR [ecx+0x248]
10010dad:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10010db0:	f3 0f 11 44 85 f4    	movss  DWORD PTR [ebp+eax*4-0xc],xmm0
10010db6:	8b c4                	mov    eax,esp
10010db8:	f3 0f 10 81 58 02 00 	movss  xmm0,DWORD PTR [ecx+0x258]
10010dbf:	00 
10010dc0:	8b ce                	mov    ecx,esi
10010dc2:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
10010dc8:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
10010dcd:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10010dd1:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
10010dd6:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10010ddb:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10010de0:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10010de5:	e8 d6 17 0f 00       	call   0x101025c0
10010dea:	5e                   	pop    esi
10010deb:	8b e5                	mov    esp,ebp
10010ded:	5d                   	pop    ebp
10010dee:	c3                   	ret
