
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10011d00 <.text+0x10d00>:
10011d00:	56                   	push   esi
10011d01:	8b f1                	mov    esi,ecx
10011d03:	83 ec 0c             	sub    esp,0xc
10011d06:	8b d4                	mov    edx,esp
10011d08:	8b 86 00 01 00 00    	mov    eax,DWORD PTR [esi+0x100]
10011d0e:	89 02                	mov    DWORD PTR [edx],eax
10011d10:	8b 86 04 01 00 00    	mov    eax,DWORD PTR [esi+0x104]
10011d16:	89 42 04             	mov    DWORD PTR [edx+0x4],eax
10011d19:	8b 86 08 01 00 00    	mov    eax,DWORD PTR [esi+0x108]
10011d1f:	56                   	push   esi
10011d20:	89 42 08             	mov    DWORD PTR [edx+0x8],eax
10011d23:	e8 b8 2b 0b 00       	call   0x100c48e0
10011d28:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10011d2b:	83 c4 10             	add    esp,0x10
10011d2e:	8b ce                	mov    ecx,esi
10011d30:	c7 80 fc 01 00 00 00 	mov    DWORD PTR [eax+0x1fc],0x0
10011d37:	00 00 00 
10011d3a:	e8 91 5d 00 00       	call   0x10017ad0
10011d3f:	f3 0f 10 05 34 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f34
10011d46:	10 
10011d47:	83 ec 0c             	sub    esp,0xc
10011d4a:	8b c4                	mov    eax,esp
10011d4c:	56                   	push   esi
10011d4d:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10011d51:	f3 0f 10 05 38 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f38
10011d58:	10 
10011d59:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10011d5e:	f3 0f 10 05 3c 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f3c
10011d65:	10 
10011d66:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10011d6b:	e8 20 2e 0b 00       	call   0x100c4b90
10011d70:	83 c4 10             	add    esp,0x10
10011d73:	5e                   	pop    esi
10011d74:	c3                   	ret
