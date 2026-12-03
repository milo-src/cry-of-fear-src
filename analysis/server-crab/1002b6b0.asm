
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002b6b0 <.text+0x2a6b0>:
1002b6b0:	55                   	push   ebp
1002b6b1:	8b ec                	mov    ebp,esp
1002b6b3:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1002b6b6:	8b 55 1c             	mov    edx,DWORD PTR [ebp+0x1c]
1002b6b9:	f3 0f 10 80 70 01 00 	movss  xmm0,DWORD PTR [eax+0x170]
1002b6c0:	00 
1002b6c1:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
1002b6c8:	9f                   	lahf
1002b6c9:	f6 c4 44             	test   ah,0x44
1002b6cc:	7b 09                	jnp    0x1002b6d7
1002b6ce:	8b 42 34             	mov    eax,DWORD PTR [edx+0x34]
1002b6d1:	89 81 1c 02 00 00    	mov    DWORD PTR [ecx+0x21c],eax
1002b6d7:	ff 75 20             	push   DWORD PTR [ebp+0x20]
1002b6da:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
1002b6df:	52                   	push   edx
1002b6e0:	83 ec 0c             	sub    esp,0xc
1002b6e3:	8b c4                	mov    eax,esp
1002b6e5:	51                   	push   ecx
1002b6e6:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1002b6ea:	f3 0f 10 45 14       	movss  xmm0,DWORD PTR [ebp+0x14]
1002b6ef:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1002b6f4:	f3 0f 10 45 18       	movss  xmm0,DWORD PTR [ebp+0x18]
1002b6f9:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1002b6fe:	f3 0f 10 45 0c       	movss  xmm0,DWORD PTR [ebp+0xc]
1002b703:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002b708:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1002b70b:	e8 c0 0d 06 00       	call   0x1008c4d0
1002b710:	5d                   	pop    ebp
1002b711:	c2 1c 00             	ret    0x1c
