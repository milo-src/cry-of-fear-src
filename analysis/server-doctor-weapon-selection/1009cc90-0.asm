
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009cc90 <.text+0x9bc90>:
1009cc90:	56                   	push   esi
1009cc91:	8b f1                	mov    esi,ecx
1009cc93:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009cc96:	83 c0 08             	add    eax,0x8
1009cc99:	50                   	push   eax
1009cc9a:	56                   	push   esi
1009cc9b:	e8 40 d3 07 00       	call   0x10119fe0
1009cca0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009cca3:	83 c4 08             	add    esp,0x8
1009cca6:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1009ccad:	00 00 00 
1009ccb0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009ccb3:	c7 80 18 01 00 00 80 	mov    DWORD PTR [eax+0x118],0x80
1009ccba:	00 00 00 
1009ccbd:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009ccc0:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
1009ccc7:	10 
1009ccc8:	5e                   	pop    esi
1009ccc9:	66 0f d6 41 74       	movq   QWORD PTR [ecx+0x74],xmm0
1009ccce:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
1009ccd3:	89 41 7c             	mov    DWORD PTR [ecx+0x7c],eax
1009ccd6:	c3                   	ret
