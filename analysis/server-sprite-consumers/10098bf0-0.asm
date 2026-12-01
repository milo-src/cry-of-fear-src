
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10098bf0 <.text+0x97bf0>:
10098bf0:	55                   	push   ebp
10098bf1:	8b ec                	mov    ebp,esp
10098bf3:	56                   	push   esi
10098bf4:	8b f1                	mov    esi,ecx
10098bf6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10098bf9:	81 a0 4c 01 00 00 f0 	and    DWORD PTR [eax+0x14c],0xf0
10098c00:	00 00 00 
10098c03:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10098c06:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10098c09:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
10098c0d:	66 0f d6 42 08       	movq   QWORD PTR [edx+0x8],xmm0
10098c12:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
10098c15:	89 42 10             	mov    DWORD PTR [edx+0x10],eax
10098c18:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10098c1b:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
10098c1e:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
10098c22:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
10098c27:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
10098c2a:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
10098c2d:	8b ce                	mov    ecx,esi
10098c2f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10098c32:	81 a0 2c 01 00 00 ff 	and    DWORD PTR [eax+0x12c],0xfff
10098c39:	0f 00 00 
10098c3c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10098c3f:	81 a0 10 01 00 00 ff 	and    DWORD PTR [eax+0x110],0xfff
10098c46:	0f 00 00 
10098c49:	e8 92 14 00 00       	call   0x1009a0e0
10098c4e:	5e                   	pop    esi
10098c4f:	5d                   	pop    ebp
10098c50:	c2 08 00             	ret    0x8
