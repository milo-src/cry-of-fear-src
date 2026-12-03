
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10024dc0 <.text+0x23dc0>:
10024dc0:	55                   	push   ebp
10024dc1:	8b ec                	mov    ebp,esp
10024dc3:	51                   	push   ecx
10024dc4:	56                   	push   esi
10024dc5:	68 1c af 1a 10       	push   0x101aaf1c
10024dca:	8b f1                	mov    esi,ecx
10024dcc:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
10024dd2:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10024dd5:	f3 0f 2c 45 fc       	cvttss2si eax,DWORD PTR [ebp-0x4]
10024dda:	83 c4 04             	add    esp,0x4
10024ddd:	66 0f 6e c0          	movd   xmm0,eax
10024de1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10024de4:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10024de7:	5e                   	pop    esi
10024de8:	f3 0f 11 80 b0 00 00 	movss  DWORD PTR [eax+0xb0],xmm0
10024def:	00 
10024df0:	8b e5                	mov    esp,ebp
10024df2:	5d                   	pop    ebp
10024df3:	c3                   	ret
