
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10110b80 <.text+0x10fb80>:
10110b80:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10110b83:	0f 57 c9             	xorps  xmm1,xmm1
10110b86:	c7 80 08 01 00 00 08 	mov    DWORD PTR [eax+0x108],0x8
10110b8d:	00 00 00 
10110b90:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10110b93:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
10110b9a:	00 00 00 
10110b9d:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10110ba0:	c7 80 50 01 00 00 00 	mov    DWORD PTR [eax+0x150],0x0
10110ba7:	00 00 00 
10110baa:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10110bad:	c7 80 4c 01 00 00 02 	mov    DWORD PTR [eax+0x14c],0x2
10110bb4:	00 00 00 
10110bb7:	f3 0f 10 81 1c 01 00 	movss  xmm0,DWORD PTR [ecx+0x11c]
10110bbe:	00 
10110bbf:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
10110bc2:	0f 2e c1             	ucomiss xmm0,xmm1
10110bc5:	8b 82 fc 01 00 00    	mov    eax,DWORD PTR [edx+0x1fc]
10110bcb:	89 81 18 01 00 00    	mov    DWORD PTR [ecx+0x118],eax
10110bd1:	9f                   	lahf
10110bd2:	f6 c4 44             	test   ah,0x44
10110bd5:	7a 0a                	jp     0x10110be1
10110bd7:	c7 81 1c 01 00 00 00 	mov    DWORD PTR [ecx+0x11c],0x43fa0000
10110bde:	00 fa 43 
10110be1:	f3 0f 10 81 20 01 00 	movss  xmm0,DWORD PTR [ecx+0x120]
10110be8:	00 
10110be9:	0f 2e c1             	ucomiss xmm0,xmm1
10110bec:	9f                   	lahf
10110bed:	f6 c4 44             	test   ah,0x44
10110bf0:	7a 0a                	jp     0x10110bfc
10110bf2:	c7 81 20 01 00 00 00 	mov    DWORD PTR [ecx+0x120],0x43fa0000
10110bf9:	00 fa 43 
10110bfc:	c7 82 48 02 00 00 00 	mov    DWORD PTR [edx+0x248],0x0
10110c03:	00 00 00 
10110c06:	8b 81 44 01 00 00    	mov    eax,DWORD PTR [ecx+0x144]
10110c0c:	85 c0                	test   eax,eax
10110c0e:	74 0f                	je     0x10110c1f
10110c10:	66 0f 6e c0          	movd   xmm0,eax
10110c14:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10110c17:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10110c1a:	f3 0f 11 40 58       	movss  DWORD PTR [eax+0x58],xmm0
10110c1f:	c3                   	ret
