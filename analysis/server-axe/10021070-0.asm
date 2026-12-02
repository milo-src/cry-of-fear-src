
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10021070 <.text+0x20070>:
10021070:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10021075:	f3 0f 10 81 cc 01 00 	movss  xmm0,DWORD PTR [ecx+0x1cc]
1002107c:	00 
1002107d:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10021081:	0f 2f c1             	comiss xmm0,xmm1
10021084:	77 3c                	ja     0x100210c2
10021086:	f3 0f 10 81 d0 01 00 	movss  xmm0,DWORD PTR [ecx+0x1d0]
1002108d:	00 
1002108e:	0f 2f c1             	comiss xmm0,xmm1
10021091:	77 2f                	ja     0x100210c2
10021093:	f3 0f 10 81 d8 01 00 	movss  xmm0,DWORD PTR [ecx+0x1d8]
1002109a:	00 
1002109b:	0f 2f c1             	comiss xmm0,xmm1
1002109e:	77 22                	ja     0x100210c2
100210a0:	83 b9 28 01 00 00 00 	cmp    DWORD PTR [ecx+0x128],0x0
100210a7:	75 19                	jne    0x100210c2
100210a9:	83 b9 40 01 00 00 00 	cmp    DWORD PTR [ecx+0x140],0x0
100210b0:	75 10                	jne    0x100210c2
100210b2:	68 57 02 00 00       	push   0x257
100210b7:	6a 00                	push   0x0
100210b9:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100210bf:	83 c4 08             	add    esp,0x8
100210c2:	c3                   	ret
