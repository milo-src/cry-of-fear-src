
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007c1f0 <.text+0x7b1f0>:
1007c1f0:	55                   	push   ebp
1007c1f1:	8b ec                	mov    ebp,esp
1007c1f3:	51                   	push   ecx
1007c1f4:	56                   	push   esi
1007c1f5:	68 1c af 1a 10       	push   0x101aaf1c
1007c1fa:	8b f1                	mov    esi,ecx
1007c1fc:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
1007c202:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1007c205:	f3 0f 2c 45 fc       	cvttss2si eax,DWORD PTR [ebp-0x4]
1007c20a:	83 c4 04             	add    esp,0x4
1007c20d:	66 0f 6e c0          	movd   xmm0,eax
1007c211:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007c214:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1007c217:	5e                   	pop    esi
1007c218:	f3 0f 11 80 b0 00 00 	movss  DWORD PTR [eax+0xb0],xmm0
1007c21f:	00 
1007c220:	8b e5                	mov    esp,ebp
1007c222:	5d                   	pop    ebp
1007c223:	c3                   	ret
