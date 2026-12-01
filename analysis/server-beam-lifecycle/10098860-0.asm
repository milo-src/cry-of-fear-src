
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10098860 <.text+0x97860>:
10098860:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10098863:	8b 49 14             	mov    ecx,DWORD PTR [ecx+0x14]
10098866:	56                   	push   esi
10098867:	8b b0 a4 01 00 00    	mov    esi,DWORD PTR [eax+0x1a4]
1009886d:	81 e6 00 80 00 00    	and    esi,0x8000
10098873:	f7 de                	neg    esi
10098875:	1b f6                	sbb    esi,esi
10098877:	81 e6 00 00 00 80    	and    esi,0x80000000
1009887d:	85 c9                	test   ecx,ecx
1009887f:	74 05                	je     0x10098886
10098881:	8b 11                	mov    edx,DWORD PTR [ecx]
10098883:	ff 52 40             	call   DWORD PTR [edx+0x40]
10098886:	8b c6                	mov    eax,esi
10098888:	5e                   	pop    esi
10098889:	c3                   	ret
