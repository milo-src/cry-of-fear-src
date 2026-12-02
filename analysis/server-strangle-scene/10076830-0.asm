
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10076830 <.text+0x75830>:
10076830:	56                   	push   esi
10076831:	8b f1                	mov    esi,ecx
10076833:	8b 06                	mov    eax,DWORD PTR [esi]
10076835:	ff 50 30             	call   DWORD PTR [eax+0x30]
10076838:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007683b:	83 c0 08             	add    eax,0x8
1007683e:	50                   	push   eax
1007683f:	56                   	push   esi
10076840:	e8 9b 37 0a 00       	call   0x10119fe0
10076845:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10076848:	83 c4 08             	add    esp,0x8
1007684b:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
10076852:	00 00 00 
10076855:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10076858:	c7 80 18 01 00 00 80 	mov    DWORD PTR [eax+0x118],0x80
1007685f:	00 00 00 
10076862:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10076865:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
1007686c:	10 
1007686d:	5e                   	pop    esi
1007686e:	66 0f d6 41 74       	movq   QWORD PTR [ecx+0x74],xmm0
10076873:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
10076878:	89 41 7c             	mov    DWORD PTR [ecx+0x7c],eax
1007687b:	c3                   	ret
