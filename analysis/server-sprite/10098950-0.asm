
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10098950 <.text+0x97950>:
10098950:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10098953:	8b 49 14             	mov    ecx,DWORD PTR [ecx+0x14]
10098956:	56                   	push   esi
10098957:	8b b0 a4 01 00 00    	mov    esi,DWORD PTR [eax+0x1a4]
1009895d:	81 e6 00 80 00 00    	and    esi,0x8000
10098963:	f7 de                	neg    esi
10098965:	1b f6                	sbb    esi,esi
10098967:	81 e6 00 00 00 80    	and    esi,0x80000000
1009896d:	85 c9                	test   ecx,ecx
1009896f:	74 05                	je     0x10098976
10098971:	8b 11                	mov    edx,DWORD PTR [ecx]
10098973:	ff 52 40             	call   DWORD PTR [edx+0x40]
10098976:	8b c6                	mov    eax,esi
10098978:	5e                   	pop    esi
10098979:	c3                   	ret
