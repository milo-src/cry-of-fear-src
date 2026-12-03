
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002b0a0 <.text+0x2a0a0>:
1002b0a0:	55                   	push   ebp
1002b0a1:	8b ec                	mov    ebp,esp
1002b0a3:	51                   	push   ecx
1002b0a4:	56                   	push   esi
1002b0a5:	68 1c af 1a 10       	push   0x101aaf1c
1002b0aa:	8b f1                	mov    esi,ecx
1002b0ac:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
1002b0b2:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1002b0b5:	f3 0f 2c 45 fc       	cvttss2si eax,DWORD PTR [ebp-0x4]
1002b0ba:	83 c4 04             	add    esp,0x4
1002b0bd:	66 0f 6e c0          	movd   xmm0,eax
1002b0c1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002b0c4:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1002b0c7:	5e                   	pop    esi
1002b0c8:	f3 0f 11 80 b0 00 00 	movss  DWORD PTR [eax+0xb0],xmm0
1002b0cf:	00 
1002b0d0:	8b e5                	mov    esp,ebp
1002b0d2:	5d                   	pop    ebp
1002b0d3:	c3                   	ret
