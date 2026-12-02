
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f4c30 <.text+0xf3c30>:
100f4c30:	55                   	push   ebp
100f4c31:	8b ec                	mov    ebp,esp
100f4c33:	83 ec 0c             	sub    esp,0xc
100f4c36:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
100f4c39:	0f 57 c0             	xorps  xmm0,xmm0
100f4c3c:	56                   	push   esi
100f4c3d:	8b f1                	mov    esi,ecx
100f4c3f:	f3 0f 10 52 08       	movss  xmm2,DWORD PTR [edx+0x8]
100f4c44:	f3 0f 10 4a 0c       	movss  xmm1,DWORD PTR [edx+0xc]
100f4c49:	f3 0f 58 d0          	addss  xmm2,xmm0
100f4c4d:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100f4c50:	f3 0f 58 c8          	addss  xmm1,xmm0
100f4c54:	f3 0f 10 42 10       	movss  xmm0,DWORD PTR [edx+0x10]
100f4c59:	f3 0f 58 05 28 97 1a 	addss  xmm0,DWORD PTR ds:0x101a9728
100f4c60:	10 
100f4c61:	0f 14 d1             	unpcklps xmm2,xmm1
100f4c64:	66 0f d6 51 08       	movq   QWORD PTR [ecx+0x8],xmm2
100f4c69:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
100f4c6e:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
100f4c71:	89 41 10             	mov    DWORD PTR [ecx+0x10],eax
100f4c74:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100f4c77:	f3 0f 7e 42 74       	movq   xmm0,QWORD PTR [edx+0x74]
100f4c7c:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
100f4c81:	8b 42 7c             	mov    eax,DWORD PTR [edx+0x7c]
100f4c84:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
100f4c87:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100f4c8a:	8b 82 0c 02 00 00    	mov    eax,DWORD PTR [edx+0x20c]
100f4c90:	51                   	push   ecx
100f4c91:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100f4c98:	89 81 9c 01 00 00    	mov    DWORD PTR [ecx+0x19c],eax
100f4c9e:	8b ce                	mov    ecx,esi
100f4ca0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100f4ca3:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
100f4caa:	00 00 00 
100f4cad:	8b 06                	mov    eax,DWORD PTR [esi]
100f4caf:	ff 50 08             	call   DWORD PTR [eax+0x8]
100f4cb2:	5e                   	pop    esi
100f4cb3:	8b e5                	mov    esp,ebp
100f4cb5:	5d                   	pop    ebp
100f4cb6:	c2 04 00             	ret    0x4
