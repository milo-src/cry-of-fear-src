
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10065760 <.text+0x64760>:
10065760:	8b 91 60 01 00 00    	mov    edx,DWORD PTR [ecx+0x160]
10065766:	80 ba ea 21 00 00 00 	cmp    BYTE PTR [edx+0x21ea],0x0
1006576d:	75 24                	jne    0x10065793
1006576f:	8b 81 e4 01 00 00    	mov    eax,DWORD PTR [ecx+0x1e4]
10065775:	8d 04 c0             	lea    eax,[eax+eax*8]
10065778:	c1 e0 03             	shl    eax,0x3
1006577b:	89 81 f8 01 00 00    	mov    DWORD PTR [ecx+0x1f8],eax
10065781:	66 0f 6e c0          	movd   xmm0,eax
10065785:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
10065788:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1006578b:	f3 0f 11 80 94 02 00 	movss  DWORD PTR [eax+0x294],xmm0
10065792:	00 
10065793:	c3                   	ret
