
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c3310 <.text+0xc2310>:
100c3310:	8b 81 14 02 00 00    	mov    eax,DWORD PTR [ecx+0x214]
100c3316:	48                   	dec    eax
100c3317:	83 f8 1b             	cmp    eax,0x1b
100c331a:	77 3e                	ja     0x100c335a
100c331c:	0f b6 80 84 33 0c 10 	movzx  eax,BYTE PTR [eax+0x100c3384]
100c3323:	ff 24 85 74 33 0c 10 	jmp    DWORD PTR [eax*4+0x100c3374]
100c332a:	b8 14 00 00 00       	mov    eax,0x14
100c332f:	66 0f 6e c0          	movd   xmm0,eax
100c3333:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100c3336:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100c3339:	f3 0f 11 80 b0 00 00 	movss  DWORD PTR [eax+0xb0],xmm0
100c3340:	00 
100c3341:	c3                   	ret
100c3342:	b8 3c 00 00 00       	mov    eax,0x3c
100c3347:	66 0f 6e c0          	movd   xmm0,eax
100c334b:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100c334e:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100c3351:	f3 0f 11 80 b0 00 00 	movss  DWORD PTR [eax+0xb0],xmm0
100c3358:	00 
100c3359:	c3                   	ret
100c335a:	b8 1e 00 00 00       	mov    eax,0x1e
100c335f:	66 0f 6e c0          	movd   xmm0,eax
100c3363:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100c3366:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100c3369:	f3 0f 11 80 b0 00 00 	movss  DWORD PTR [eax+0xb0],xmm0
100c3370:	00 
100c3371:	c3                   	ret
