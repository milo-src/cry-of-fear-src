
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10112f60 <.text+0x111f60>:
10112f60:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10112f63:	83 b8 0c 01 00 00 00 	cmp    DWORD PTR [eax+0x10c],0x0
10112f6a:	75 34                	jne    0x10112fa0
10112f6c:	c7 80 0c 01 00 00 01 	mov    DWORD PTR [eax+0x10c],0x1
10112f73:	00 00 00 
10112f76:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10112f7b:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10112f80:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10112f87:	10 
10112f88:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10112f8d:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10112f90:	83 c0 08             	add    eax,0x8
10112f93:	50                   	push   eax
10112f94:	51                   	push   ecx
10112f95:	e8 46 70 00 00       	call   0x10119fe0
10112f9a:	83 c4 08             	add    esp,0x8
10112f9d:	c2 10 00             	ret    0x10
10112fa0:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
10112fa7:	00 00 00 
10112faa:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10112fad:	83 c0 08             	add    eax,0x8
10112fb0:	50                   	push   eax
10112fb1:	51                   	push   ecx
10112fb2:	e8 29 70 00 00       	call   0x10119fe0
10112fb7:	83 c4 08             	add    esp,0x8
10112fba:	c2 10 00             	ret    0x10
