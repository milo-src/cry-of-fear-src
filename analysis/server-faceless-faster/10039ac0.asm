
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10039ac0 <.text+0x38ac0>:
10039ac0:	55                   	push   ebp
10039ac1:	8b ec                	mov    ebp,esp
10039ac3:	51                   	push   ecx
10039ac4:	56                   	push   esi
10039ac5:	68 1c af 1a 10       	push   0x101aaf1c
10039aca:	8b f1                	mov    esi,ecx
10039acc:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
10039ad2:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10039ad5:	f3 0f 2c 45 fc       	cvttss2si eax,DWORD PTR [ebp-0x4]
10039ada:	83 c4 04             	add    esp,0x4
10039add:	66 0f 6e c0          	movd   xmm0,eax
10039ae1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10039ae4:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10039ae7:	5e                   	pop    esi
10039ae8:	f3 0f 11 80 b0 00 00 	movss  DWORD PTR [eax+0xb0],xmm0
10039aef:	00 
10039af0:	8b e5                	mov    esp,ebp
10039af2:	5d                   	pop    ebp
10039af3:	c3                   	ret
