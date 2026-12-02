
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10028070 <.text+0x27070>:
10028070:	55                   	push   ebp
10028071:	8b ec                	mov    ebp,esp
10028073:	51                   	push   ecx
10028074:	56                   	push   esi
10028075:	68 1c af 1a 10       	push   0x101aaf1c
1002807a:	8b f1                	mov    esi,ecx
1002807c:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
10028082:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10028085:	f3 0f 2c 45 fc       	cvttss2si eax,DWORD PTR [ebp-0x4]
1002808a:	83 c4 04             	add    esp,0x4
1002808d:	66 0f 6e c0          	movd   xmm0,eax
10028091:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10028094:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10028097:	5e                   	pop    esi
10028098:	f3 0f 11 80 b0 00 00 	movss  DWORD PTR [eax+0xb0],xmm0
1002809f:	00 
100280a0:	8b e5                	mov    esp,ebp
100280a2:	5d                   	pop    ebp
100280a3:	c3                   	ret
