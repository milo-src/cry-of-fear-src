
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100630e0 <.text+0x620e0>:
100630e0:	55                   	push   ebp
100630e1:	8b ec                	mov    ebp,esp
100630e3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100630e6:	05 c0 84 00 00       	add    eax,0x84c0
100630eb:	50                   	push   eax
100630ec:	ff 15 64 e7 1b 10    	call   DWORD PTR ds:0x101be764
100630f2:	68 02 17 00 00       	push   0x1702
100630f7:	ff 15 d4 e6 1b 10    	call   DWORD PTR ds:0x101be6d4
100630fd:	ff 15 cc e6 1b 10    	call   DWORD PTR ds:0x101be6cc
10063103:	8b 4d 0c             	mov    ecx,DWORD PTR [ebp+0xc]
10063106:	85 c9                	test   ecx,ecx
10063108:	74 31                	je     0x1006313b
1006310a:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
1006310d:	85 c0                	test   eax,eax
1006310f:	74 2a                	je     0x1006313b
10063111:	66 0f 6e c0          	movd   xmm0,eax
10063115:	83 ec 0c             	sub    esp,0xc
10063118:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1006311b:	c7 44 24 08 00 00 80 	mov    DWORD PTR [esp+0x8],0x3f800000
10063122:	3f 
10063123:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
10063129:	66 0f 6e c1          	movd   xmm0,ecx
1006312d:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10063130:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10063135:	ff 15 00 e7 1b 10    	call   DWORD PTR ds:0x101be700
1006313b:	68 00 17 00 00       	push   0x1700
10063140:	ff 15 d4 e6 1b 10    	call   DWORD PTR ds:0x101be6d4
10063146:	5d                   	pop    ebp
10063147:	c3                   	ret
