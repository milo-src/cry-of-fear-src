
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10098b90 <.text+0x97b90>:
10098b90:	55                   	push   ebp
10098b91:	8b ec                	mov    ebp,esp
10098b93:	56                   	push   esi
10098b94:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10098b97:	8b f1                	mov    esi,ecx
10098b99:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10098b9c:	8b 82 4c 01 00 00    	mov    eax,DWORD PTR [edx+0x14c]
10098ba2:	25 f0 00 00 00       	and    eax,0xf0
10098ba7:	83 c8 01             	or     eax,0x1
10098baa:	89 82 4c 01 00 00    	mov    DWORD PTR [edx+0x14c],eax
10098bb0:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10098bb3:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10098bb6:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
10098bba:	66 0f d6 42 08       	movq   QWORD PTR [edx+0x8],xmm0
10098bbf:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
10098bc2:	89 42 10             	mov    DWORD PTR [edx+0x10],eax
10098bc5:	e8 b6 32 00 00       	call   0x1009be80
10098bca:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10098bcd:	8b ce                	mov    ecx,esi
10098bcf:	81 a0 2c 01 00 00 ff 	and    DWORD PTR [eax+0x12c],0xfff
10098bd6:	0f 00 00 
10098bd9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10098bdc:	81 a0 10 01 00 00 ff 	and    DWORD PTR [eax+0x110],0xfff
10098be3:	0f 00 00 
10098be6:	e8 f5 14 00 00       	call   0x1009a0e0
10098beb:	5e                   	pop    esi
10098bec:	5d                   	pop    ebp
10098bed:	c2 08 00             	ret    0x8
